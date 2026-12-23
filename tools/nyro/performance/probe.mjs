// SPDX-License-Identifier: MPL-2.0
{
  const profile = PathUtils.profileDir;
  if (Services.env.get("NYRO_PERF_PROFILE") === profile && /\\dist\\check-[0-9a-f]{32}\\profile$/i.test(profile)) {
    const mode = Services.env.get("NYRO_PERF_MODE");
    const scenario = Services.env.get("NYRO_PERF_CLOSE");
    const report = {mode, profile, phases: {}, failures: [], blocked: 0};
    const preventNetwork = channel => {
      channel.QueryInterface(Ci.nsIHttpChannel).cancel(Cr.NS_ERROR_ABORT);
      report.blocked++;
    };
    Services.obs.addObserver(preventNetwork, "http-on-modify-request");
    gZenStartup.promiseInitialized.then(async () => {
      const ms = () => performance.now();
      const sleep = n => new Promise(resolve => window.setTimeout(resolve, n));
      const until = async (test, limit = 20000) => {
        const deadline = ms() + limit;
        while (!test()) {
          if (ms() > deadline) throw new Error("Timeout " + test.toString());
          await sleep(10);
        }
      };
      const principal = Services.scriptSecurityManager.getSystemPrincipal();
      const url = name => {
        const file = Cc["@mozilla.org/file/local;1"].createInstance(Ci.nsIFile);
        file.initWithPath(PathUtils.join(PathUtils.parent(profile), name));
        return Services.io.newFileURI(file).spec;
      };
      const load = spec => gBrowser.loadURI(Services.io.newURI(spec), {triggeringPrincipal: principal});
      const paint = async () => {
        await new Promise(resolve => window.requestAnimationFrame(resolve));
        const image = await window.browsingContext.currentWindowGlobal.drawSnapshot(null, 1, "rgb(255,255,255)");
        image.close();
      };
      const title = () => gBrowser.selectedBrowser.contentTitle || "";
      const pages = () => Array.from(gBrowser.tabs).filter(tab => !tab.hasAttribute("zen-empty-tab") && !tab.closing);
      const processes = async () => {
        const parent = await ChromeUtils.requestProcInfo();
        return [parent, ...parent.children].map(p => ({
          pid: p.pid, bytes: p.memory, cpu: p.cpuTime, cycles: p.cpuCycleCount, type: p.type
        }));
      };
      const snapshot = async () => {
        const memory = [];
        const manager = Cc["@mozilla.org/memory-reporter-manager;1"].getService(Ci.nsIMemoryReporterManager);
        const count = (process, path, kind, units, amount) => {
          if (path === "resident-unique" && units === Ci.nsIMemoryReporter.UNITS_BYTES) {
            memory.push({parent: !process, bytes: amount});
          }
        };
        await new Promise(resolve => manager.getReports(count, null, resolve, null, false));
        if (!memory.some(p => p.parent) || memory.length < 2) throw new Error("Missing resident memory counters");
        return memory;
      };
      async function sample(name, tabs) {
        if (mode === "train") { await sleep(2000); return; }
        await sleep(name === "idle" ? 6000 : 3000);
        const samples = [];
        for (let i=0; i<5; i++) {
          if (i) await sleep(1000);
          samples.push({ms: ms(), processes: await processes()});
        }
        const resident = await snapshot();
        const actual = pages().length;
        report.phases[name] = {samples, resident, tabs: actual};
        if (actual !== tabs) throw new Error(name + " tabs: " + actual);
        if (resident.length !== samples.at(-1).processes.length) throw new Error(name + " incomplete memory report");
      }
      try {
        const info = Services.startup.getStartupInfo();
        report.readyMS = Date.now() - info.process.getTime();
        report.firstPaintMS = info.firstPaint ? info.firstPaint - info.process : null;
        report.offline = Services.io.offline;
        report.viewport = [innerWidth, innerHeight, devicePixelRatio];
        if (!report.offline || !["train", "warm", "measure"].includes(mode)) throw new Error("Unexpected lab mode");
        await until(() => gBrowser.selectedTab && gBrowser.selectedBrowser);
        await sleep(600);
        const original = pages().includes(gBrowser.selectedTab) ? gBrowser.selectedTab :
          pages()[0] || gBrowser.addTab("about:newtab", {triggeringPrincipal: principal, skipAnimation: true});
        gBrowser.selectedTab = original;
        for (const other of pages()) {
          if (other !== original) gBrowser.removeTab(other, {animate: false, skipPermitUnload: true});
        }
        if (original.linkedBrowser.currentURI.spec !== "about:newtab") load("about:newtab");
        await until(() => pages().length === 1 && original.linkedBrowser.currentURI.spec === "about:newtab");
        if (mode === "warm") {
          await sleep(3000);
          return;
        }
        await sample("idle", 1);
        report.newTabMS = [];
        report.preloaded = [];
        for (let i=0; i<5; i++) {
          const prepared = gBrowser.preloadedBrowser;
          const start = ms();
          document.getElementById("cmd_newNavigatorTabNoEvent").doCommand();
          await until(() => gBrowser.selectedTab !== original);
          const tab = gBrowser.selectedTab;
          await until(() => tab.linkedBrowser.currentURI.spec === "about:newtab");
          await paint();
          report.newTabMS.push(ms() - start);
          report.preloaded.push(!!prepared && tab.linkedBrowser === prepared);
          gBrowser.removeTab(tab, {animate: false, skipPermitUnload: true});
          await until(() => gBrowser.selectedTab === original);
          await sleep(750);
        }
        const video = url("media.html");
        const videoStart = ms();
        load(video);
        await until(() => title() === "playing");
        report.playMS = ms() - videoStart;
        await sample("video", 1);
        if (title() !== "playing") throw new Error("Video stopped");
        const tabs = [original];
        report.workMS = [];
        report.pageMS = [];
        for (let i=1; i<=4; i++) {
          const page = mode === "train" ? url("training.html") : url("cards.html");
          const start = ms();
          const tab = gBrowser.addTab(page + "#" + i, {triggeringPrincipal: principal, skipAnimation: true});
          gBrowser.selectedTab = tab;
          tabs.push(tab);
          if (mode === "train") await until(() => title() === "trained");
          else {
            await until(() => title().startsWith("series-" + i + "-"));
            report.workMS.push(Number(title().split("-").at(-1))/10);
          }
          await paint();
          report.pageMS.push(ms() - start);
        }
        report.switchMS = [];
        for (let round=0; round<3; round++) {
          for (const tab of tabs) {
            const start = ms();
            gBrowser.selectedTab = tab;
            await paint();
            report.switchMS.push(ms() - start);
            await sleep(90);
          }
        }
        gBrowser.selectedTab = original;
        await sample("tabs", 5);
        if (mode === "measure" && (scenario || Services.env.get("NYRO_PERF_SETTLE") === profile)) {
          await sleep(23000);
          await sample("settled", 5);
          if (title() !== "playing") throw new Error("Missing video after memory check");
        }
        if (scenario) {
          report.events = [];
          const events = ["memory-pressure", "after-minimize-memory-usage"];
          const event = (_, type, data) => report.events.push({time: ms() - closed, type, data});
          if (scenario === "home" || scenario === "resume") {
            document.getElementById("cmd_newNavigatorTabNoEvent").doCommand();
            await until(() => gBrowser.selectedBrowser.currentURI.spec === "about:newtab");
            await paint();
          }
          const keep = gBrowser.selectedTab;
          const closed = ms();
          for (const topic of events) Services.obs.addObserver(event, topic);
          for (const tab of tabs) {
            if (tab !== keep) gBrowser.removeTab(tab, {animate: false, skipPermitUnload: true});
          }
          await until(() => pages().length === 1);
          report.closeMS = ms() - closed;
          if (scenario === "history") load("about:blank");
          await sample("closed", 1);
          const page = gBrowser.selectedBrowser;
          report.remaining = {
            uri: page.currentURI.spec, back: page.canGoBack, forward: page.canGoForward,
            typed: !!page.userTypedValue, tabs: gBrowser.tabs.length,
          };
          if (scenario === "resume") load(url("cards.html") + "#7");
          await sleep(9000);
          let last = ms();
          report.maxGapMS = 0;
          const tick = window.setInterval(() => {
            const now = ms();
            report.maxGapMS = Math.max(report.maxGapMS, now - last);
            last = now;
          }, 16);
          await sleep(9000);
          window.clearInterval(tick);
          await sleep(5000);
          await sample("late", 1);
          for (const topic of events) Services.obs.removeObserver(event, topic);
          if (scenario === "video") {
            load(video + "#heartbeat");
            await until(() => title() === "heartbeat");
            report.playing = true;
          }
          if (scenario === "resume" && !title().startsWith("series-7-")) throw new Error("Missing resumed page");
          const prepared = gBrowser.preloadedBrowser;
          const opened = ms();
          document.getElementById("cmd_newNavigatorTabNoEvent").doCommand();
          await until(() => gBrowser.selectedTab !== keep && gBrowser.selectedBrowser.currentURI.spec === "about:newtab");
          await paint();
          report.reopenMS = ms() - opened;
          report.reused = !!prepared && gBrowser.selectedBrowser === prepared;
          const selected = ms();
          gBrowser.selectedTab = keep;
          await paint();
          report.returnMS = ms() - selected;
          if (scenario === "history" || scenario === "home") {
            const start = ms();
            if (scenario === "history") page.goBack();
            else load(video);
            await until(() => title() === "playing");
            await paint();
            report.revisitMS = ms() - start;
          }
          return;
        }
        for (const tab of tabs.slice(1)) gBrowser.removeTab(tab, {animate: false, skipPermitUnload: true});
        await until(() => pages().length === 1);
        if (mode === "train") {
          load(Services.io.newURI(video + "#photos").spec);
          await until(() => title() === "decoded", 60000);
          await sleep(1500);
        } else {
          load("about:blank");
          await sample("closed", 1);
          if (Services.env.get("NYRO_PERF_SETTLE") === profile) {
            await sleep(23000);
            await sample("late", 1);
            const manager = Cc["@mozilla.org/memory-reporter-manager;1"].getService(Ci.nsIMemoryReporterManager);
            await new Promise(resolve => manager.minimizeMemoryUsage(resolve));
            await sample("reclaimed", 1);
          }
        }
      } catch (error) {
        report.failures.push(String(error) + " " + error.stack);
      } finally {
        Services.obs.removeObserver(preventNetwork, "http-on-modify-request");
        await IOUtils.writeJSON(PathUtils.join(profile, "lab.json"), report);
        Services.startup.quit(Ci.nsIAppStartup.eForceQuit);
      }
    });
  }
}
