// SPDX-License-Identifier: MPL-2.0
{
  const profile = PathUtils.profileDir;
  if (Services.env.get("NYRO_SIDEBAR_PROFILE") === profile && /\\dist\\check-[0-9a-f]{32}\\profile$/i.test(profile)) {
    const report = {profile, offline:Services.io.offline, error:null, tests:[], scroll:[]};
    const preventNetwork = channel => channel.QueryInterface(Ci.nsIHttpChannel).cancel(Cr.NS_ERROR_ABORT);
    Services.obs.addObserver(preventNetwork, "http-on-modify-request");
    gZenStartup.promiseInitialized.then(async () => {
      const sleep = ms => new Promise(resolve => window.setTimeout(resolve,ms));
      const until = async predicate => {
        for (let i=0; i<250; i++) {
          if (predicate()) return;
          await sleep(20);
        }
        throw new Error("Timeout " + predicate);
      };
      try {
        if (!report.offline) throw new Error("Expected offline profile");
        window.resizeTo(Number(Services.env.get("MOZ_HEADLESS_WIDTH")) - 40, 820);
        Services.prefs.setStringPref("nyro.sidebar.behavior","push");
        Services.prefs.setBoolPref("zen.view.compact.animate-sidebar",true);
        Services.prefs.setBoolPref("zen.view.sidebar-expanded",true);
        Services.prefs.setBoolPref("zen.view.use-single-toolbar",false);
        const box = document.getElementById("navigator-toolbox");
        const frame = document.getElementById("zen-tabbox-wrapper");
        const file = Cc["@mozilla.org/file/local;1"].createInstance(Ci.nsIFile);
        file.initWithPath(PathUtils.join(PathUtils.parent(profile),"responsive.html"));
        report.cards = Number(Services.env.get("NYRO_SIDEBAR_CARDS"));
        const uri = Services.io.newFileURI(file).spec + "?" + report.cards;
        const tab = gBrowser.addTrustedTab(uri,{skipAnimation:true});
        gBrowser.selectedTab = tab;
        const browser = tab.linkedBrowser;
        const stack = browser.parentElement;
        const hash = async suffix => {
          browser.loadURI(Services.io.newURI(uri + "#" + suffix), {triggeringPrincipal:Services.scriptSecurityManager.getSystemPrincipal()});
          await until(() => browser.contentTitle?.startsWith("#"+suffix));
        };
        await until(() => browser.contentTitle === "ready" && document.documentElement.hasAttribute("nyro-push"));
        report.warmupMs = Number(Services.env.get("NYRO_SIDEBAR_WARMUP"));
        await sleep(report.warmupMs);
        report.size = [innerWidth,innerHeight,devicePixelRatio];
        report.renderer = window.windowUtils.layerManagerType;
        report.remote = window.windowUtils.layerManagerRemote;
        report.tree = [];
        for (let el=browser; el; el=el.parentElement) {
          const s=getComputedStyle(el);
          report.tree.push([el.localName,el.id,el.className,s.display,s.flex,s.width,s.containerType,s.overflow,s.position]);
        }
        box.addEventListener("transitionrun",e => {
          if (e.target !== box || !e.propertyName.startsWith("margin-")) return;
          report.keys ??= box.getAnimations().map(anim => anim.effect.getKeyframes());
        });
        const rounds=Number(Services.env.get("NYRO_SIDEBAR_ROUNDS"));
        for (const right of [false,true]) {
          Services.prefs.setBoolPref("zen.tabs.vertical.right-side",right);
          await sleep(550);
          for (let n=0; n<rounds*2; n++) {
            const id = report.tests.length;
            await hash("start"+id);
            const side = right ? "right" : "left";
            const opposite = right ? "left" : "right";
            const start = performance.now();
            const fixed = stack.getBoundingClientRect()[opposite];
            const samples = [];
            const recording = window.windowUtils.startFrameTimeRecording();
            let scaled = 0;
            box.toggleAttribute("zen-user-show", n%2 === 0);
            do {
              await new Promise(resolve => window.requestAnimationFrame(resolve));
              const b=browser.getBoundingClientRect(), s=stack.getBoundingClientRect();
              if (getComputedStyle(browser).transform !== "none") scaled++;
              samples.push([performance.now()-start,frame.getBoundingClientRect().width,s.width,b.width,browser.clientWidth,b[opposite]-fixed]);
            } while (performance.now()-start < 405);
            const presented = window.windowUtils.stopFrameTimeRecording(recording).slice(1);
            await sleep(150);
            await hash("end"+id);
            const result=JSON.parse(browser.contentTitle.split(" ")[1]);
            if (stack.hasAttribute("nyro-resizing") || browser.clientWidth !== stack.clientWidth) {
              throw new Error("Viewport did not settle");
            }
            report.tests.push({
              side,action:n%2 ? "close" : "open",resizeCount:result.widths.length-1,frames:samples.length,
              presented,scaled,
              interpolated:samples.filter(s => Math.abs(s[3]-s[4]) > .55).length,
              maxError:Math.max(...samples.map(s => Math.abs(s[3]-s[2]))),
              drift:Math.max(...samples.map(s => Math.abs(s[5]))),
              work:Math.round(result.work*10)/10,maxGap:Math.round(Math.max(...samples.map((s,i)=>s[0]-(samples[i-1]?.[0]||0)))),
              finalError:Math.abs(result.final-stack.clientWidth),widths:result.widths,samples,siteFrames:result.frames,
            });
          }
          box.setAttribute("zen-user-show","true");
          const slide = box.getAnimations().find(a => a.transitionProperty?.startsWith("margin-"));
          if (!slide) throw new Error("Missing slide");
          slide.pause();
          for (const fraction of [.25, .48, .73]) {
            slide.currentTime = fraction * slide.effect.getTiming().duration;
            await sleep(120);
            const rect = stack.getBoundingClientRect();
            const y = Math.round(rect.y + rect.height/2);
            const image = await window.browsingContext.currentWindowGlobal.drawSnapshot(
              new DOMRect(0,y,innerWidth,2),1,"rgb(255,255,255)");
            const canvas = document.createElementNS("http://www.w3.org/1999/xhtml","canvas");
            canvas.width = image.width;
            canvas.height = image.height;
            const ctx=canvas.getContext("2d");
            ctx.drawImage(image,0,0);
            image.close();
            const rgb = x => Array.from(ctx.getImageData(Math.round(x),0,1,1).data).slice(0,3);
            const left=rgb(rect.left+4), end=rgb(rect.right-4);
            const pixels=ctx.getImageData(0,0,canvas.width,1).data;
            const green=[], red=[];
            for(let x=0; x<canvas.width; x++) {
              const i=x*4;
              if (pixels[i]<60 && pixels[i+1]>210 && pixels[i+2]<130) green.push(x);
              if (pixels[i]>220 && pixels[i+1]<80 && pixels[i+2]<60) red.push(x);
            }
            (report.edges ??= []).push({right,fraction,left,end,red:[red[0],red.at(-1)],green:[green[0],green.at(-1)],
              frame:[rect.left,rect.right],width:browser.clientWidth,transform:getComputedStyle(browser).transform});
            if (!red.length || !green.length || Math.abs(rect.left - red[0]) > 1.5 ||
                Math.abs(rect.right - green.at(-1) - 1) > 1.5) {
              throw new Error("Missing edge markers " + JSON.stringify(report.edges));
            }
          }
          slide.play();
          await sleep(40);
          box.removeAttribute("zen-user-show");
          await sleep(45);
          box.setAttribute("zen-user-show","true");
          await sleep(440);
          if (stack.hasAttribute("nyro-resizing") || browser.clientWidth !== stack.clientWidth) {
            throw new Error("Failed rapid reversal");
          }
          box.removeAttribute("zen-user-show");
          await sleep(450);
          const other = gBrowser.addTrustedTab("about:blank", {skipAnimation:true});
          try {
            for (let i=0; i<8; i++) {
              if (i===2 || i===5) {
                box.setAttribute("zen-user-show","true");
                await sleep(75);
                gBrowser.selectedTab = other;
                await sleep(90);
                box.removeAttribute("zen-user-show");
                gBrowser.selectedTab = tab;
                await sleep(400);
              }
              await hash("feed"+i);
              await sleep(70);
              const y = Number(browser.contentTitle.split(" ")[1]);
              const rect = browser.getBoundingClientRect();
              const image = await window.browsingContext.currentWindowGlobal.drawSnapshot(
                new DOMRect(rect.left+48,rect.top+112,4,4),1,"rgb(255,255,255)");
              const canvas = document.createElementNS("http://www.w3.org/1999/xhtml","canvas");
              const ctx=canvas.getContext("2d");
              ctx.drawImage(image,0,0);
              image.close();
              const [r,g,b] = ctx.getImageData(2,2,1,1).data;
              report.scroll.push({right,y,r,g,b});
              const ok = i%2 ? r>220 && g>220 && b<40 : r<40 && g<40 && b>220;
              if (!ok || Math.abs(y-i*256)>1 || window.windowUtils.isCompositorPaused) {
                throw new Error("Scroll did not repaint " + JSON.stringify(report.scroll.at(-1)));
              }
            }
          } finally {
            gBrowser.removeTab(other,{animate:false});
          }
        }
      } catch(error) {
        report.error = String(error)+" "+error.stack;
      } finally {
        Services.obs.removeObserver(preventNetwork,"http-on-modify-request");
        await IOUtils.writeJSON(PathUtils.join(profile,"sidebar.json"),report);
        Services.startup.quit(Ci.nsIAppStartup.eForceQuit);
      }
    });
  }
}
