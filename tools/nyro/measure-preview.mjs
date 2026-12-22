// SPDX-License-Identifier: MPL-2.0
{
  const profile = PathUtils.profileDir;
  if (profile === Services.env.get("NYRO_MEASURE_PROFILE") &&
      /\\check-[0-9a-f]{32}\\profile$/i.test(profile)) {
    const report = {profile, build: Services.appinfo.appBuildID, failures: [], samples: [], requests: {}};
    const observe = channel => {
      const host = channel.QueryInterface(Ci.nsIHttpChannel).URI.asciiHost;
      if (host === "incoming.telemetry.mozilla.org" || host === "crash-reports.mozilla.com") {
        const type = /^\/submit\/[\w.-]+\/([a-z-]+)\//.exec(channel.URI.filePath)?.[1];
        (report.blocked ??= []).push(type ?? "other");
        channel.cancel(Cr.NS_ERROR_ABORT);
      }
      // Only count public service names. No paths, parameters or headers.
      const publicService = /(^|\.)(mozilla\.(org|com|net|cloud)|firefox\.com|zen-browser\.(app|org)|googleapis\.com|google\.com|gstatic\.com|gvt1\.com)$/;
      let key = publicService.test(host) ? host : "other";
      if (key === "other" && /\.(?:com|org|net|dev|io|app|cloud|eu|de)$/.test(host)) {
        key = Services.eTLD.getBaseDomain(channel.URI);
      }
      report.requests[key] = (report.requests[key] || 0) + 1;
      if (host === "www.google.com" || !publicService.test(host)) {
        const type = /^(?:\/dl\/|\/chrome\/|\/widevine\/|\/release2\/)/.test(channel.URI.filePath) ? "mediaDownload" :
          /^(?:\/safebrowsing\/|\/v\d\/hash)/.test(channel.URI.filePath) ? "safeBrowsing" :
          /^\/(?:update\/|service\/update|addons\/)/.test(channel.URI.filePath) ? "update" :
          /^\/(?:search|complete\/search)/.test(channel.URI.filePath) ? "search" :
          /^\/submit\//.test(channel.URI.filePath) ? "submission" : "unknown";
        (report.classification ??= []).push([key, type, channel.loadInfo.externalContentPolicyType]);
      }
    };
    Services.obs.addObserver(observe, "http-on-modify-request");
    report.minimizations = 0;
    const onPressure = (_, __, reason) => {
      if (reason === "heap-minimize") report.minimizations++;
    };
    Services.obs.addObserver(onPressure, "memory-pressure");
    gZenStartup.promiseInitialized.then(async () => {
      const delay = ms => new Promise(resolve => window.setTimeout(resolve, ms));
      const mib = bytes => Math.round(bytes / 104857.6) / 10;
      const sample = async phase => {
        await delay(4500);
        for (let i = 0; i < 5; i++) {
          await delay(1000);
          const pid = gBrowser.selectedBrowser.browsingContext.currentWindowGlobal.osPid;
          const parent = await ChromeUtils.requestProcInfo();
          const processes = [parent, ...parent.children];
          const content = processes.find(p => p.pid === pid);
          if (!content || (phase === "video" && (content === parent ||
              gBrowser.selectedBrowser.contentTitle !== "playing"))) {
            throw new Error("Missing content process or playback");
          }
          report.samples.push({
            phase, count: processes.length, tabs: gBrowser.tabs.length,
            totalMiB: mib(processes.reduce((sum, p) => sum + p.memory, 0)),
            parentMiB: mib(parent.memory),
            tabMiB: content === parent ? null : mib(content.memory),
            spareMiB: mib(processes.reduce((sum,p) =>
              sum + (p.type === "preallocated" ? p.memory : 0), 0)),
          });
          report[phase] = processes.map(p => [p.type, mib(p.memory)]);
        }
      };
      try {
        report.offline = Services.io.offline;
        report.prefs = {};
        for (const pref of ["datareporting.usage.uploadEnabled", "network.captive-portal-service.enabled",
          "browser.cache.memory.capacity", "browser.cache.memory.max_entry_size", "image.mem.surfacecache.max_size_kb",
          "image.mem.surfacecache.min_expiration_ms",
          "media.rdd-process.enabled", "media.navigator.enabled", "media.peerconnection.enabled",
          "media.eme.enabled", "media.gmp-widevinecdm.enabled",
          "media.mediasource.eviction_threshold.video", "media.mediasource.eviction_threshold.audio",
          "media.cache_size", "media.memory_cache_max_size", "browser.tabs.min_inactive_duration_before_unload",
          "dom.ipc.processPrelaunch.enabled", "browser.newtab.preload", "dom.push.connection.enabled",
          "toolkit.telemetry.server", "toolkit.telemetry.user_characteristics_ping.opt-out",
          "telemetry.fog.test.localhost_port", "browser.search.suggest.enabled", "browser.search.suggest.enabled.private"]) {
          report.prefs[pref] = Services.prefs.getPrefType(pref) === 64 ? Services.prefs.getIntPref(pref)
            : Services.prefs.getPrefType(pref) === 32 ? Services.prefs.getStringPref(pref)
            : Services.prefs.getPrefType(pref) === 128 ? Services.prefs.getBoolPref(pref) : null;
        }
        report.window = !Services.env.get("MOZ_HEADLESS");
        report.viewport = [window.innerWidth, window.innerHeight, window.devicePixelRatio];
        await sample("idle");
        if (Services.env.get("NYRO_MEASURE_STARTUP") === profile) {
          report.startup = await snapshot();
          await IOUtils.writeJSON(PathUtils.join(profile, "initial.json"), report);
          await delay(20000);
          await sample("warmed");
          report.memory = await snapshot();
          if (Services.env.get("NYRO_MEASURE_RECLAIM") === profile) {
            await new Promise(resolve => Cu.schedulePreciseShrinkingGC(resolve));
            await sample("compact");
            const manager = Cc["@mozilla.org/memory-reporter-manager;1"].getService(Ci.nsIMemoryReporterManager);
            await new Promise(resolve => manager.minimizeMemoryUsage(resolve));
            await sample("released");
            report.afterRelease = await snapshot();
          }
          return;
        }
        const page = Cc["@mozilla.org/file/local;1"].createInstance(Ci.nsIFile);
        page.initWithPath(PathUtils.join(PathUtils.parent(profile), "test.html"));
        const load = uri => gBrowser.loadURI(uri, {
          triggeringPrincipal: Services.scriptSecurityManager.getSystemPrincipal(),
        });
        const uri = Services.io.newFileURI(page);
        load(uri);
        await sample("video");
        load(Services.io.newURI(uri.spec + "#photos"));
        for (let i = 0; i < 120 && gBrowser.selectedBrowser.contentTitle !== "decoded"; i++) {
          await delay(100);
        }
        if (gBrowser.selectedBrowser.contentTitle !== "decoded") {
          throw new Error("Image workload did not finish");
        }
        await sample("images");
        // Shared surfaces can be missing from per-process totals.
        report.memory = await snapshot();
        if (Services.env.get("NYRO_MEASURE_SETTLE") === profile) {
          report.beforeSettle = report.memory;
          await delay(35000);
          await sample("settled");
          report.memory = await snapshot();
          load(Services.io.newURI(uri.spec + "#revisit"));
          for (let i = 0; i < 50 && gBrowser.selectedBrowser.contentTitle !== "revisited"; i++) {
            await delay(100);
          }
          report.revisited = gBrowser.selectedBrowser.contentTitle === "revisited";
          if (!report.revisited) throw new Error("Image reuse or video playback failed");
        }
      } catch (error) {
        report.failures.push(String(error));
      } finally {
        Services.obs.removeObserver(observe, "http-on-modify-request");
        Services.obs.removeObserver(onPressure, "memory-pressure");
        await IOUtils.writeJSON(PathUtils.join(profile, "report.json"), report);
        Services.startup.quit(Ci.nsIAppStartup.eForceQuit);
      }

      async function snapshot() {
        const totals = {};
        const count = (process, path, kind, units, amount) => {
          if (units !== Ci.nsIMemoryReporter.UNITS_BYTES) return;
          let category;
          if (path.startsWith("explicit/images/")) category = "images";
          else if (path.startsWith("explicit/js-non-window/")) category = "js";
          else if (path.startsWith("explicit/")) {
            const [, group, sub] = path.split("/", 3);
            category = /^[a-z-]+$/.test(group) ? group : "other";
            if (group === "gfx" && /^[a-zA-Z0-9_-]+$/.test(sub)) category += "-" + sub;
          }
          else if (["resident", "resident-unique", "heap-allocated"].includes(path)) category = path;
          else return;
          const key = (process ? "children-" : "parent-") + category;
          totals[key] = (totals[key] || 0) + amount;
        };
        const manager = Cc["@mozilla.org/memory-reporter-manager;1"].getService(Ci.nsIMemoryReporterManager);
        await new Promise(resolve => manager.getReports(count, null, resolve, null, true));
        return Object.fromEntries(Object.entries(totals).filter(([, v]) => v >= 524288)
          .map(([k, v]) => [k, mib(v)]));
      }
    });
  }
}
