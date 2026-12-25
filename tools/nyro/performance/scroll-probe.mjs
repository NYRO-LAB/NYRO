// SPDX-License-Identifier: MPL-2.0
{
  const profile = PathUtils.profileDir;
  if (Services.env.get("NYRO_SCROLL_PROFILE") === profile && /\\dist\\check-[0-9a-f]{32}\\profile$/i.test(profile)) {
    const report = {profile, offline:Services.io.offline, build:Services.appinfo.appBuildID, transitions:0, samples:[]};
    const block = channel => channel.QueryInterface(Ci.nsIHttpChannel).cancel(Cr.NS_ERROR_ABORT);
    Services.obs.addObserver(block, "http-on-modify-request");
    gZenStartup.promiseInitialized.then(async () => {
      const sleep = ms => new Promise(resolve => window.setTimeout(resolve,ms));
      const utils = window.windowUtils;
      try {
        if (!report.offline) throw new Error("Expected offline profile");
        window.maximize();
        const file = Cc["@mozilla.org/file/local;1"].createInstance(Ci.nsIFile);
        file.initWithPath(PathUtils.join(PathUtils.parent(profile),"feed.html"));
        const tab = gBrowser.addTrustedTab(Services.io.newFileURI(file).spec,{skipAnimation:true});
        gBrowser.selectedTab = tab;
        const browser = tab.linkedBrowser;
        for (let i=0; i<200 && browser.contentTitle!=="Scroll 0"; i++) await sleep(30);
        if (browser.contentTitle!=="Scroll 0") throw new Error("Feed did not load");
        const box=document.getElementById("navigator-toolbox");
        box.setAttribute("zen-user-show","true");
        await sleep(900);
        const rect=browser.getBoundingClientRect();
        report.viewport=[rect.width,rect.height];
        report.renderer=utils.layerManagerType;
        report.remote=utils.layerManagerRemote;
        box.addEventListener("transitionrun",e => {
          if (e.target===box && e.propertyName.startsWith("margin-")) report.transitions++;
        });
        const canvas=document.createElementNS("http://www.w3.org/1999/xhtml","canvas");
        const ctx=canvas.getContext("2d");
        const started=performance.now();
        const seconds=Number(Services.env.get("NYRO_SCROLL_SECONDS"));
        let last=0;
        while (performance.now()-started < seconds*1000) {
          const index=utils.startFrameTimeRecording();
          for (let i=0; i<40; i++) {
            utils.sendWheelEvent(rect.left+rect.width/2,rect.top+rect.height/2,0,49,0,0,0,0,1,0);
            await sleep(18);
          }
          const timings=utils.stopFrameTimeRecording(index).slice(1);
          await sleep(250);
          const scroll=Number(browser.contentTitle.split(" ")[1]);
          const y=192-(scroll%128);
          const surface=browser.getBoundingClientRect();
          const image=await window.browsingContext.currentWindowGlobal.drawSnapshot(
            new DOMRect(surface.left+48,surface.top+y,4,4),1,"rgb(255,255,255)");
          ctx.drawImage(image,0,0);
          image.close();
          const [r,g,b]=ctx.getImageData(2,2,1,1).data;
          const yellow=Math.floor((scroll+y)/128)%2;
          const match=yellow ? r>220 && g>220 && b<40 : r<40 && g<40 && b>220;
          report.samples.push({
            ms:Math.round(performance.now()-started),scroll,frames:timings.length,
            maximum:Math.round(Math.max(0,...timings)),paused:utils.isCompositorPaused,
            preloaded:!!gBrowser.preloadedBrowser,
            stale:!(scroll>last && match),rgb:[r,g,b],
          });
          last=scroll;
        }
      } catch(error) {
        report.error=String(error)+" "+error.stack;
      } finally {
        Services.obs.removeObserver(block,"http-on-modify-request");
        await IOUtils.writeJSON(PathUtils.join(profile,"scroll.json"),report);
        Services.startup.quit(Ci.nsIAppStartup.eForceQuit);
      }
    });
  }
}
