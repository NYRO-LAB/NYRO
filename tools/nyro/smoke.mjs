// SPDX-License-Identifier: MPL-2.0
gZenStartup.promiseInitialized.then(async () => {
  const report = { failures: [], prefs: {} };
  const path = name => PathUtils.join(PathUtils.profileDir, name);
  const check = (condition, name) => {
    if (!condition) {
      report.failures.push(name);
    }
  };
  const delay = ms => new Promise(resolve => window.setTimeout(resolve, ms));
  const until = async predicate => {
    for (let i = 0; i < 100; i++) {
      if (predicate()) {
        return;
      }
      await delay(50);
    }
    throw new Error("Timeout: " + predicate.toString());
  };
  const capture = async (win, name, region = null, settle = true) => {
    if (settle) await delay(350);
    const bitmap = await win.browsingContext.currentWindowGlobal.drawSnapshot(
      region, 1, "rgb(255,255,255)"
    );
    const capturedAt = performance.now();
    const canvas = win.document.createElementNS("http://www.w3.org/1999/xhtml", "canvas");
    canvas.width = bitmap.width;
    canvas.height = bitmap.height;
    canvas.getContext("2d").drawImage(bitmap, 0, 0);
    const blob = await new Promise(resolve => canvas.toBlob(resolve));
    await IOUtils.write(path(name), new Uint8Array(await blob.arrayBuffer()));
    bitmap.close();
    return capturedAt;
  };
  const openPreparedTab = async (prior, name) => {
    const prepared = gBrowser.preloadedBrowser;
    const usedURL = prepared?.currentURI?.spec;
    const t0 = performance.now();
    document.getElementById("cmd_newNavigatorTabNoEvent").doCommand();
    await until(() => gBrowser.selectedTab !== prior);
    const newTab = gBrowser.selectedTab;
    report.newTabTiming = { prepared: usedURL, reused: newTab.linkedBrowser === prepared,
      selectedMS: Math.round(performance.now() - t0), current: newTab.linkedBrowser.currentURI.spec };
    await new Promise(resolve => window.requestAnimationFrame(resolve));
    const capturedAt = await capture(window, name, null, false);
    report.newTabTiming.snapshotMS = Math.round(capturedAt - t0);
    if (!window.document.hidden) {
      check(report.newTabTiming.reused && usedURL === "about:newtab", "prepared new tab reused");
    }
    return newTab;
  };
  const restart = Services.prefs.getBoolPref("nyro.test.importRestart", false);
  try {
    if (restart) {
      await delay(800);
      const spaces = gZenWorkspaces.getWorkspaces();
      report.spaceCount = spaces.length;
      const local = Services.prefs.getStringPref("nyro.test.previousSpace");
      check(spaces.some(s => s.uuid === local) && spaces.filter(s => s.uuid === "test").length === 1,
        "existing and imported spaces after restart");
      const state = await IOUtils.readJSON(path("zen-sessions.jsonlz4"), { decompress: true });
      check(state.tabs.some(t => t.zenWorkspace === "test" && t.entries?.some(e => e.url === "https://example.invalid/")),
        "restored web tab");
      const importedTabs = gZenWorkspaces.allStoredTabs.filter(tab => tab.getAttribute("zen-workspace-id") === "test");
      report.importedTabCount = importedTabs.length;
      check(importedTabs.some(tab => tab.pinned) && importedTabs.some(tab => !tab.pinned),
        "imported pins and normal tabs visible in the new space");
      check(!await IOUtils.exists(path("nyro-import-spaces.jsonlz4")), "consumed staged import");
      check(Services.cookies.getCookiesFromHost("keep.example.invalid", {}, true).some(c => c.name === "local-test"),
        "local cookie retained after import restart");
      await openPreparedTab(gBrowser.selectedTab, "restart-tab.png");
      return;
    }
    if (!Services.env.get("MOZ_HEADLESS")) {
      report.windowBrand = await gZenStartup.windowBrand;
      check(report.windowBrand === "NYRO.Browser", "Windows taskbar icon and group");
    }
    report.processDirectory = Services.dirsvc.get("XCurProcD", Ci.nsIFile).path;
    report.processName = Services.dirsvc.get("XREExeF", Ci.nsIFile).leafName;
    const processTree = await ChromeUtils.requestProcInfo();
    report.processIds = [processTree.pid, ...processTree.children.map(child => child.pid)];
    check(report.processName === "NYRO.exe", "own process executable");
    check(await IOUtils.exists(PathUtils.join(PathUtils.parent(report.processDirectory),
      "NYRO.exe")), "icon location");
    report.app = Services.appinfo.name;
    report.profile = PathUtils.profileDir;
    report.root = Services.dirsvc.get("DefProfRt", Ci.nsIFile).path;
    report.version = Services.appinfo.platformVersion;
    const compositor = "gfx.webrender.compositor";
    check(!Services.prefs.getDefaultBranch("").getBoolPref(compositor) &&
      !Services.prefs.prefIsLocked(compositor), "Windows compositor default");
    report.locale = Services.locale.appLocaleAsBCP47;
    check(report.locale === "de", "German localization");
    report.updateURL = Services.appinfo.updateURL;
    report.tabs = [...gBrowser.tabs].map(tab => tab.linkedBrowser.currentURI.spec.split("?")[0]);
    check(report.app === "NYRO", "app identity");
    check(PathUtils.filename(PathUtils.parent(report.root)) === "Foxxz", "profile separation");
    check(!report.updateURL, "upstream app updater");
    check(!report.tabs.some(url => url.startsWith("http")), "external startup tab");
    const placeholder = gZenWorkspaces._emptyTab;
    check(placeholder && (gBrowser.selectedTab === placeholder || !placeholder.linkedPanel),
      "defer unused workspace placeholder");
    for (const [pref, want] of Object.entries({
      "nyro.windowsEngine": true,
      "nyro.portable": true,
      "zen.tabs.vertical": true,
      "zen.themes.disable-all": true,
      "privacy.userContext.ui.enabled": false,
      "zen.integrations.enabled": false,
      "zen.keyboard.global-shortcuts.enabled": false,
      "browser.safebrowsing.malware.enabled": true,
      "browser.safebrowsing.phishing.enabled": true,
      "browser.safebrowsing.downloads.enabled": true,
      "extensions.update.enabled": true,
      "xpinstall.signatures.required": true,
      "toolkit.telemetry.enabled": false,
      "datareporting.healthreport.uploadEnabled": false,
      "datareporting.policy.dataSubmissionEnabled": false,
      "app.shield.optoutstudies.enabled": false,
      "browser.urlbar.speculativeConnect.enabled": false,
      "browser.places.speculativeConnect.enabled": false,
      "browser.search.suggest.enabled": false,
      "network.prefetch-next": false,
      "network.predictor.enabled": false,
      "network.dns.disablePrefetch": true,
      "network.connectivity-service.enabled": false,
      "network.captive-portal-service.enabled": false,
      "dom.ipc.processPrelaunch.enabled": false,
      "media.rdd-process.enabled": true,
      "browser.tabs.remote.warmup.enabled": false,
      "browser.newtab.preload": true,
      "nyro.media.trimPlayedVideo": true,
      "nyro.memory.backgroundGC": true,
      "nyro.youtube.dislikes": false,
      "browser.privacySegmentation.createdShortcut": true,
      "privacy.trackingprotection.enabled": true,
      "dom.security.https_first": true,
      "dom.security.https_only_mode_pbm": true,
      "browser.tabs.unloadOnLowMemory": true,
      "browser.sessionstore.restore_on_demand": true,
      "browser.sessionstore.restore_pinned_tabs_on_demand": true,
      "zen.watermark.enabled": false,
      "browser.shell.checkDefaultBrowser": false,
      "browser.newtabpage.activity-stream.telemetry.privatePing.enabled": false,
    })) {
      report.prefs[pref] = Services.prefs.getBoolPref(pref, !want);
      check(report.prefs[pref] === want, pref);
    }
    for (const pref of ["xpinstall.signatures.required", "toolkit.telemetry.enabled",
      "datareporting.healthreport.uploadEnabled", "datareporting.policy.dataSubmissionEnabled"]) {
      check(Services.prefs.prefIsLocked(pref), "unlocked " + pref);
    }
    for (const pref of [
      "datareporting.usage.uploadEnabled", "toolkit.telemetry.unified", "toolkit.telemetry.archive.enabled",
      "toolkit.telemetry.shutdownPingSender.enabled", "browser.ping-centre.telemetry",
      "browser.newtabpage.activity-stream.feeds.telemetry", "browser.newtabpage.activity-stream.telemetry",
      "browser.newtabpage.activity-stream.telemetry.privatePing.enabled",
      "identity.fxaccounts.telemetry.clientAssociationPing.enabled",
      "identity.fxaccounts.telemetry.clientInfoPing.enabled", "browser.attribution.enabled",
      "browser.tabs.crashReporting.sendReport", "browser.tabs.crashReporting.includeURL",
      "browser.crashReports.unsubmittedCheck.autoSubmit2", "app.shield.optoutstudies.enabled",
      "nimbus.rollouts.enabled", "nimbus.telemetry.targetingContextEnabled", "app.normandy.enabled",
      "browser.discovery.enabled", "browser.urlbar.suggest.clipboard", "browser.send_pings",
      "browser.urlbar.quicksuggest.online.enabled", "browser.search.suggest.enabled",
      "browser.search.suggest.enabled.private", "browser.urlbar.suggest.searches",
    ]) {
      report.prefs[pref] = Services.prefs.getBoolPref(pref, true);
      check(Services.prefs.prefIsLocked(pref) && !report.prefs[pref], "privacy gate " + pref);
    }
    check(Services.prefs.prefIsLocked("toolkit.telemetry.user_characteristics_ping.opt-out") &&
      Services.prefs.getBoolPref("toolkit.telemetry.user_characteristics_ping.opt-out"), "characteristics opt out");
    check(Services.prefs.prefIsLocked("toolkit.telemetry.server") &&
      Services.prefs.getStringPref("toolkit.telemetry.server") === "data:," &&
      Services.prefs.prefIsLocked("telemetry.fog.test.localhost_port") &&
      Services.prefs.getIntPref("telemetry.fog.test.localhost_port") === 0, "reporting endpoints");
    check(Services.env.get("MOZ_CRASHREPORTER_DISABLE") === "1", "crash reporter disabled");
    // Check queued pings without opening network channels.
    const { NetUtil } = ChromeUtils.importESModule("resource://gre/modules/NetUtil.sys.mjs");
    for (const host of ["incoming.telemetry.mozilla.org", "crash-reports.mozilla.com", "example.invalid"]) {
      const channel = NetUtil.newChannel({uri: "https://" + host + "/", loadUsingSystemPrincipal: true});
      Services.obs.notifyObservers(channel, "http-on-modify-request");
      check(channel.status === (host === "example.invalid" ? Cr.NS_OK : Cr.NS_ERROR_ABORT),
        "reporting guard " + host);
    }
    check(Services.prefs.getIntPref("network.http.speculative-parallel-limit") === 0, "no speculative HTTP");
    check(Services.appinfo.fissionAutostart && Services.appinfo.browserTabsRemoteAutostart, "site isolation");
    check(!("clipboardForNewTab" in gZenUIManager), "no clipboard preview on hover");
    const newTab = document.querySelector("zen-workspace #tabs-newtab-button");
    check(!!newTab, "new tab shortcut");
    if (newTab) {
      newTab.dispatchEvent(new window.MouseEvent("mouseenter", {ctrlKey: true}));
      check(newTab.dataset.l10nId === "zen-tabs-newtab-paste-and-search" &&
        !newTab.hasAttribute("zen-paste-and-search"), "shortcut hint without clipboard contents");
      newTab.dispatchEvent(new window.MouseEvent("mouseleave"));
      check(newTab.dataset.l10nId === "tabs-toolbar-new-tab", "restore new tab label");
    }
    check(Services.prefs.getIntPref("devtools.selfxss.count") === 0, "console safety");
    check(gZenWorkspaces && gZenCompactModeManager && gZenStartup.isReady, "Zen UI");
    const { AddonManager } = ChromeUtils.importESModule("resource://gre/modules/AddonManager.sys.mjs");
    check(AddonManager.isReady, "AddonManager not ready");
    check(AddonManager.isInstallEnabled("application/x-xpinstall"), "addon installation disabled");
    const brand = Services.strings.createBundle("chrome://branding/locale/brand.properties");
    report.brand = brand.GetStringFromName("brandFullName");
    check(report.brand === "NYRO Browser", "brand strings");
    for (const pref of ["browser.preferences.aiControls", "browser.ml.enable", "extensions.ml.enabled",
      "browser.ml.chat.enabled", "browser.ml.linkPreview.enabled", "browser.ml.pageAssist.enabled",
      "browser.tabs.groups.smart.enabled", "browser.smartwindow.enabled", "browser.widgets.generated.enabled",
      "places.semanticHistory.featureGate", "pdfjs.enableGuessAltText", "pdfjs.enableAltTextModelDownload"]) {
      check(Services.prefs.prefIsLocked(pref) && !Services.prefs.getBoolPref(pref, true), "AI gate " + pref);
    }
    for (const feature of ["default", "pdfjsAltText", "smartTabGroups", "linkPreviewKeyPoints",
      "speechRecognition", "generatedWidgets", "sidebarChatbot", "smartWindow"]) {
      const pref = "browser.ai.control." + feature;
      check(Services.prefs.prefIsLocked(pref) && Services.prefs.getStringPref(pref) === "blocked",
        "blocked AI feature " + feature);
    }
    const { TranslationsFeature } = ChromeUtils.importESModule("chrome://global/content/translations/TranslationsFeature.sys.mjs");
    report.translation = [TranslationsFeature.isEnabled, TranslationsFeature.canRunOnDevice,
      Services.prefs.getStringPref("browser.ai.control.translations")];
    check(report.translation[0] && report.translation[2] === "available" &&
      Services.prefs.getBoolPref("browser.translations.select.enable") &&
      !Services.prefs.prefIsLocked("browser.translations.enable") &&
      document.getElementById("context-translate-selection") && document.getElementById("cmd_translate"),
      "local translation still enabled and configurable");
    // Local translation has its own actor.
    const { EngineProcess } = ChromeUtils.importESModule("chrome://global/content/ml/EngineProcess.sys.mjs");
    if (report.translation[1]) {
      const engine = await EngineProcess.getTranslationsEngineParent();
      check(!!engine, "local translation engine starts");
      await EngineProcess.destroyTranslationsEngine();
    }
    let disabled = false;
    try {
      await EngineProcess.getMLEngineParent();
    } catch (error) {
      disabled = String(error).includes("MLEngine is disabled");
    }
    check(disabled, "general ML backend cannot start");
    check(!document.getElementById("viewGenaiChatSidebarKb") &&
      document.getElementById("Tools:AIWindow").getAttribute("disabled") === "true", "AI commands removed");
    const dashboard = Cc["@mozilla.org/network/dashboard;1"].getService(Ci.nsIDashboard);
    dashboard.requestSockets(data => { report.network = [Object.keys(data), data.sent, data.received, data.sockets.length]; });
    if (gBrowser.visibleTabs.length === 1 && gBrowser.selectedTab !== placeholder) {
      gBrowser.removeTab(gBrowser.selectedTab, { animate: false });
      await until(() => gBrowser.selectedTab === placeholder && gURLBar.hasAttribute("zen-newtab"));
      check(!gBrowser.visibleTabs.length && gURLBar.focused && !gURLBar.searchMode,
        "closing the last tab opens unscoped search with no visible tabs");
      document.getElementById("cmd_newNavigatorTabNoEvent").doCommand();
      await until(() => gBrowser.selectedBrowser.currentURI.spec === "about:newtab");
      check(gBrowser.visibleTabs.length === 1 && gBrowser.selectedTab !== placeholder,
        "Ctrl+T creates one real tab from an empty workspace");
    }
    gBrowser.selectedTab = gBrowser.addTrustedTab("about:robots");
    await delay(400);
    gURLBar.view.close();
    gURLBar.blur();
    check(Services.prefs.getBoolPref("nyro.toolbar.traffic"), "traffic meter enabled by default");
    Services.prefs.setBoolPref("nyro.toolbar.traffic", false);
    Services.prefs.clearUserPref("nyro.toolbar.traffic");
    report.initialTraffic = document.getElementById("nyro-traffic").firstElementChild.value;
    check(/^↓ 0,0\s+↑ 0,0$/.test(report.initialTraffic), "initial meter reading");
    const bounds = node => { const r = node.getBoundingClientRect(); return [r.left,r.right,r.top,r.width,r.height].map(Math.round); };
    const selectors = [
      "#urlbar", "#zen-appcontent-navbar-wrapper", "#zen-appcontent-navbar-container",
      "#nav-bar", ".titlebar-close", ".titlebar-max", ".titlebar-min", ".titlebar-restore",
      "#back-button", "#forward-button", "#reload-button", "#PanelUI-menu-button",
      "#nyro-bookmarks", "#unified-extensions-button", "#nyro-traffic", "#navigator-toolbox",
      "#zen-tabbox-wrapper", "#titlebar", "#nyro-space-switcher", "#zen-sidebar-foot-buttons",
    ];
    const dims = () => Object.fromEntries(selectors.map(sel => {
      const node = document.querySelector(sel);
      return [sel, node && bounds(node)];
    }));
    const backdrop = () => {
      const node = document.getElementById("zen-browser-background");
      const base = document.getElementById("zen-main-app-wrapper");
      return [document.documentElement.getAttribute("zen-default-theme"),getComputedStyle(base).backgroundColor, getComputedStyle(node,"::after").backgroundImage, getComputedStyle(node,"::after").backgroundColor];
    };
    report.backdrop = [backdrop()];
    check(Services.prefs.getBoolPref("nyro.appearance.glass", false), "native backdrop by default");
    Services.prefs.setBoolPref("nyro.appearance.glass", false);
    await delay(200);
    report.backdrop.push(backdrop());
    Services.prefs.clearUserPref("nyro.appearance.glass");
    await delay(200);
    report.startupBehavior = gZenCompactModeManager.sidebarBehavior;
    if (Services.prefs.getBoolPref("nyro.test.legacy", false)) {
      check(report.startupBehavior === "push" && document.documentElement.hasAttribute("nyro-push") &&
        !Services.prefs.prefHasUserValue("nyro.sidebar.push") &&
        !Services.prefs.prefHasUserValue("zen.view.compact.enable-at-startup"), "previous sidebar choice");
    } else {
      check(report.startupBehavior === "push" && document.documentElement.hasAttribute("nyro-push") &&
        !Services.prefs.prefHasUserValue("nyro.sidebar.behavior"), "default push layout");
      check(!Services.prefs.getBoolPref("zen.view.use-single-toolbar") &&
        Services.prefs.getIntPref("zen.view.window.scheme") === 0 &&
        Services.prefs.getIntPref("zen.theme.border-radius") === 16 &&
        gNavToolbox.getAttribute("width") === "212px", "default window appearance");
      const theme = gZenWorkspaces.getActiveWorkspace().theme;
      check(theme.opacity === 0.4 && theme.texture === 1 && theme.textureType === "sand" &&
        theme.gradientColors.length === 1 && theme.gradientColors[0].c.join() === "0,3,5",
        "new workspace appearance");
    }
    report.layout = { first:dims() };
    if (document.documentElement.hasAttribute("zen-single-toolbar")) {
      const first = report.layout.first;
      const close = first[".titlebar-close"];
      const back = first["#back-button"];
      check(back[0] > close[1] && back[0] < close[1] + 70 &&
        ["#back-button", "#forward-button", "#reload-button"].every(id => {
          const box = first[id];
          return box[3] > 0 && Math.abs(box[2] + box[4] / 2 - close[2] - close[4] / 2) <= 1;
        }) && first["#urlbar"][2] > back[2] + back[4], "navigation next to dots on a new profile");
    }
    await capture(window, "browser.png");
    await capture(window, "navigation.png", new window.DOMRect(0, 0, 216, 115));
    report.actions = [...document.getElementById("nyro-actions").children].map(el=>[el.id,el.hidden, el.getAttribute("label")]);
    const byId = id => document.getElementById(id);
    const { showUpdateNotice, updateNoticeLabels } = ChromeUtils.importESModule("resource:///modules/NYROUpdate.sys.mjs");
    const noticeText = { ...await updateNoticeLabels(), version: "NYRO 1.0.0a" };
    const checkNotice = async (side, mode) => {
      showUpdateNotice(window, noticeText);
      const notice = byId("nyro-update-notice");
      await delay(200);
      const [x, end, top, width, height] = bounds(notice);
      (report.notices ??= []).push({side, mode, x, end, top, width, height});
      check(notice.parentElement === document.documentElement &&
        width > 140 && height > 40 && top >= 10 && top + height <= window.innerHeight &&
        (side === "left" ? end === window.innerWidth - 16 : x === 16) &&
        noticeText.title === "Update verfügbar" && noticeText.close === "Schließen" &&
        byId("nyro-update-open").title === "Über NYRO", "window update notice " + side + " " + mode);
      for (const id of ["nyro-update-open", "nyro-update-close"]) {
        const button = byId(id);
        const r = button.getBoundingClientRect();
        check(button.contains(document.elementFromPoint(r.x + r.width / 2, r.y + r.height / 2)),
          "reachable " + id + " " + side + " " + mode);
      }
      if (mode === "push") await capture(window, "update-" + side + ".png", null, false);
      byId("nyro-update-close").click();
      check(!byId("nyro-update-notice"), "dismiss window update notice");
    };
    await checkNotice("left", "push");
    const downloads = byId("downloads-button");
    const checkDownloads = where => {
      const [left, right, y, w, h] = bounds(downloads);
      const bar = bounds(byId("urlbar"));
      const slider = bounds(byId("zen-site-data-icon-button"));
      check(byId("urlbar").contains(downloads) && w >= 22 && h >= 22 &&
        left >= bar[0] && right <= bar[1] && getComputedStyle(downloads).visibility === "visible" &&
        downloads.contains(document.elementFromPoint(left + w / 2, y + h / 2)),
        "reachable download indicator in " + where);
      if (slider[3] && slider[4]) {
        check(slider[0] >= right && slider[0] - right <= 4 &&
          Math.abs(y + h / 2 - slider[2] - slider[4] / 2) <= 1, "downloads next to site controls in " + where);
      }
    };
    checkDownloads("address bar");
    check(document.querySelectorAll("#downloads-button").length === 1 &&
      !Services.prefs.getBoolPref("browser.download.autohideButton") &&
      Services.prefs.prefIsLocked("browser.download.autohideButton"), "fixed downloads");
    {
      const toolbarMenu = byId("toolbar-context-menu");
      const trigger = new window.Event("");
      downloads.dispatchEvent(trigger);
      toolbarMenu.openPopup(downloads, "after_end", 0, 0, true, false, trigger);
      await until(() => toolbarMenu.state === "open");
      check(byId("cmd_CustomizeToolbars").hasAttribute("disabled") &&
        getComputedStyle(byId("toolbar-context-customize")).display === "none" &&
        !bounds(byId("toolbar-context-autohide-downloads-button"))[4], "toolbar customization removed");
      toolbarMenu.hidePopup();
      await until(() => toolbarMenu.state === "closed");
    }
    {
      const { Downloads } = ChromeUtils.importESModule("resource://gre/modules/Downloads.sys.mjs");
      const list = await Downloads.getList(Downloads.PUBLIC);
      const file = path("download-test.txt");
      const item = await Downloads.createDownload({ source: "data:text/plain,NYRO", target: file });
      await list.add(item);
      await item.start();
      check(item.succeeded && await IOUtils.readUTF8(file) === "NYRO", "local download");
      const r = downloads.getBoundingClientRect();
      for (const type of ["mousedown", "mouseup"]) {
        window.synthesizeMouseEvent(type, r.x + r.width / 2, r.y + r.height / 2, {button:0, clickCount:1});
      }
      const panel = byId("downloadsPanel");
      await until(() => panel.state === "open" && byId("downloadsListBox").querySelector("richlistitem"));
      check(downloads.contains(panel.anchorNode) && !gURLBar.focused &&
        byId("zen-unified-site-data-panel").state === "closed", "download panel has its own anchor");
      panel.hidePopup();
      await until(() => panel.state === "closed");
      await list.remove(item);
      await IOUtils.remove(file);
    }
    {
      const current = gBrowser.selectedTab;
      const makeTab = () => gBrowser.addTrustedTab("data:text/html,<title>NYRO</title>", {skipAnimation:true});
      const a = makeTab(), b = makeTab();
      gBrowser.selectedTab = a;
      await until(() => [a,b].every(t => t.linkedBrowser.contentTitle === "NYRO"));
      gBrowser.translateTabContextMenu();
      const menu = byId("tabContextMenu");
      const more = byId("nyro-tab-more-popup");
      const show = async tab => {
        const event = new window.Event("");
        tab.dispatchEvent(event);
        menu.openPopup(tab, "end_after", 0, 0, true, false, event);
        await until(() => menu.state === "open");
        const visible = [...menu.children].filter(e => bounds(e)[4] > 0);
        check(!visible.some((el, i) => el.localName === "menuseparator" &&
          (!i || !visible[i+1] || visible[i-1].localName === "menuseparator")), "tab menu separators");
        return visible.filter(e => e.localName !== "menuseparator").map(e => e.id);
      };
      const close = async () => {
        menu.hidePopup();
        await until(() => menu.state === "closed");
      };
      const normal = await show(a);
      check(normal.slice(0,3).join() === "context_zen-add-essential,context_toggleMuteTab,context_unloadTab" &&
        normal.includes("nyro-tab-more") && normal.includes("context_closeTab") && normal.length <= 9,
        "compact tab menu");
      byId("nyro-tab-more").openMenu(true);
      await until(() => more.state === "open");
      check(["context_zen-edit-tab-title", "context_moveTabOptions", "context_sendTabToDevice",
        "context_closeTabOptions"].every(id => more.contains(byId(id))), "secondary tab actions");
      byId("context_moveTabOptions").openMenu(true);
      await until(() => byId("moveTabOptionsMenu").state === "open");
      check(byId("context_zen-add-essential").parentElement === menu, "move menu keeps Essentials in place");
      await close();
      await show(a);
      byId("context_zen-add-essential").doCommand();
      await close();
      await until(() => a.hasAttribute("zen-essential"));
      const essential = await show(a);
      check(essential.slice(0,4).join() ===
        "context_zen-remove-essential,context_zen-edit-pinned-page,context_toggleMuteTab,context_unloadTab" &&
        byId("context_zen-edit-pinned-page").contains(byId("context_zen-edit-tab-icon")),
        "Essential actions first");
      byId("context_zen-remove-essential").doCommand();
      await close();
      await until(() => !a.hasAttribute("zen-essential"));
      await show(a);
      check(more.contains(byId("context_zen-edit-tab-icon")), "icon action back in secondary menu");
      byId("context_toggleMuteTab").doCommand();
      await close();
      check(a.muted, "tab mute command");
      gBrowser.addToMultiSelectedTabs(a);
      gBrowser.addToMultiSelectedTabs(b);
      const multi = await show(a);
      check(multi[1] === "context_toggleMuteSelectedTabs" && multi[2] === "context_unloadTab" &&
        multi.includes("context_duplicateTabs"), "tab multiselection");
      gBrowser.clearMultiSelectedTabs();
      await close();
      gBrowser.selectedTab = current;
      for (const t of [a,b]) gBrowser.removeTab(t, {animate:false});
      await delay(250);
    }

    {
      const prior = gBrowser.selectedTab;
      const newTab = await openPreparedTab(prior, "first-tab-frame.png");
      await delay(550);
      report.newTabURI = newTab.linkedBrowser.currentURI.spec;
      check(report.newTabURI === "about:newtab", "Ctrl+T opens the new tab page");
      const { AboutNewTab } = ChromeUtils.importESModule("resource:///modules/AboutNewTab.sys.mjs");
      const state = AboutNewTab.activityStream?.store.getState();
      const wallpaper = state?.Wallpapers?.wallpaperList?.find(w => w.title === "blue-purple");
      report.wallpaper = {
        categories: state?.Wallpapers?.categories, url: wallpaper?.wallpaperUrl,
        enabled: state?.Prefs?.values["newtabWallpapers.user.enabled"],
        selected: state?.Prefs?.values["newtabWallpapers.wallpaper"],
        author: wallpaper?.attribution?.name.string,
      };
      check(report.wallpaper.enabled && report.wallpaper.selected === "blue-purple" &&
        report.wallpaper.author === "Martin Martz" && report.wallpaper.url?.startsWith("chrome:") &&
        !report.wallpaper.categories.includes("firefox") &&
        !state.Wallpapers.wallpaperList.some(w => w.category === "firefox"), "offline new tab and filtered wallpaper catalog");
      await capture(window, "newtab.png");
      checkDownloads("new tab");
      gBrowser.selectedTab = prior;
      gBrowser.removeTab(newTab, {animate: false});
      if (placeholder && placeholder !== prior) {
        gBrowser.selectedTab = placeholder;
        await until(() => gBrowser.selectedTab === placeholder && placeholder.linkedPanel);
        check(placeholder.linkedBrowser.currentURI.spec === "about:blank",
          "activate deferred workspace placeholder");
        gBrowser.selectedTab = prior;
        await until(() => gBrowser.selectedTab === prior);
      }
      await delay(200);
      const warning = document.getElementById("fullscreen-warning");
      PointerlockFsWarning.show("https://video.example.org", warning.id, 5000, 100, false);
      if (warning.hidden) PointerlockFsWarning._state = "onscreen";
      warning.dataset.identity = "verifiedDomain";
      // Occluded windows may defer animation frames.
      await until(() => getComputedStyle(warning).opacity === "1" &&
        warning.textContent.includes("example.org") && warning.getBoundingClientRect().width > 0);
      const box = warning.getBoundingClientRect();
      report.fullscreenWarning = [bounds(warning), window.innerHeight - box.bottom,
        getComputedStyle(warning).transition, getComputedStyle(warning).opacity];
      check(getComputedStyle(warning).translate === "none" && getComputedStyle(warning).opacity === "1" &&
        box.top > window.innerHeight * .5 && window.innerHeight - box.bottom >= 75 &&
        box.height >= 32 && box.height < 95 && warning.textContent.includes("example.org") &&
        document.getElementById("fullscreen-exit-button").textContent.includes("Esc"), "bottom fullscreen notice");
      await capture(window, "fullscreen-notice.png", new window.DOMRect(
        Math.max(0, Math.floor(box.left) - 32), Math.max(0, Math.floor(box.top) - 28), Math.ceil(box.width) + 64, Math.ceil(box.height) + 56));
      PointerlockFsWarning._state = "hidden";
      PointerlockFsWarning.handleEvent({ type: "mousemove", clientY: window.innerHeight / 2 });
      const fadeStart = performance.now();
      await until(() => {
        report.fadeOut = {
          ms: Math.round(performance.now() - fadeStart),
          occluded: document.hidden,
          state: PointerlockFsWarning._state,
          opacity: getComputedStyle(warning).opacity,
          open: warning.matches(":popover-open"),
        };
        return warning.hidden && !report.fadeOut.open;
      });
      check(warning.hidden && !warning.matches(":popover-open"), "fade out completes");
      PointerlockFsWarning._state = "ontop";
      await until(() => warning.matches(":popover-open") && getComputedStyle(warning).opacity === "1");
      check(warning.getBoundingClientRect().top < 36, "intentional reveal near the pointer");
      PointerlockFsWarning.close(warning.id);
      check(warning.hidden && !warning.matches(":popover-open"), "instant cleanup on exit");
      window.fullScreen = true;
      await delay(520);
      FullScreen.showNavToolbox(false);
      await delay(200);
      report.f11 = dims();
      const close = report.f11[".titlebar-close"];
      check(window.fullScreen && close[0] >= 0 && close[0] < 60 && close[3] > 0 &&
        (document.documentElement.hasAttribute("zen-single-toolbar")
          ? report.f11["#PanelUI-menu-button"][2] > window.innerHeight - 80
          : report.f11["#PanelUI-menu-button"][0] > window.innerWidth / 2), "F11 window buttons stay left");
      await capture(window, "f11.png", new window.DOMRect(0, 0, window.innerWidth, 86));
      window.fullScreen = false;
      await delay(500);
      document.documentElement.setAttribute("inDOMFullscreen", "true");
      check(bounds(document.querySelector(".titlebar-close"))[3] === 0 &&
        bounds(document.getElementById("zen-appcontent-navbar-wrapper"))[4] === 0,
        "site fullscreen hides window controls and browser strip");
      document.documentElement.removeAttribute("inDOMFullscreen");
      await delay(100);
    }
    const { ZenSettings } = ChromeUtils.importESModule(
      "resource:///modules/zen/settings/ZenSettings.sys.mjs"
    );
    const { NYROUpdate, kNYROVersion } = ChromeUtils.importESModule("resource:///modules/NYROUpdate.sys.mjs");
    let updateSidebar;
    const subscribe = NYROUpdate.subscribe;
    NYROUpdate.subscribe = function (render) {
      updateSidebar = render;
      return subscribe.call(this, render);
    };
    const settings = ZenSettings.open("general");
    try {
      await until(() => settings.gZenSettingsWindow);
    } finally {
      delete NYROUpdate.subscribe;
    }
    const doc = settings.document;
    await doc.l10n.ready;
    const sidebarUpdate = doc.getElementById("nyro-settings-update");
    const heading = doc.getElementById("zen-settings-title");
    await doc.fonts.ready;
    check(settings.getComputedStyle(heading).fontWeight === "800" &&
      [...doc.fonts].some(f => f.family.includes("Montserrat") && f.status === "loaded"),
      "settings headings use bundled Montserrat ExtraBold");
    check(sidebarUpdate.hidden && doc.getElementById("nyro-settings-version").textContent.includes(kNYROVersion),
      "no update offered on startup without an available version");
    updateSidebar({ phase: "available", version: "1.2.3" });
    await until(() => sidebarUpdate.innerText.includes("Herunterladen") &&
      sidebarUpdate.innerText.includes("Update verfügbar"));
    const updateRect = sidebarUpdate.getBoundingClientRect();
    check(updateRect.height > 0 && sidebarUpdate.innerText.includes("1.2.3a") &&
      sidebarUpdate.nextElementSibling.dataset.action === "open-about" &&
      updateRect.bottom <= sidebarUpdate.nextElementSibling.getBoundingClientRect().top &&
      updateRect.bottom < settings.innerHeight, "visible update action above About NYRO");
    await capture(settings, "settings-update.png");
    updateSidebar({ phase: "downloading", version: "1.2.3", loaded: 2, total: 5 });
    check(sidebarUpdate.innerText.includes("40%"), "settings download progress");
    updateSidebar({ phase: "ready", version: "1.2.3" });
    await until(() => sidebarUpdate.innerText.includes("Neu starten"));
    updateSidebar({ phase: "current" });
    check(sidebarUpdate.hidden, "current release has no update action");
    check(doc.getElementById("zen-settings-default-browser").hidden &&
      doc.querySelector('[data-pref="browser.shell.checkDefaultBrowser"]').closest(".zen-settings-row").hidden &&
      Services.prefs.prefIsLocked("browser.shell.checkDefaultBrowser"), "portable shell controls");
    await IOUtils.makeDirectory(path("zen"));
    await IOUtils.makeDirectory(PathUtils.join(path("zen"), "Profiles"));
    for (const folder of ["abc.release", "test.other"]) {
      await IOUtils.makeDirectory(PathUtils.join(path("zen"), "Profiles", folder));
    }
    await IOUtils.writeUTF8(PathUtils.join(path("zen"), "profiles.ini"),
      "[InstallABC]\nDefault=Profiles/abc.release\n[Profile0]\nIsRelative=1\nName=Release\nPath=Profiles/abc.release\n[Profile1]\nName=Other\nIsRelative=1\nPath=Profiles/test.other\nDefault=1\n" +
      "[Profile2]\nName=Missing\nIsRelative=1\nPath=Profiles/missing\n[Profile3]\nName=Duplicate\nIsRelative=1\nPath=Profiles/ABC.release\n");
    const open = doc.querySelector('[data-action="nyro-profiles"]');
    report.importButton = open.textContent;
    check(open.textContent === "Profile & Import" && !!open.getBoundingClientRect().width, "import button");
    await capture(settings, "settings.png");
    Services.prefs.setBoolPref("nyro.appearance.glass", false);
    const aboutWindow = () => Services.wm.getMostRecentWindow("Browser:About");
    const openAbout = async trigger => {
      trigger();
      await until(() => aboutWindow()?.zenAboutDialog && !aboutWindow().closed);
      const win = aboutWindow();
      await win.document.l10n.ready;
      await delay(240);
      return win;
    };
    const openAboutButton = () => doc.querySelector('[data-action="open-about"]').click();
    const about = await openAbout(openAboutButton);
    const info = about.document;
    const dot = name => info.querySelector(".titlebar-" + name);
    const content = info.getElementById("zen-about-content");
    const buttons = [...info.querySelectorAll(".titlebar-button")].map(bounds).filter(b => b[3]);
    report.about = {
      title: info.title, build: about.zenAboutDialog.buildInfo,
      size: [about.innerWidth, about.innerHeight, content.clientHeight, content.scrollHeight],
      buttons, text: content.textContent.trim().replace(/\s+/g, " "),
    };
    await capture(about, "about.png");
    const renderUpdate = (phase, data) => about.zenAboutDialog.renderUpdate({ phase, ...data });
    const updateButton = info.getElementById("nyro-check-update");
    const refresh = info.getElementById("nyro-refresh-update");
    const bar = info.getElementById("nyro-update-progress");
    const nextVersion = "0.3.0";
    renderUpdate("available", { version: nextVersion });
    await delay(90);
    check(!refresh.hidden && refresh.title.includes("Updates suchen") &&
      refresh.getAttribute("aria-label") === refresh.title && refresh.getBoundingClientRect().width >= 24 &&
      info.getElementById("nyro-update-label").textContent === "NYRO " + nextVersion + "a",
      "check again alongside the offered update");
    await capture(about, "update-offer.png");
    renderUpdate("downloading", { version: nextVersion, loaded: 63379658, total: 158449143 });
    await capture(about, "update-progress.png");
    check(bar.value === 63379658 && bar.max === 158449143 && bar.getBoundingClientRect().width > 250 &&
      info.getElementById("nyro-update-status").textContent.includes("63,4 / 158,4 MB · 40 %") &&
      refresh.hidden && updateButton.textContent === "Abbrechen" && content.scrollHeight <= content.clientHeight + 1,
      "visible update download progress");
    renderUpdate("downloading", { version: nextVersion, loaded: 400000, total: -1 });
    check(!bar.hasAttribute("value") && info.getElementById("nyro-update-status").textContent === "0,4 MB",
      "unknown update length");
    renderUpdate("verifying", { version: nextVersion });
    await delay(80);
    check(updateButton.hidden && info.getElementById("nyro-update-status").textContent.includes("Signatur"),
      "update signature check");
    renderUpdate("ready", { version: nextVersion });
    await delay(90);
    check(bar.parentElement.hidden && updateButton.textContent === "Neu starten" && !refresh.hidden &&
      content.scrollHeight <= content.clientHeight + 1, "check again before restarting");
    await capture(about, "update-ready.png");
    renderUpdate("idle");
    await delay(90);
    check(refresh.hidden && info.documentElement.getAttribute("title") === "Über NYRO" &&
      info.getElementById("zen-about-version-text").textContent.includes("0.2.1a") &&
      info.getElementById("nyro-check-update").textContent.includes("Updates suchen") &&
      info.querySelector('#zen-about-community a[href="https://github.com/NYRO-LAB/NYRO"]')?.textContent === "NYRO" &&
      info.querySelector('#zen-about-community a[href="https://github.com/zen-browser/desktop"]')?.textContent === "Zen Browser" &&
      info.querySelectorAll('#nyro-project-links a[href^="https://github.com/NYRO-LAB/NYRO/"]').length === 2 &&
      info.getElementById("zen-about-firefox-version").textContent === Services.appinfo.platformVersion &&
      report.about.build.includes(Services.appinfo.appBuildID) && !report.about.text.includes("1.27.1b") &&
      info.getElementById("zen-about-version").getAttribute("aria-label") === "Versionsinfos kopieren" &&
      info.querySelectorAll("#zen-about-legal a[href^='about:']").length === 2, "NYRO version, copy and legal links");
    check(buttons.length === 3 && buttons.every(b => b[3] === 20 && b[4] === 28) &&
      Math.abs(Math.max(...buttons.map(b => b[1])) - about.innerWidth + 10) < 2,
      "About caption inset");
    check(content.scrollHeight <= content.clientHeight + 1 && content.scrollWidth <= content.clientWidth + 1 &&
      info.documentElement.hasAttribute("nyro-themed") &&
      info.getElementById("nyro-settings-background").style.getPropertyValue("--zen-main-browser-background") ===
      doc.getElementById("nyro-settings-background").style.getPropertyValue("--zen-main-browser-background"),
      "About layout and theme");
    const updateRow = info.getElementById("nyro-update-row");
    updateButton.click();
    await until(() => ["current", "failed"].includes(updateRow.dataset.phase));
    report.about.updateCheck = updateRow.dataset.phase;
    check(report.about.updateCheck === "current", "About received the offline helper version");
    const checkFixedAbout = async win => {
      const header = win.document.getElementById("nyro-about-header");
      const snapshot = () => [win.windowState, win.outerWidth, win.outerHeight];
      const before = snapshot();
      const flags = win.docShell.treeOwner.QueryInterface(Ci.nsIInterfaceRequestor)
        .getInterface(Ci.nsIAppWindow).chromeFlags;
      check(!(flags & (Ci.nsIWebBrowserChrome.CHROME_WINDOW_MINIMIZE |
        Ci.nsIWebBrowserChrome.CHROME_WINDOW_RESIZE)), "About native buttons disabled");
      const states = [];
      for (const id of ["min", "max"]) {
        const button = header.querySelector(".titlebar-" + id);
        const style = win.getComputedStyle(button, "::before");
        const rgb = style.backgroundColor.match(/\d+/g)?.slice(0, 3).map(Number);
        states.push([button.disabled, style.backgroundColor, win.getComputedStyle(button, "::after").display]);
        button.click();
        await delay(120);
        check(button.disabled && rgb?.length === 3 && Math.max(...rgb) - Math.min(...rgb) < 10 &&
          win.getComputedStyle(button, "::after").display === "none" && String(before) === String(snapshot()),
          "About disabled " + id);
      }
      header.dispatchEvent(new win.MouseEvent("dblclick", {bubbles:true, button:0, detail:2}));
      await delay(180);
      (report.about.fixed ??= []).push({before, after: snapshot(), flags, states});
      check(win.windowState === win.STATE_NORMAL && String(before) === String(snapshot()), "fixed About header");
    };
    await checkFixedAbout(about);
    openAboutButton();
    check(aboutWindow() === about, "reuse About");
    dot("close").click();
    await until(() => about.closed && !aboutWindow());
    const standalone = await openAbout(() => {
      showUpdateNotice(window, noticeText);
      byId("nyro-update-open").click();
    });
    check(!byId("nyro-update-notice"), "opening About dismisses the update notice");
    await checkFixedAbout(standalone);
    report.about.standalone = [standalone.document.documentElement.hasAttribute("nyro-themed"), bounds(standalone.document.querySelector(".titlebar-close"))];
    check(standalone.document.documentElement.hasAttribute("nyro-themed") &&
      bounds(standalone.document.querySelector(".titlebar-close"))[3] === 20,
      "standalone About uses NYRO window");
    const previous = gBrowser.selectedTab;
    standalone.document.querySelector('#zen-about-legal a[href="about:license"]').click();
    await until(() => gBrowser.selectedTab !== previous && gBrowser.currentURI.spec === "about:license");
    check(standalone.location.href.endsWith("zen-about.xhtml"), "licenses open outside About");
    gBrowser.removeTab(gBrowser.selectedTab, {animate: false});
    standalone.document.getElementById("zen-about-escape-key").doCommand();
    await until(() => standalone.closed);
    settings.focus();
    await delay(180);
    for (const dir of ["Synthetic-local-example-long-directory-0", "Local-0", "Local-2"]) await IOUtils.makeDirectory(path(dir));
    open.click();
    const list = doc.getElementById("nyro-source-list");
    await until(() => list.itemCount === 2);
    check(list.selectedIndex === 0 && list.label.includes("Release"), "install default");
    const sources = settings.gZenSettingsWindow.sections.profiles;
    const releaseFolder = sources.source.clone();
    doc.l10n.setAttributes(doc.getElementById("nyro-result"), "nyro-no-source");
    list.selectedIndex = 1;
    sources.addFolder(releaseFolder, "Manual", true);
    check(list.itemCount === 2 && list.selectedIndex === 0 && sources.source.equals(releaseFolder) &&
      !doc.getElementById("nyro-result").hasAttribute("data-l10n-id"),
      "manual selection reuses profile and drops stale messages");
    check(doc.querySelector("#nyro-profile-list strong")?.textContent === "NYRO", "default profile label");
    await capture(settings, "profiles.png");
    {
      const file = Services.dirsvc.get("ProfD", Ci.nsIFile).parent;
      file.append("NYRO-test-settings.json");
      const pick = async () => ({ file, replace: file.exists() });
      const backup = id => doc.getElementById("nyro-backup" + (id ? "-" + id : ""));
      const option = id => doc.querySelector('#nyro-backup input[data-setting="' + id + '"]');
      const applyBackup = async () => {
        const button = backup("apply");
        check(!button.disabled && !!button.getBoundingClientRect().width, "backup action visible");
        button.click();
        await until(() => !backup().open || !backup("error").hidden);
        if (backup().open) throw new Error("Settings transfer failed");
        await delay(80);
      };
      const home = "browser.startup.homepage";
      const dir = "download.directory";
      const key = "nyro.appearance.raised";
      const before = Services.prefs.getBoolPref(key);
      const originalHome = Services.prefs.prefHasUserValue(home) ? Services.prefs.getStringPref(home) : null;
      Services.prefs.setStringPref(home, "https://example.org/private-start");
      await sources.transfer("export-settings", pick);
      check(backup().open && !option(home).checked && !option(dir).checked, "private settings opt in");
      backup("all").click();
      check(backup("apply").disabled, "empty selection disabled");
      backup("all").click();
      check(!option(home).checked && !option(dir).checked, "bulk action excludes personal settings");
      await capture(settings, "settings-export.png");
      await applyBackup();
      const exportData = await IOUtils.readJSON(file.path);
      const values = exportData.settings;
      report.backupKeys = Object.keys(values).length;
      check(exportData.format === "nyro-settings" && values[key] === before && report.backupKeys > 80 &&
        !Object.hasOwn(values, home) && !Object.hasOwn(values, dir) &&
        !JSON.stringify(exportData).includes("private-start") &&
        !Object.keys(values).some(id => /^(toolkit\.telemetry|services\.sync|nyro\.update|browser\.ml|browser\.download\.dir)/.test(id)),
        "portable settings export");
      await sources.transfer("export-settings", pick);
      option(home).click();
      option(dir).click();
      await applyBackup();
      const full = (await IOUtils.readJSON(file.path)).settings;
      check(full[home] === "https://example.org/private-start" && !!full[dir], "optional settings exported");
      const write = data => IOUtils.writeJSON(file.path, { ...exportData, settings: data });
      await sources.transfer("import-settings", pick);
      check(!backup().open && backup("status").getAttribute("data-l10n-id") === "nyro-nothing",
        "unchanged full backup needs no writes");
      const replacementHome = "https://example.org/recovered";
      const chosenDir = PathUtils.parent(PathUtils.profileDir);
      const oldFolderMode = Services.prefs.getIntPref("browser.download.folderList");
      const edited = { [home]: replacementHome, [dir]: chosenDir };
      if (full["zoom.default"]) edited["zoom.default"] = 1.2;
      if (full["workspace.theme"]) {
        edited["workspace.theme"] = { ...full["workspace.theme"], texture: 0.37 };
      }
      if (full["sidebar.width"]) edited["sidebar.width"] = 242;
      await write(edited);
      await sources.transfer("import-settings", pick);
      option(home).click();
      option(dir).click();
      await applyBackup();
      check(Services.prefs.getStringPref(home) === replacementHome &&
        Services.prefs.getComplexValue("browser.download.dir", Ci.nsIFile).path === chosenDir,
        "explicitly selected locations restored");
      await sources.transfer("backup-undo");
      check(Services.prefs.getStringPref(home) === full[home] &&
        Services.prefs.getIntPref("browser.download.folderList") === oldFolderMode, "restore old locations");
      report.backupServices = ["search.default", "zoom.default", "workspace.theme", "sidebar.width"]
        .filter(id => Object.hasOwn(full, id));
      await write({ [key]: !before, [home]: "https://example.org/other", [dir]: "desktop",
        "toolkit.telemetry.enabled": true, "nyro.youtube.dislikes": true,
        "privacy.sanitize.sanitizeOnShutdown": true });
      await sources.transfer("import-settings", pick);
      check(!backup("skipped").hidden && !option(home).checked && !option("nyro.youtube.dislikes").checked &&
        !option("privacy.sanitize.sanitizeOnShutdown").checked, "protected options require separate choices");
      backup("cancel").click();
      await delay(80);
      check(!backup().open && Services.prefs.getBoolPref(key) === before, "cancel keeps prefs");
      await sources.transfer("import-settings", pick);
      doc.querySelector('#nyro-backup [aria-controls="nyro-transfer-appearance"]').click();
      await until(() => option(key));
      check(option(key).checked, "preview changed appearance");
      await capture(settings, "settings-import.png");
      await applyBackup();
      check(!backup("undo").hidden && Services.prefs.getBoolPref(key) !== before &&
        Services.prefs.getStringPref(home) === full[home] && !Services.prefs.getBoolPref("nyro.youtube.dislikes") &&
        !Services.prefs.getBoolPref("toolkit.telemetry.enabled"), "import honors selection and locked settings");
      await sources.transfer("backup-undo");
      check(backup("undo").hidden && Services.prefs.getBoolPref(key) === before, "undo settings import");
      await write({ [key]: !before, [home]: "javascript:alert(1)" });
      let invalid = false;
      try { await sources.transfer("import-settings", pick); } catch { invalid = true; }
      check(invalid && !backup().open && Services.prefs.getBoolPref(key) === before, "reject unsafe backup before writes");
      if (originalHome === null) Services.prefs.clearUserPref(home);
      else Services.prefs.setStringPref(home, originalHome);
      await IOUtils.remove(file.path);
    }
    const rows = [...doc.querySelectorAll(".nyro-profile")];
    check(rows.length === 3 && rows[0].hasAttribute("data-active") &&
      rows[0].querySelector(".nyro-profile-default") && !doc.getElementById("nyro-manage"), "single profile manager");
    for (const i of [0, 1]) {
      const row = rows[i];
      row.querySelector(".nyro-profile-expand").click();
      await delay(120);
      check(!row.querySelector(".nyro-profile-details").hidden &&
        !!row.querySelector(".nyro-remove-profile") === (i === 1), "safe profile actions " + i);
      check(row.querySelectorAll(".nyro-path-value").length === 2 &&
        row.scrollWidth <= row.clientWidth + 1, "paths stay inside the card " + i);
      if (i === 1) await capture(settings, "profile-details.png");
      row.querySelector(".nyro-profile-summary").click();
    }
    const controller = settings.gZenSettingsWindow.sections.profiles.controller;
    check(typeof controller.renameProfile === "function" && typeof controller.createProfileWizard === "function" &&
      typeof controller.removeProfile === "function" && typeof controller.restart === "function" &&
      controller.ProfileService.defaultProfile.rootDir.path === PathUtils.profileDir &&
      !("flush" in controller.ProfileService), "native profile prompts with isolated service");
    if (typeof controller.ProfileService.asyncFlush === "function" && !("flush" in controller.ProfileService)) {
      await controller.flush();
      check(!rows[0].isConnected && doc.querySelectorAll(".nyro-profile").length === 3, "redraw after native actions");
    }
    await settings.gZenSettingsWindow.showNative("profiles");
    check(doc.getElementById("nyro-native").hidden && !doc.getElementById("zen-settings-pane-nyro").hidden,
      "old profiles link opens the integrated view");
    const dataButton = doc.getElementById("nyro-data");
    dataButton.click();
    const dialog = doc.getElementById("nyro-import");
    await until(() => dialog.open);
    const toggles = [...dialog.querySelectorAll("[data-import]")];
    check(toggles.map(t => t.dataset.import).sort().join() === "appearance,bookmarks,history,spaces" &&
      toggles.every(t => !t.pressed), "import choices exclude cookies and require consent");
    check(toggles.every(t => t.ariaLabel), "confirmation labels");
    check(doc.getElementById("nyro-start").disabled, "empty selection");
    await capture(settings, "import.png");
    toggles[3].click();
    await delay(80);
    check(toggles[3].pressed && !doc.getElementById("nyro-start").disabled, "toggle");
    dialog.close();
    await delay(100);
    dataButton.click();
    await until(() => dialog.open);
    check(toggles.every(t => !t.pressed), "reset consent");
    dialog.close();
    Services.prefs.clearUserPref("nyro.appearance.glass");
    const { holdClosedProfile, mergeImport, checkTarget, finishThemeImport, saveSpaceTheme } = await import(
      "chrome://browser/content/nyro/NYROImport.mjs"
    );
    let locked = false;
    try {
      holdClosedProfile(Services.dirsvc.get("ProfD", Ci.nsIFile)).close();
    } catch (error) {
      locked = error.message === "nyro-busy";
    }
    check(locked, "active profile was not locked");
    const { FileUtils } = ChromeUtils.importESModule("resource://gre/modules/FileUtils.sys.mjs");
    const source = new FileUtils.File(path("synthetic"));
    await IOUtils.makeDirectory(source.path);
    const file = (dir, name) => PathUtils.join(dir.path, name);
    await IOUtils.writeUTF8(file(source, "parent.lock"), "");
    holdClosedProfile(source).close();
    await IOUtils.writeUTF8(file(source, "prefs.js"),
      'user_pref("zen.tabs.vertical.right-side", true);\nuser_pref("privacy.trackingprotection.enabled", false);\n');
    await IOUtils.writeJSON(file(source, "zen-sessions.jsonlz4"), {
      spaces: [{ uuid: "test", name: "Synthetic", theme: {
        type: "gradient", opacity: 0.25, texture: 0.3125,
        gradientColors: [{ c: [0, 3, 5], isCustom: false, isPrimary: true,
          algorithm: "floating", lightness: 1, type: "undefined", position: { x: 178, y: 179 } }],
      } }],
      tabs: [{ zenWorkspace: "test", pinned: true, zenSyncId: "test-web", entries: [{url: "https://example.invalid/"}],
        formdata: {private: true}, storage: { secret: true } },
        { zenWorkspace: "test", zenSyncId: "test-normal", entries: [{url: "https://second.invalid/"}] }],
    }, { compress: true });
    // A cookie database directory deliberately makes any attempt to open it fail.
    await IOUtils.makeDirectory(file(source, "cookies.sqlite"));
    const { Sqlite } = ChromeUtils.importESModule("resource://gre/modules/Sqlite.sys.mjs");
    const { PlacesUtils } = ChromeUtils.importESModule("resource://gre/modules/PlacesUtils.sys.mjs");
    const db = await Sqlite.openConnection({ path: file(source, "places.sqlite") });
    try {
      await db.execute("CREATE TABLE moz_bookmarks(id, guid, parent, position, type, title, fk)");
      await db.execute("CREATE TABLE moz_places(id, url, title)");
      await db.execute("CREATE TABLE moz_historyvisits(id, place_id, visit_date, visit_type)");
      await db.execute("INSERT INTO moz_places VALUES(1,'https://import.example.invalid/','Example'),(2,'javascript:alert(1)','Blocked')");
      await db.execute("INSERT INTO moz_bookmarks VALUES(1,'toolbar_____',0,0,2,'Toolbar',NULL), (2,'NyroFolder01',1,0,2,'Imported',NULL), (3,'NyroWebEntry',2,1,1,'Bookmark',1), (4,'NyroBlocked1',2,2,1,'Script',2)");
      await db.execute("INSERT INTO moz_historyvisits VALUES(1,1,1740000000000456,1),(2,2,1740000000000789,1)");
    } finally {
      await db.close();
    }
    const current = Services.dirsvc.get("ProfD", Ci.nsIFile);
    const service = { defaultProfile: { rootDir: current } };
    const runImport = (...categories) => mergeImport(source, new Set(categories), service, current);
    let refused = false;
    try { checkTarget(service, source); } catch (error) { refused = error.message === "nyro-wrong-profile"; }
    check(refused, "reject a different active profile");
    refused = false;
    try { await runImport("cookies", "spaces"); } catch (error) { refused = error.message === "nyro-invalid"; }
    check(refused, "reject stale cookie selection");
    Services.cookies.add("keep.example.invalid", "/", "local-test", "example", true, true, false,
      Date.now() + 86400000, {}, Ci.nsICookie.SAMESITE_LAX, Ci.nsICookie.SCHEME_HTTPS, false);
    const b = PlacesUtils.bookmarks;
    const beforeImport = await b.insert({ parentGuid: b.toolbarGuid, url: "https://keep.example.invalid/", title: "Keep" });
    check(await runImport("bookmarks") === 2, "import bookmark folder and child");
    const importedURL = "https://import.example.invalid/";
    check(!(await PlacesUtils.history.hasVisits(importedURL)), "bookmarks only");
    check(await runImport("history") === 1, "import history only");
    await b.update({ guid: "NyroWebEntry", title: "Local title" });
    report.repeatCount = await runImport("bookmarks", "history");
    check(report.repeatCount === 0, "repeat imports ignore existing entries");
    const added = await b.fetch("NyroWebEntry");
    check((await b.fetch(beforeImport.guid))?.title === "Keep" && added.title === "Local title" &&
      added.parentGuid === "NyroFolder01" && !await b.fetch("NyroBlocked1"), "keep local bookmarks and folder structure");
    const visits = await PlacesUtils.history.fetch(importedURL, { includeVisits: true });
    check(visits.visits.length === 1, "no duplicate visit");
    await runImport("spaces");
    refused = false;
    try { await runImport("spaces"); } catch (error) { refused = error.message === "nyro-pending"; }
    check(refused, "keep pending spaces until restart");
    check(Services.cookies.getCookiesFromHost("keep.example.invalid", {}, true).some(c => c.name === "local-test"),
      "local cookies untouched");
    await IOUtils.writeJSON(file(source, "xulstore.json"), {
      "chrome://browser/content/browser.xhtml": { "navigator-toolbox": {width: "198px"} }
    });
    check(await runImport("appearance") === 3, "applying layout");
    await delay(350);
    const background = document.getElementById("zen-browser-background");
    report.theme = [gZenWorkspaces.getActiveWorkspace()?.theme,
      background.style.getPropertyValue("--zen-grainy-background-opacity"), backdrop()];
    check(report.theme[0].texture === 0.3125 && report.theme[0].opacity === 0.25 &&
      report.theme[0].gradientColors[0]?.lightness === 1 && report.theme[1] === "0.3125", "active theme import");
    check(Services.prefs.getBoolPref("zen.tabs.vertical.right-side") &&
      Services.prefs.getBoolPref("privacy.trackingprotection.enabled"), "active preferences");
    const sidebar = await IOUtils.readJSON(path("nyro-import-spaces.jsonlz4"), { decompress: true });
    check(sidebar.tabs.length === 2 && !sidebar.tabs[0].formdata && !sidebar.tabs[0].storage,
      "web tab filtering");
    Services.prefs.setStringPref("nyro.appearance.pendingTheme", "{broken");
    finishThemeImport(window);
    check(!Services.prefs.prefHasUserValue("nyro.appearance.pendingTheme"), "ignore damaged old theme once");
    Services.prefs.setStringPref("nyro.appearance.pendingTheme", JSON.stringify(report.theme[0]));
    finishThemeImport(window);
    check(!Services.prefs.prefHasUserValue("nyro.appearance.pendingTheme") &&
      gZenWorkspaces.getActiveWorkspace().theme.texture === 0.3125, "deferred theme");
    check(Services.prefs.getIntPref("dom.ipc.keepProcessesAlive.privilegedabout") === 0, "no spare about process");
    check(Services.prefs.getIntPref("media.mediasource.eviction_threshold.video", 150 * 1024 * 1024) >= 150 * 1024 * 1024 &&
      Services.prefs.getIntPref("media.mediasource.eviction_threshold.audio", 20 * 1024 * 1024) >= 20 * 1024 * 1024,
      "media quotas preserve native playback headroom");
    {
      const holder = new StructuredCloneHolder("test", null, new Uint8Array([5, 8, 13]));
      const first = new StructuredCloneHolder("test", null, { holder });
      const second = new StructuredCloneHolder("test", null, { holder });
      holder.discard();
      holder.discard();
      check(!holder.dataSize, "sent payload released");
      for (const copy of [first, second]) {
        const received = copy.deserialize(window).holder;
        check(received.deserialize(window, true)[1] === 8 && received.dataSize > 0,
          "each receiver retains its own payload");
        check(received.deserialize(window)[2] === 13 && !received.dataSize,
          "last read releases the received payload");
      }
    }
    {
      const { BaseProcess, SubprocessConstants } = ChromeUtils.importESModule(
        "resource://gre/modules/subprocess/subprocess_common.sys.mjs"
      );
      const blocks = [[1, 2, 3, 4, 5], [6, 7, 8], [9, 10, 11, 12]];
      const worker = {
        async call(method) {
          if (method === "wait") return { exitCode: 0 };
          if (!blocks.length) throw { errorCode: SubprocessConstants.ERROR_END_OF_FILE };
          return { buffer: Uint8Array.from(blocks.shift()).buffer };
        },
      };
      const { stdout } = new BaseProcess(worker, 1, [undefined, 1], 0);
      const pieces = await Promise.all([2, 1, 5, 4].map(length => stdout.read(length)));
      const received = pieces.map(buffer => Array.from(new Uint8Array(buffer)).join(","));
      check(received.join("|") === "1,2|3|4,5,6,7,8|9,10,11,12" && !stdout.dataAvailable,
        "queued native reads preserve boundaries across partially consumed buffers");
    }
    check(Services.prefs.getIntPref("image.mem.surfacecache.max_size_kb") === 393216, "decoded image budget");
    check(Services.prefs.getIntPref("javascript.options.compact_on_user_inactive_delay") === 20000,
      "compact JavaScript heap while inactive");
    check(Services.prefs.getIntPref("image.mem.surfacecache.min_expiration_ms") === 10000,
      "expire unused image surfaces sooner");
    const ctl = settings.gZenSettingsWindow;
    const count = gBrowser.tabs.length;
    // drawSnapshot omits the Windows compositor behind glass.
    Services.prefs.setBoolPref("nyro.appearance.glass", false);
    ctl.showPane("advanced");
    const release = doc.getElementById("nyro-memory-release");
    release.scrollIntoView({block: "center"});
    await capture(settings, "performance.png");
    release.click();
    await until(() => !release.disabled);
    check(doc.getElementById("nyro-memory-status").dataset.l10nId === "nyro-memory-done" &&
      gBrowser.tabs.length === count, "manual memory release preserves tabs");
    ctl.showPane("appearance");
    await capture(settings, "appearance.png");
    const layoutPicker = doc.getElementById("zen-settings-layout");
    layoutPicker.scrollIntoView({block: "center"});
    const previews = [...layoutPicker.querySelectorAll("img")];
    await Promise.all(previews.map(img => img.decode()));
    check(previews.length === 3 && previews.every(img => img.naturalWidth === 160 &&
      img.src.endsWith("layout-" + img.parentElement.dataset.layout + ".svg") &&
      img.getBoundingClientRect().width > 100), "NYRO layout illustrations");
    await capture(settings, "layout-picker.png");
    const memoryToggle = doc.querySelector('[data-pref="nyro.tabs.showMemory"]');
    check(memoryToggle?.pressed && Services.prefs.getBoolPref("nyro.tabs.showMemory"), "hover memory default");
    memoryToggle.click();
    await until(() => !Services.prefs.getBoolPref("nyro.tabs.showMemory"));
    memoryToggle.click();
    await until(() => Services.prefs.getBoolPref("nyro.tabs.showMemory"));
    Services.prefs.clearUserPref("nyro.tabs.showMemory");
    const audioMode = doc.querySelector('[data-pref="nyro.tabs.audioIndicator"]');
    check(audioMode?.value === "wave" && audioMode.itemCount === 4 && audioMode.label.includes("Welle"), "audio indicator selector");
    audioMode.scrollIntoView({block: "center"});
    await capture(settings, "audio-settings.png");
    audioMode.value = "badge";
    audioMode.dispatchEvent(new settings.Event("command"));
    check(Services.prefs.getStringPref("nyro.tabs.audioIndicator") === "badge", "audio indicator preference");
    Services.prefs.clearUserPref("nyro.tabs.audioIndicator");
    check(!doc.querySelector('[data-pref="nyro.toolbar.swapSides"]'), "no swap option");
    const grain = doc.getElementById("nyro-texture");
    check(grain.valueAsNumber === 0.3125 && doc.getElementById("nyro-opacity").valueAsNumber === 0.25,
      "workspace settings");
    grain.value = "0.25";
    grain.dispatchEvent(new settings.Event("change"));
    check(gZenWorkspaces.getActiveWorkspace().theme.texture === 0.25, "change grain strength");
    grain.value = "0.3125";
    grain.dispatchEvent(new settings.Event("change"));
    check(doc.querySelectorAll(".nyro-nav-divider").length >= 4, "settings dividers");
    check(!document.getElementById("zen-compact-mode-toggle") &&
      !document.getElementById("zen-toggle-compact-mode") && !document.getElementById("cmd_zenCompactModeToggle") &&
      !document.getElementById("zen-context-menu-compact-mode-toggle"), "legacy toggle removed");
    const group = doc.getElementById("nyro-space-background");
    group.scrollIntoView({block:"center"});
    await capture(settings, "texture.png");
    const themeLayers = (win, node) => {
      const bg = win.getComputedStyle(node, "::after");
      const grain = win.getComputedStyle(node.querySelector(".zen-browser-grain"), "::after");
      return [bg.backgroundColor, bg.backgroundImage !== "none",
        grain.backgroundImage, grain.backgroundSize, grain.opacity, bg.colorScheme];
    };
    const settingsBg = doc.getElementById("nyro-settings-background");
    const compareLayers = () => {
      const browserLayer = themeLayers(window, background);
      const settingsLayer = themeLayers(settings, settingsBg);
      const base = getComputedStyle(document.getElementById("zen-main-app-wrapper")).backgroundColor;
      const settingsBase = settings.getComputedStyle(settingsBg).backgroundColor;
      (report.themeComparisons ??= []).push({browserLayer, settingsLayer, base, settingsBase});
      // Firefox may keep residual RGB values under fully transparent glass.
      const transparent = color => /^rgba\(\d+, \d+, \d+, 0\)$/.test(color);
      check(JSON.stringify(browserLayer) === JSON.stringify(settingsLayer) &&
        (settingsBase === base || [base, settingsBase].every(transparent)),
        "settings match workspace texture, color and scheme");
      return settingsLayer;
    };
    report.captions = [...doc.querySelectorAll(".titlebar-button")].map(bounds);
    check(doc.documentElement.hasAttribute("nyro-themed") &&
      settings.getComputedStyle(settingsBg).display !== "none", "settings backdrop visible");
    compareLayers();
    const space = gZenWorkspaces.getActiveWorkspace();
    const original = space.theme;
    const stop = original.gradientColors[0];
    saveSpaceTheme({ win: window, space }, { ...original, textureType: "sand", texture: 0.4,
      gradientColors: [stop, { ...stop, c: [55, 81, 115], lightness: 34, isPrimary: false }] });
    await delay(400);
    await capture(settings, "gradient.png");
    const gradient = compareLayers();
    const themed = await openAbout(openAboutButton);
    const themedBg = themed.document.getElementById("nyro-settings-background");
    check(JSON.stringify(gradient) === JSON.stringify(themeLayers(themed, themedBg)),
      "About matches imported color and grain");
    await capture(themed, "about-theme.png");
    themed.close();
    await until(() => themed.closed && !aboutWindow());
    settings.focus();
    check(gradient[1] && gradient[2].includes("sand-bg") &&
      grain.valueAsNumber === 0.4 && doc.getElementById("nyro-pattern").value === "sand" &&
      settingsBg.style.getPropertyValue("--zen-main-browser-background") ===
      background.style.getPropertyValue("--zen-main-browser-background"), "live gradient and pattern");
    saveSpaceTheme({ win: window, space }, original);
    Services.prefs.clearUserPref("nyro.appearance.glass");
    await delay(600);
    compareLayers();

    const appearanceLinks = doc.getElementById("nyro-web-style").children;
    check(appearanceLinks[1].textContent.includes("Zoom") && appearanceLinks[0].textContent.includes("Farben"), "website settings labels");
    const modeList = doc.getElementById("nyro-sidebar");
    for (const mode of ["push", "overlay", "fixed"]) {
      modeList.value = mode;
      modeList.dispatchEvent(new settings.Event("command"));
      await until(() => gZenCompactModeManager.preference === (mode !== "fixed") &&
        !document.documentElement.hasAttribute("zen-compact-animating"));
      await delay(350);
      check(modeList.value === mode && Services.prefs.getStringPref("nyro.sidebar.behavior") === mode, "select " + mode);
    }
    check(!document.querySelector("zen-library, #zen-library-button, #cmd_zenManageWorkspaces, #cmd_zenToggleLibrary, #zen-library-toggle") &&
      Services.prefs.prefIsLocked("zen.library.enabled") && !Services.prefs.getBoolPref("zen.library.enabled"),
      "library removed");
    Services.prefs.setBoolPref("nyro.appearance.glass", false);
    {
      const routes = window.gZenSpaceRoutingManager;
      routes.openSpaceRoutingSettings();
      await until(() => !doc.getElementById("nyro-add-route").disabled);
      doc.getElementById("nyro-add-route").click();
      const rule = doc.querySelector(".nyro-route");
      const input = rule.querySelector("input");
      rule.querySelector(".nyro-match").value = "regex";
      input.value = "[";
      input.dispatchEvent(new settings.Event("input", { bubbles: true }));
      check(rule.querySelector(".nyro-save").disabled && !rule.querySelector('[role="alert"]').hidden, "reject malformed pattern");
      rule.querySelector(".nyro-match").value = "contains";
      input.value = "example.org";
      rule.querySelector(".nyro-target").value = gZenWorkspaces.activeWorkspace;
      input.dispatchEvent(new settings.Event("input", { bubbles: true }));
      rule.querySelector(".nyro-save").click();
      check(routes.getAllRoutes().some(route => route.reference === "example.org" && route.openIn === gZenWorkspaces.activeWorkspace),
        "create link rule in settings");
      await capture(settings, "links.png");
      rule.querySelector(".nyro-remove").click();
      check(!routes.getAllRoutes().length, "remove link rule in settings");
    }
    report.disabled = [...doc.querySelectorAll("#zen-settings-pane-appearance [data-pref]:disabled")].map(el => el.dataset.pref);
    check(!doc.querySelector('[data-pane="containers"], [data-pane="integrations"], [data-action="open-mods"], [id*="settings-shortcuts-little"]'), "removed features");
    window.openTrustedLinkIn("about:preferences#privacy", "tab");
    await until(() => doc.querySelector("#nyro-native browser")?.currentURI?.spec?.endsWith("#privacy"));
    const embedded = () => doc.querySelector("#nyro-native browser")?.contentWindow;
    report.native = embedded()?.location.href;
    await capture(settings, "privacy.png");
    check(report.native?.includes("#privacy"), "embedded privacy");
    if (embedded()) {
      check(embedded().getComputedStyle(embedded().document.documentElement).colorScheme ===
        settings.getComputedStyle(doc.documentElement).colorScheme, "embedded color scheme");
      report.panes = [...embedded().document.querySelectorAll("#categories [view]")].filter(n => !n.hidden).map(n=> n.getAttribute("view"));
      check(!doc.querySelector('[data-pane="paneAi"]') &&
        !embedded().document.querySelector('#category-ai-features, [view="paneAi"]') &&
        doc.querySelector('#zen-settings-pane-language [data-pref="browser.translations.enable"]'),
        "settings exclude AI and keep translations");
      await ctl.showNative("paneAi");
      check(doc.documentElement.dataset.pane === "general" && doc.getElementById("nyro-native").hidden,
        "old AI links go to General");
      await ctl.showNative("panePrivacy");
      const sub = embedded().gSubDialog;
      if (sub) {
        await sub.open("chrome://browser/content/preferences/dialogs/colors.xhtml");
        await capture(settings, "colors.png");
        sub._topDialog.close();
      }
      await ctl.showNative("panePermissionsData");
      await capture(settings, "permissions.png");
      const permissionsDoc = embedded().document;
      check(!!permissionsDoc.querySelector("#permissions, #permissionBox, #locationSettingsButton") &&
        !permissionsDoc.querySelector("#dataCollection, #submitUsagePingBox, #submitHealthReportBox, #optOutStudiesEnabled, #automaticallySubmitCrashesBox"),
        "permissions present, reporting settings removed");
      await ctl.showNative("paneAppearance");
      await capture(settings, "web.png");
      for (const id of ["paneHome", "paneSync"]) {
        await ctl.showNative(id);
        await delay(250);
        const page = embedded().document;
        const unavailable = page.querySelectorAll(
          '#isNotDefaultPane, #isDefaultPane, #setDefaultButton, #alwaysCheckDefault, [data-l10n-id="is-not-default-browser-2"]'
        );
        check([...unavailable].every(node => !node.getClientRects().length),
          "portable default browser promo absent in " + id);
        await capture(settings, id + ".png");
      }
      // Search needs refresh ticks for each pane.
      if (Services.env.get("MOZ_HEADLESS") || !doc.hidden) {
        for (const item of doc.querySelectorAll(".zen-settings-category[data-native]")) {
          const id = item.dataset.native;
          await ctl.showNative(id);
          await delay(125);
          const live = embedded().document;
          const el = live.querySelector('setting-pane[data-category="'+id+'"]');
          const groups = [...el.querySelectorAll("setting-group")].filter(g => bounds(g)[3]);
          const measure = () => groups.map(group => {
            const field = group.querySelector("moz-fieldset");
            const box = field.shadowRoot.querySelector("#inputs");
            const [left, right] = bounds(box);
            const overflow = box.scrollWidth - box.clientWidth;
            check(left === 32 && right === embedded().innerWidth - 32 && overflow <= 1,
              "aligned settings group " + group.getAttribute("groupid") + " at " + settings.outerWidth);
            return [group.getAttribute("groupid"), left, right, overflow];
          });
          (report.settingsBounds ??= {})[id] = measure();
          if (id === "paneAccessibility") {
            const font = live.getElementById("defaultFont");
            const zoom = live.getElementById("defaultZoom");
            report.textDefaults = [bounds(font)[4], zoom.value, zoom.shadowRoot.querySelector("select").options.length];
            check(bounds(font)[4] < 48 && Number(zoom.value) > 0 && report.textDefaults[2] > 1, "font and zoom controls");
            const toggle = live.getElementById("useSmoothScrolling");
            const smooth = "general.smoothScroll";
            const initial = Services.prefs.getBoolPref(smooth);
            const had = Services.prefs.prefHasUserValue(smooth);
            const button = toggle.shadowRoot.querySelector("button");
            check(toggle.localName === "moz-toggle" && toggle.pressed === initial, "toggle reflects preference");
            button.click();
            await delay(120);
            check(Services.prefs.getBoolPref(smooth) !== initial && toggle.pressed !== initial, "toggle persists change");
            button.click();
            await delay(120);
            check(Services.prefs.getBoolPref(smooth) === initial, "toggle reverses change");
            if (!had) Services.prefs.clearUserPref(smooth);
          }
          if (Services.env.get("MOZ_HEADLESS")) {
            const width = settings.outerWidth;
            settings.resizeTo(770, settings.outerHeight);
            await delay(120);
            (report.narrowSettings ??= {})[id] = measure();
            await capture(settings, "narrow-" + id + ".png");
            settings.resizeTo(width, settings.outerHeight);
            await delay(100);
          }
          await capture(settings, id + ".png");
          check(embedded().location.hash.toLowerCase() === "#" + id.slice(4).toLowerCase(), "navigation to " + id);
        }
        const searchBox = doc.getElementById("zen-settings-filter");
        const enter = value => {
          searchBox.value = value;
          searchBox.dispatchEvent(new settings.Event("input", { bubbles: true }));
        };
        const host = doc.getElementById("nyro-native");
        await ctl.showNative("panePrivacy");
        enter("  ");
        check(!host.hidden && !ctl.filter.isActive, "whitespace keeps embedded settings visible");
        check(ctl.preferences.category("paneDownloads-applications") === "paneDownloads" &&
          ctl.preferences.category("panePrivacy-history") === "panePrivacy", "deep link categories");
        enter("Downloads");
        const filesLink = doc.querySelector("#nyro-filter-links button");
        check(filesLink?.textContent.includes("Downloads") && doc.getElementById("zen-settings-filter-empty").hidden &&
          doc.querySelector('.zen-settings-category[data-pane="paneSync"]').hasAttribute("data-filter-miss"),
          "embedded categories in local results");
        filesLink?.click();
        await until(() => embedded().location.hash === "#downloads");
        enter("Passwort");
        doc.getElementById("zen-settings-filter-more").click();
        await until(() => embedded().location.hash.toLowerCase() === "#searchresults");
        check(!host.hidden && searchBox.value === "Passwort" && ctl.currentPane === "paneDownloads" &&
          doc.getElementById("zen-settings-title").dataset.l10nId === "zen-settings-window-filter-results",
          "search keeps its title, query and return section");
        await capture(settings,"search.png");
        check(!embedded().document.getElementById("header-searchResults").getClientRects().length &&
          !!doc.getElementById("zen-settings-title").getClientRects().length, "single search results heading");
        doc.getElementById("nyro-back").click();
        await until(() => embedded().location.hash === "#downloads");
        check(!host.hidden && !searchBox.value && !embedded().gSearchResultsPane.searchInput.value &&
          doc.getElementById("nyro-back").hidden, "back to downloads clears both searches");
      }
      await ctl.showNative("profiles");
      check(doc.getElementById("nyro-native").hidden && !doc.getElementById("nyro-profile-list").hidden &&
        doc.documentElement.dataset.pane === "nyro", "integrated profile manager");
    }
    check(gBrowser.tabs.length === count, "extra tab");
    ctl.showPane("general");
    check(doc.getElementById("nyro-native").hidden, "return to general");
    const caption = name => doc.querySelector(".titlebar-" + name);
    const activeButtons = report.captions.filter(r => r[3] > 0);
    check(activeButtons.length === 3 && activeButtons.every(r => r[3] === 20 && r[4] === 28) &&
      Math.abs(Math.max(...activeButtons.map(r => r[1])) - settings.innerWidth + 10) < 2, "settings caption inset");
    caption("max").click();
    await delay(250);
    check(settings.windowState === settings.STATE_MAXIMIZED && bounds(caption("restore"))[3] > 0, "maximize settings");
    caption("restore").click();
    await delay(250);
    check(settings.windowState === settings.STATE_NORMAL, "restore settings");
    caption("min").click();
    await delay(250);
    check(settings.windowState === settings.STATE_MINIMIZED, "minimize settings");
    settings.restore();
    await delay(200);
    caption("close").click();
    await delay(350);
    check(settings.closed, "close settings");
    check(!background.hasAttribute("nyro-settings-preview"), "restore normal space transitions");
    Services.prefs.clearUserPref("nyro.appearance.glass");
    if (!settings.closed) {
      settings.close();
    }
    if (window.windowState === window.STATE_MINIMIZED) {
      window.restore();
    }
    window.focus();
    await delay(350);
    report.check = [document.visibilityState, window.windowState];
    Services.prefs.setBoolPref("zen.tabs.vertical.right-side", false);
    Services.prefs.setStringPref("nyro.sidebar.behavior", "fixed");
    Services.prefs.setBoolPref("zen.view.sidebar-expanded", true);
    Services.prefs.setBoolPref("zen.view.use-single-toolbar", true);
    await delay(520);
    Services.prefs.setBoolPref("nyro.appearance.glass", false);
    await delay(150);
    const footerActions = document.getElementById("nyro-actions");
    const spaceLabel = document.querySelector("#nyro-space-switcher .toolbarbutton-text");
    const checkSidebar = side => {
      checkDownloads("sidebar " + side);
      const boxes = dims();
      const [left, right] = boxes["#navigator-toolbox"];
      const top = bounds(gBrowser.selectedBrowser.closest(".browserSidebarContainer"))[2];
      const edge = Services.prefs.getIntPref("zen.theme.content-element-separation", 8);
      check(Math.abs(top - edge) <= 1, "full-height page with sidebar on " + side);
      for (const id of [".titlebar-close", "#back-button", "#reload-button", "#nyro-space-switcher",
        "#unified-extensions-button", "#nyro-bookmarks", "#PanelUI-menu-button"]) {
        const [start, end, y, w, h] = boxes[id];
        const ref = id.startsWith("#nyro") || id.includes("extensions") || id.includes("PanelUI")
          ? boxes["#nyro-space-switcher"] : boxes[".titlebar-close"];
        check(w >= 19 && start >= left && end <= right && Math.abs(y + h / 2 - ref[2] - ref[4] / 2) <= 1,
          "sidebar row " + side + " " + id);
      }
      return boxes;
    };
    report.sidebarActions = checkSidebar("left");
    check(footerActions.parentElement.id === "zen-sidebar-foot-buttons" &&
      getComputedStyle(spaceLabel).display === "none", "sidebar address uses icon-only footer");
    await capture(window, "sidebar-address.png");
    for (const id of ["unified-extensions-button","nyro-bookmarks","PanelUI-menu-button"]) {
      const b = bounds(document.getElementById(id));
      check(b[0] >= 0 && b[1] <= report.sidebarActions["#navigator-toolbox"][1] &&
        b[2] > window.innerHeight - 80 && b[3] >= 26, "footer placement " + id);
    }
    Services.prefs.setBoolPref("zen.tabs.vertical.right-side", true);
    await delay(450);
    report.sidebarActionsRight = checkSidebar("right");
    await capture(window, "sidebar-address-right.png");
    document.getElementById("nyro-bookmarks").doCommand();
    await until(() => document.getElementById("customizationui-widget-panel")?.state === "open");
    document.getElementById("customizationui-widget-panel").hidePopup();
    await delay(220);
    PanelUI.show();
    await until(() => PanelUI.panel.state === "open");
    PanelUI.hide();
    await delay(220);
    {
      const rail = document.getElementById("navigator-toolbox");
      const style = rail.style;
      const width = style.width, variable = style.getPropertyValue("--zen-sidebar-width");
      style.width = "163px";
      style.setProperty("--zen-sidebar-width", "163px");
      for (const mode of ["fixed", "push", "overlay"]) {
        Services.prefs.setStringPref("nyro.sidebar.behavior", mode);
        await delay(450);
        await checkNotice("right", mode);
        rail.setAttribute("zen-user-show", "true");
        await delay(460);
        (report.smallSidebar ??= {})[mode] = checkSidebar(mode);
        await capture(window, "small-" + mode + ".png", new window.DOMRect(window.innerWidth - 196, 0, 196, window.innerHeight));
        rail.removeAttribute("zen-user-show");
      }
      Services.prefs.setStringPref("nyro.sidebar.behavior", "fixed");
      style.width = width;
      style.setProperty("--zen-sidebar-width", variable);
      await delay(500);
    }
    Services.prefs.clearUserPref("nyro.appearance.glass");
    Services.prefs.setBoolPref("zen.tabs.vertical.right-side", false);
    Services.prefs.setBoolPref("zen.view.use-single-toolbar", false);
    await delay(450);
    check(footerActions.parentElement.id === "nav-bar" &&
      getComputedStyle(spaceLabel).display !== "none", "switching back restores address layout");

    const { CustomizableUI: cui } = ChromeUtils.importESModule(
      "moz-src:///browser/components/customizableui/CustomizableUI.sys.mjs"
    );
    const probeId = "nyro-probe-browser-action";
    const puzzle = document.getElementById("unified-extensions-button");
    const placement = () => cui.getPlacementOfWidget(probeId)?.area;
    let activated = false;
    cui.createWidget({
      id: probeId, type: "custom", webExtension: true, removable: true,
      defaultArea: cui.AREA_NAVBAR, label: "NYRO Probe",
      onBuild(doc) {
        const node = doc.createXULElement("toolbaritem");
        node.id = probeId;
        node.setAttribute("data-extensionid", "nyro-test@example.invalid");
        node.className = "toolbaritem-combined-buttons unified-extensions-item";
        const action = doc.createXULElement("toolbarbutton");
        action.setAttribute("image", "chrome://browser/skin/zen-icons/hammer.svg");
        action.className = "unified-extensions-item-action-button";
        action.addEventListener("command", () => { activated = true; });
        node.append(action);
        return node;
      },
    });
    try {
      cui.addWidgetToArea(probeId, cui.AREA_NAVBAR);
      await delay(240);
      const probe = document.getElementById(probeId);
      const extPanel = gUnifiedExtensions.panel;
      report.extensionTest = {
        anchor: gUnifiedExtensions._button.id, panel: extPanel.id,
        parent: probe?.parentElement?.id, placement: placement(), pinned: !!probe?.hasAttribute("nyro-overflow"),
      };
      puzzle.dispatchEvent(new window.MouseEvent("mousedown", { bubbles: true, button: 0 }));
      await delay(450);
      Object.assign(report.extensionTest, {
        state: extPanel.state, anchorNode: extPanel.anchorNode?.id,
        dedicated: extPanel.hasAttribute("nyro-extensions"), menuItem: probe && bounds(probe),
      });
      check(extPanel.state === "open" && extPanel.hasAttribute("nyro-extensions"), "puzzle menu opens at toolbar button");
      check(extPanel.contains(probe) && bounds(probe)[3] > 0 && placement() === cui.AREA_NAVBAR,
        "extension only in panel, pin retained");
      if (probe) {
        probe.firstElementChild.doCommand();
        check(activated, "extension action works");
      }
      extPanel.hidePopup();
      await delay(160);
      window.gZenSiteDataPanel.togglePanel();
      await delay(380);
      report.extSite = [extPanel.state, extPanel.anchorNode?.id, extPanel.hasAttribute("nyro-extensions"),
        bounds(document.getElementById("zen-site-data-section-addons"))[3]];
      check(extPanel.state === "open" && !extPanel.hasAttribute("nyro-extensions") &&
        report.extSite[3] === 0, "site data panel stays separate");
      extPanel.hidePopup();
      await delay(180);
      Services.prefs.setBoolPref("nyro.toolbar.extensionsMenuOnly", false);
      await delay(220);
      report.extensionTest.restored = probe?.parentElement?.id;
      check(probe?.closest("#nav-bar") && bounds(probe)[3] > 0, "pinned extension restored");
      Services.prefs.setBoolPref("nyro.toolbar.extensionsMenuOnly", true);
      await delay(220);
      check(extPanel.contains(probe), "return extension to puzzle menu");
    } finally {
      cui.destroyWidget(probeId);
    }
    await delay(250);
    report.layout.multi = dims();
    PanelUI.show();
    await until(() => PanelUI.panel.state === "open");
    report.menuOpen = PanelUI.panel.state;
    report.menuVisible = [...document.querySelectorAll("#appMenu-mainView toolbarbutton")].filter(button => bounds(button)[3]).map(button => button.id);
    // The translate item can disappear on blank tabs.
    const translation = document.getElementById("appMenu-translate-button");
    const menuItems = () => [...translation.parentElement.children]
      .filter(el => el.getBoundingClientRect().height > 0 && getComputedStyle(el).visibility === "visible")
      .map(el => el.localName === "toolbarseparator" ? "|" : el.id);
    report.menuLayouts = [menuItems()];
    const originallyHidden = translation.hidden;
    translation.hidden = true;
    report.menuLayouts.push(menuItems());
    translation.hidden = originallyHidden;
    for (const items of report.menuLayouts) {
      check(!items.some((item, i) => item === "|" &&
        (!i || !items[i + 1] || items[i + 1] === "|")), "no empty menu sections");
    }
    const lastGroup = report.menuLayouts[1];
    check(lastGroup.indexOf("appMenu-settings-button") === lastGroup.indexOf("appMenu-extensions-themes-button") + 2,
      "one separator before settings when translation is hidden");
    document.getElementById("appMenu-more-button2").doCommand();
    await until(() => document.getElementById("appmenu-moreTools")?.hasAttribute("visible"));
    await delay(350);
    report.toolsState = PanelUI.panel.state;
    check(!report.menuVisible.includes("appMenu-downloads-button") &&
      !bounds(byId("appmenu-moreTools-button"))[4], "no duplicate downloads or toolbar editor");
    PanelUI.hide();
    await delay(300);
    document.getElementById("nyro-bookmarks").doCommand();
    await until(() => document.getElementById("customizationui-widget-panel")?.state === "open");
    const bookmarksPopup = document.getElementById("customizationui-widget-panel");
    await until(() => bookmarksPopup.querySelector("#PanelUI-bookmarks")?.hasAttribute("visible"));
    check(bounds(document.getElementById("panelMenuBookmarkThisPage"))[3] > 0, "native bookmark commands");
    bookmarksPopup.hidePopup();
    await delay(300);
    Services.prefs.clearUserPref("nyro.appearance.glass");
    await delay(300);
    const grainLayer = background.querySelector(".zen-browser-grain");
    report.surface = {
      base: backdrop()[1],
      color: backdrop()[3],
      grain: getComputedStyle(grainLayer, "::after").opacity,
      blend: getComputedStyle(grainLayer).mixBlendMode,
      backdrop: Services.prefs.getIntPref("widget.windows.mica.toplevel-backdrop", 0),
    };
    if (window.matchMedia("(-moz-windows-mica)").matches) {
      check(report.surface.base.endsWith(", 0)") && report.surface.color.endsWith(", 0.35)"),
        "no opaque layer under the dark workspace");
    }
    check(Math.abs(Number(report.surface.grain) - 0.3125 * 0.7) < 0.001, "native grain intensity");
    await capture(window, "glass.png");
    if (!Services.env.get("MOZ_HEADLESS")) {
      await delay(2400);
    }
    Services.prefs.setBoolPref("nyro.appearance.glass", false);
    await capture(window, "multi.png");
    {
      const tab = gBrowser.addTrustedTab("data:text/html,<title>Memory test</title>", {skipAnimation: true});
      const tooltip = byId("tabbrowser-tab-tooltip");
      const preview = byId("tab-preview-panel");
      const value = panel => panel.querySelector(".nyro-memory-value")?.textContent;
      const openTip = async () => {
        const triggerEvent = new window.MouseEvent("mousemove", { bubbles: true });
        tab.dispatchEvent(triggerEvent);
        tooltip.openPopup(tab, {position: "after_start", triggerEvent});
        await until(() => tooltip.state === "open");
      };
      const closeTip = async () => {
        tooltip.hidePopup();
        await until(() => tooltip.state === "closed");
      };
      await until(() => tab.label === "Memory test" && !tab.hasAttribute("busy"));
      check(Services.prefs.getBoolPref("nyro.tabs.showMemory"), "hover memory enabled");
      Services.prefs.setBoolPref("browser.tabs.hoverPreview.enabled", false);
      await openTip();
      await until(() => value(tooltip)?.startsWith("≈"));
      report.tabMemory = { tooltip: value(tooltip) };
      check(tooltip.label === tab.label && tooltip.querySelector(".nyro-memory-row").textContent.includes("RAM-Verbrauch")
        && bounds(tooltip.querySelector(".nyro-memory-value"))[3] > 16, "visible RAM estimate under the tab title");
      await closeTip();
      Services.prefs.setBoolPref("nyro.tabs.showMemory", false);
      await openTip();
      check(!tooltip.hasAttribute("nyro-memory") && !bounds(tooltip.querySelector(".nyro-memory-row"))[4] &&
        tooltip.label === tab.label, "disabling memory preserves the native tooltip");
      await closeTip();
      Services.prefs.clearUserPref("nyro.tabs.showMemory");
      Services.prefs.setBoolPref("browser.tabs.hoverPreview.enabled", true);
      gBrowser.tabContainer.ensureTabPreviewPanelLoaded();
      gBrowser.tabContainer.previewPanel.activate(tab);
      await until(() => preview.state === "open" && value(preview)?.startsWith("≈"));
      report.tabMemory.preview = value(preview);
      check(bounds(preview.querySelector(".nyro-memory-row"))[4] > 12, "RAM in thumbnail preview");
      gBrowser.tabContainer.previewPanel.deactivate(null, {force: true});
      await until(() => preview.state === "closed");
      Services.prefs.clearUserPref("browser.tabs.hoverPreview.enabled");
      check(gBrowser.discardBrowser(tab, true), "discard hover test tab");
      await until(() => tab.hasAttribute("pending"));
      await openTip();
      await until(() => value(tooltip) === "Inaktiv");
      report.tabMemory.inactive = value(tooltip);
      check(!tab.linkedPanel && tab.hasAttribute("pending"), "hover does not wake discarded tab");
      await closeTip();
      gBrowser.removeTab(tab, { animate: false });
    }
    {
      const tab = gBrowser.selectedTab;
      const content = tab.querySelector(".tab-content");
      const overlay = content.querySelector(".tab-icon-overlay");
      const icon = content.querySelector(".tab-icon-image");
      const old = bounds(content);
      const audio = () => {
        const layer = tab.querySelector(".tab-background > .tab-loading-burst");
        const wave = getComputedStyle(layer, "::after");
        const badge = getComputedStyle(overlay);
        const box = overlay.getBoundingClientRect();
        return {wave: wave.maskImage, opacity: wave.opacity, animation: wave.animationName,
          content: bounds(content), speaker: bounds(overlay), icon: bounds(icon),
          clickable: document.elementFromPoint(box.x + box.width/2, box.y + box.height/2) === overlay,
          display: badge.display, source: badge.listStyleImage};
      };
      const shot = name => capture(window, name + ".png", new window.DOMRect(
        0, Math.max(0, Math.floor(tab.getBoundingClientRect().top) - 48), 215, 132));
      tab.setAttribute("soundplaying", "true");
      await shot("audio");
      report.audio = {playing: audio()};
      const playing = report.audio.playing;
      check(playing.wave.includes("audio-wave.svg") && playing.opacity === "0.2" &&
        playing.clickable && JSON.stringify(old) === JSON.stringify(playing.content), "audio wave and mute target");
      if (!content.matches(":-moz-window-inactive")) {
        check(playing.animation === "nyro-audio-wave", "wave animation");
        const bars = () => getComputedStyle(tab.querySelector(".tab-loading-burst"), "::after");
        const positions = bars().maskPosition;
        const sizes = bars().maskSize;
        await delay(215);
        if (Services.env.get("MOZ_HEADLESS")) {
          check(bars().maskPosition === positions && bars().maskSize !== sizes, "fixed columns change height");
        }
      }
      Services.prefs.setBoolPref("nyro.tabs.animateWave", false);
      await delay(80);
      check(audio().animation === "none", "still wave");
      Services.prefs.clearUserPref("nyro.tabs.animateWave");
      overlay.dispatchEvent(new window.MouseEvent("click", {bubbles: true, button: 0}));
      await shot("audio-muted");
      report.audio.muted = audio();
      check(tab.muted && report.audio.muted.source.includes("audio-muted") &&
        report.audio.muted.animation === "none", "mute via native overlay");
      if (tab.muted) tab.toggleMuteAudio();
      Services.prefs.setStringPref("nyro.tabs.audioIndicator", "badge");
      await shot("audio-badge");
      report.audio.badge = audio();
      check(report.audio.badge.wave === "none" && report.audio.badge.clickable, "round audio badge");
      Services.prefs.setStringPref("nyro.tabs.audioIndicator", "strong");
      await delay(120);
      check(audio().opacity === "0.36", "stronger wave");
      Services.prefs.setStringPref("nyro.tabs.audioIndicator", "standard");
      await delay(120);
      check(audio().wave === "none", "standard audio control");
      Services.prefs.clearUserPref("nyro.tabs.audioIndicator");
      const tile = gBrowser.addTrustedTab("about:robots", {skipAnimation: true});
      gBrowser.pinTab(tile);
      await until(() => tile.linkedBrowser.currentURI.spec === "about:robots" && !tile.hasAttribute("busy"));
      tile.setAttribute("soundplaying", "true");
      const tileWave = () => {
        const row = tile.querySelector(".tab-content");
        const bg = tile.querySelector(".tab-background");
        const layer = bg.querySelector(".tab-loading-burst");
        const wave = getComputedStyle(layer, "::after");
        const outer = bg.getBoundingClientRect();
        const inner = layer.getBoundingClientRect();
        check(inner.height > 0 && inner.left >= outer.left && inner.top >= outer.top &&
          inner.bottom <= outer.bottom && inner.right <= outer.right &&
          getComputedStyle(bg).overflow === "hidden", "audio clipped inside painted tab background");
        const speaker = row.querySelector(".tab-icon-overlay");
        const r = speaker.getBoundingClientRect();
        return [bounds(row)[3], parseFloat(wave.width), r.width > 0 &&
          document.elementFromPoint(r.x + r.width/2, r.y + r.height/2) === speaker,
          tile.hasAttribute("soundplaying"), wave.maskImage, bounds(speaker),
          bounds(row.querySelector(".tab-icon-image")), bounds(row)];
      };
      await delay(400);
      report.audio.pinned = tileWave();
      check(!bounds(gZenWorkspaces.pinnedTabsContainer.separatorElement)[4] &&
        getComputedStyle(gZenWorkspaces.activeWorkspaceIndicator, "::before").content === "none",
        "pinned tab alone does not draw an Essentials divider");
      gZenPinnedTabManager.addToEssentials(tile);
      await delay(400);
      report.audio.essential = tileWave();
      check(bounds(gZenWorkspaces.activeWorkspaceIndicator)[4] === 0 &&
        bounds(gZenWorkspaces.pinnedTabsContainer.separatorElement)[4] > 0,
        "one separator after moving the last pin to essentials");
      await capture(window, "audio-tiles.png", new window.DOMRect(0, 0, 222, 254));
      gBrowser.selectedTab = tile;
      await delay(260);
      report.audio.selectedEssential = tileWave();
      await capture(window, "audio-selected.png", new window.DOMRect(0, 0, 222, 210));
      gBrowser.selectedTab = tab;
      Services.prefs.setBoolPref("zen.view.sidebar-expanded", false);
      await delay(480);
      report.audio.compact = tileWave();
      const measureRail = async right => {
        const layout = dims();
        const page = bounds(gBrowser.selectedBrowser.closest(".browserSidebarContainer"));
        const top = bounds(tile.querySelector(".tab-background"))[2];
        const close = document.querySelector(".titlebar-close");
        const red = bounds(close)[0] + parseFloat(getComputedStyle(close, "::before").left);
        const gap = top - page[2];
        (report.rails ??= []).push({right, gap, red, top, page, layout});
        check(gZenCompactModeManager.sidebarBehavior === "fixed" && gap >= 0 && gap <= 6,
          "icon-only Essentials align with page on " + (right ? "right" : "left"));
        const restingEdge = right ? page[0] : 12;
        check(Math.abs(red - restingEdge - 2) < 1, "2px dot inset with icon-only sidebar");
        await capture(window, right ? "audio-narrow-right.png" : "audio-narrow.png",
          new window.DOMRect(right ? window.innerWidth - 105 : 0, 0, 105, 254));
      };
      await measureRail(false);
      Services.prefs.setBoolPref("zen.tabs.vertical.right-side", true);
      await delay(480);
      await measureRail(true);
      Services.prefs.setBoolPref("zen.tabs.vertical.right-side", false);
      for (const role of ["pinned", "essential", "selectedEssential", "compact"]) {
        const [width, wave, hit, , , button, favicon, row] = report.audio[role];
        check(wave > 0 && wave <= width && hit, "audio in " + role);
        const size = role === "pinned" ? 16 : 20;
        check(favicon[3] === size && favicon[4] === size &&
          button[3] === size && button[4] === size, "favicon and mute control size in " + role);
        if (role !== "pinned") {
          check(Math.abs((favicon[0] + favicon[1]) - (row[0] + row[1])) <= 2 &&
            Math.abs(favicon[2] + size / 2 - row[2] - row[4] / 2) <= 1,
            "centered essential icon in " + role);
        }
      }
      Services.prefs.setBoolPref("zen.view.sidebar-expanded", true);
      tile.removeAttribute("soundplaying");
      gZenPinnedTabManager.removeEssentials(tile);
      gBrowser.removeTab(tile, {animate: false});
      await delay(480);
      tab.removeAttribute("soundplaying");
      await delay(100);
      check(audio().wave === "none", "silent tab has no wave");
    }
    check(getComputedStyle(document.getElementById("nyro-bookmarks")).listStyleImage.includes("zen-icons/bookmark-hollow.svg"),
      "toolbar bookmarks icon");
    check(getComputedStyle(document.getElementById("PanelUI-menu-button")).listStyleImage.includes("nyro/NYRO-outline.svg"),
      "NYRO menu icon");
    await capture(window, "actions.png", new window.DOMRect(window.innerWidth - 186, 0, 186, 38));
    const field = document.querySelector("#urlbar .urlbar-background");
    const shape = () => {
      const css = getComputedStyle(field);
      return {
        theme: css.getPropertyValue("--zen-border-radius"), global: css.getPropertyValue("--border-radius-medium"),
        address: css.borderTopLeftRadius, curve: css.getPropertyValue("corner-top-left-shape"),
        content: getComputedStyle(document.querySelector("#tabbrowser-tabpanels .browserSidebarContainer")).borderTopLeftRadius,
        shapePref: Services.prefs.getBoolPref("layout.css.corner-shape.enabled", false),
        top: bounds(field),
      };
    };
    report.radii = { auto: shape() };
    const fieldShot = async name => {
      const r = field.getBoundingClientRect();
      await capture(window, name, new window.DOMRect(Math.floor(r.x) - 4, Math.floor(r.y) - 2, 200, 39));
    };
    await fieldShot("field-auto.png");
    Services.prefs.setIntPref("zen.theme.border-radius", 12);
    await delay(200);
    report.radii.custom = shape();
    await fieldShot("field-custom.png");
    field.style.setProperty("corner-shape", "round", "important");
    report.radii.round = shape();
    await fieldShot("field-round.png");
    field.style.removeProperty("corner-shape");
    Services.prefs.clearUserPref("zen.theme.border-radius");
    Services.prefs.setIntPref("zen.view.window.scheme", 1);
    await capture(window, "light.png");
    await capture(window, "actions-light.png", new window.DOMRect(window.innerWidth - 186, 0, 186, 38));
    Services.prefs.setIntPref("zen.view.window.scheme", 0);
    await delay(250);
    report.mica = window.matchMedia("(-moz-windows-mica)").matches;
    const buttonBox = document.querySelector(".titlebar-buttonbox");
    if (window.InspectorUtils) {
      window.InspectorUtils.addPseudoClassLock(buttonBox, ":hover");
      await delay(180);
      await capture(window, "hover.png");
      window.InspectorUtils.removePseudoClassLock(buttonBox, ":hover");
    }
    report.osReducedMotion = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
    Services.prefs.setStringPref("nyro.sidebar.behavior", "push");
    await until(() => gZenCompactModeManager.preference && !document.documentElement.hasAttribute("zen-compact-animating"));
    await delay(400);
    const toolbox = document.getElementById("navigator-toolbox");
    const marker = () => {
      const css = getComputedStyle(toolbox, "::after");
      return css.content === "none" ? 0 : Number(css.opacity);
    };
    const checkEdge = (right, layout) => {
      const page = layout["#zen-tabbox-wrapper"];
      const edge = right ? window.innerWidth - page[1] : page[0];
      const x = right ? window.innerWidth - 6 : 6;
      const hit = document.elementFromPoint(x, window.innerHeight / 2)?.closest("#navigator-toolbox");
      (report.edges ??= []).push({right, edge, marker: marker(), hit: !!hit, box: layout["#navigator-toolbox"]});
      check(edge === 12 && marker() > 0.5 && hit === toolbox, "visible edge and hover target " + (right ? "right" : "left"));
    };
    report.layout.before = dims();
    const sample = async (right = false) => {
      const samples = [];
      const start = performance.now();
      do {
        await new Promise(resolve => window.requestAnimationFrame(resolve));
        const page = bounds(document.querySelector("#zen-tabbox-wrapper"));
        const browser = gBrowser.selectedBrowser;
        const stack = browser.parentElement;
        const surface = bounds(browser);
        const viewport = bounds(stack);
        const ahead = stack.hasAttribute("nyro-paint-ahead");
        if (ahead) {
          check(getComputedStyle(stack).overflowX === "clip" &&
            Math.abs(surface[0] + surface[1] - viewport[0] - viewport[1]) <= 1 &&
            Math.abs(surface[3] - viewport[3]) <= 1, "layout buffer keeps the visible frame aligned");
        }
        const left = ahead ? Math.max(viewport[0], surface[0]) : surface[0];
        const end = ahead ? Math.min(viewport[1], surface[1]) : surface[1];
        samples.push([Math.round(performance.now()-start), page[+right],
          bounds(document.querySelector("#urlbar"))[0], bounds(document.querySelector(".titlebar-close"))[0],
          page[+!right], right ? left : end, end-left, page[3], browser.clientWidth,
          getComputedStyle(browser).transform, surface[3], ahead]);
      } while (performance.now() - start < 420);
      return samples;
    };
    const checkSlide = (frames, direction, name) => {
      check(new Set(frames.map(f => f[1])).size > 2, "animated intermediate positions " + name);
      check(frames.every((f, i) => !i || direction * (f[1] - frames[i-1][1]) >= 0),
        "no overshoot or bounce " + name);
      check(frames.every(f => f[4] === frames[0][4] && f[5] === frames[0][5]),
        "opposite frame and content edge stationary " + name);
    };
    report.style = [getComputedStyle(toolbox).transition, getComputedStyle(toolbox).marginLeft,
      getComputedStyle(toolbox).getPropertyValue("--nyro-width"),document.elementFromPoint(2, 300)?.id];
    toolbox.setAttribute("zen-user-show","true");
    report.motion = await sample();
    await delay(150);
    report.layout.open = dims();
    check(marker() === 0, "marker hidden when expanded");
    check(getComputedStyle(toolbox).transitionProperty === "margin-left" &&
      getComputedStyle(toolbox).transitionTimingFunction.startsWith("cubic-bezier("), "one-sided push");
    await capture(window, "push.png");
    // Sample both the visual surface and the layout reported to the website.
    const previousTab = gBrowser.selectedTab;
    const fixture = new FileUtils.File(path("responsive.html"));
    await IOUtils.writeUTF8(fixture.path, `<!doctype html><meta charset="utf-8">
      <style>body{display:grid;grid-template-columns:1fr 30%;margin:0}
        aside{position:fixed;right:0;width:8px}main{width:80%;margin:auto}</style>
      <main>Resize test</main><aside></aside>
      <script>
        const widths = [];
        function record() {
          if (widths.at(-1) !== innerWidth) widths.push(innerWidth);
          document.title = "Widths " + widths.join(",");
        }
        addEventListener("resize", record);
        record();
      </script>`);
    const probe = gBrowser.addTrustedTab(Services.io.newFileURI(fixture).spec, {skipAnimation: true});
    gBrowser.selectedTab = probe;
    await until(() => probe.linkedBrowser.contentTitle?.startsWith("Widths "));
    await delay(240);
    const probeWidths = () => probe.linkedBrowser.contentTitle.slice(7).split(",").map(Number);
    const initialWidths = probeWidths();
    toolbox.removeAttribute("zen-user-show");
    report.back = await sample();
    await delay(160);
    report.siteWidths = probeWidths().slice(initialWidths.length - 1);
    check(report.back.every(f => f[9] === "none" && Math.abs(f[10] - f[8]) <= 1),
      "live page stays unscaled throughout push");
    check(Math.abs(report.siteWidths.at(-1) - probe.linkedBrowser.clientWidth) <= 1,
      "page layout matches viewport after push");
    check(report.siteWidths.length >= 5 && report.siteWidths.every((w, i, a) => !i ||
      (w > a[i - 1] && w - a[i - 1] < (a.at(-1) - a[0]) / 2)),
      "progressive layout updates while closing");
    gBrowser.selectedTab = previousTab;
    gBrowser.removeTab(probe, {animate: false});
    await delay(180);
    await capture(window, "closed.png");
    report.layout.closed = dims();
    checkEdge(false, report.layout.closed);
    report.mode = toolbox.getAttributeNames().filter(key => /hover|active|popup|empty|show/.test(key));
    {
      check(document.elementFromPoint(2, 300)?.closest("#navigator-toolbox") === toolbox, "hover strip");
      Services.prefs.setBoolPref("zen.view.compact.show-sidebar-and-toolbar-on-hover", false);
      document.elementFromPoint(2, 300).dispatchEvent(new window.MouseEvent("mouseover", { bubbles: true, clientX: 2, clientY: 300 }));
      report.hoverMotion = await sample();
      await delay(100);
      report.hover = [dims()["#zen-tabbox-wrapper"][0]];
      toolbox.dispatchEvent(new window.MouseEvent("mouseleave", { clientX: 500, clientY: 300 }));
      await delay(140);
      report.leaveMotion = await sample();
      await delay(160);
      report.hover.push(dims()["#zen-tabbox-wrapper"][0]);
      check(report.hover[0] > report.hover[1], "reveal and hide by mouse");
    }
    Services.prefs.setStringPref("nyro.sidebar.behavior", "overlay");
    toolbox.setAttribute("zen-user-show","true");
    await delay(450);
    report.layout.overlay = dims();
    const floatBG = document.getElementById("zen-toolbar-background");
    report.overlayTheme = [themeLayers(window, background), themeLayers(window, floatBG)];
    check(JSON.stringify(report.overlayTheme[0]) === JSON.stringify(report.overlayTheme[1]) &&
      getComputedStyle(floatBG).display !== "none", "floating sidebar matches workspace paint");
    check(marker() === 0 && getComputedStyle(toolbox).transitionTimingFunction.includes("1.0153") &&
      parseFloat(getComputedStyle(toolbox).transitionDuration) === 0.4, "library spring on overlay");
    await capture(window, "overlay.png");
    Services.prefs.setBoolPref("nyro.appearance.glass", true);
    saveSpaceTheme({ win: window, space }, { ...original, textureType: "sand", texture: 0.6,
      gradientColors: [stop, { ...stop, c: [55, 81, 115], lightness: 34, isPrimary: false }] });
    await delay(500);
    report.overlayGlass = [themeLayers(window, background), themeLayers(window, floatBG)];
    check(report.overlayGlass[0][1] && report.overlayGlass[0][2].includes("sand-bg") &&
      JSON.stringify(report.overlayGlass[0]) === JSON.stringify(report.overlayGlass[1]) &&
      getComputedStyle(background, "::after").backgroundImage === getComputedStyle(floatBG, "::after").backgroundImage,
      "live gradient and texture on floating panel with glass");
    saveSpaceTheme({ win: window, space }, original);
    Services.prefs.setBoolPref("nyro.appearance.glass", false);
    toolbox.removeAttribute("zen-user-show");
    await delay(460);
    report.layout.overlayClosed = dims();
    checkEdge(false, report.layout.overlayClosed);
    await capture(window, "overlay-closed.png");
    const pageFrame = async (side, gap, fullscreen) => {
      const frame = gBrowser.selectedBrowser.closest(".browserSidebarContainer");
      const page = bounds(frame);
      const dot = document.querySelector(".titlebar-close");
      const dotLeft = bounds(dot)[0] + parseFloat(getComputedStyle(dot, "::before").left);
      const radius = getComputedStyle(frame).borderTopLeftRadius;
      const edges = [page[0], window.innerWidth - page[1]];
      const geometry = { side, gap, fullscreen, dotLeft, edges, radius, nav: bounds(document.getElementById("nav-bar")) };
      (report.frames ??= []).push(geometry);
      check(Math.abs(dotLeft - page[0] - 2) < 1, "dot inset on " + side + " gap " + gap);
      check(Math.abs(edges[side === "left" ? 1 : 0] - gap) < 1 &&
        edges[side === "left" ? 0 : 1] >= 12, "both page edges on " + side + " gap " + gap);
      return radius;
    };
    const checkF11 = async side => {
      Services.prefs.setIntPref("zen.theme.border-radius", 16);
      Services.prefs.setIntPref("zen.theme.content-element-separation", 6);
      await delay(350);
      const radius = await pageFrame(side, 6, false);
      window.fullScreen = true;
      await delay(450);
      FullScreen.showNavToolbox(false);
      await delay(300);
      check(parseFloat(radius) > 0 && await pageFrame(side, 6, true) === radius, "F11 radius " + side);
      await capture(window, "f11-" + side + ".png", new window.DOMRect(0,0,window.innerWidth,120));
      window.fullScreen = false;
      Services.prefs.clearUserPref("zen.theme.content-element-separation");
      Services.prefs.clearUserPref("zen.theme.border-radius");
      await delay(650);
    };
    await pageFrame("left", 8, false);
    await checkF11("left");

    Services.prefs.setBoolPref("zen.tabs.vertical.right-side", true);
    await delay(500);
    report.layout.overlayRightClosed = dims();
    checkEdge(true, report.layout.overlayRightClosed);
    await pageFrame("right", 8, false);
    await checkF11("right");
    toolbox.setAttribute("zen-user-show","true");
    const overlayFrames = [];
    const during = performance.now();
    do {
      await new Promise(resolve => window.requestAnimationFrame(resolve));
      overlayFrames.push(bounds(toolbox)[0]);
    } while (performance.now() - during < 430);
    report.layout.overlayRight = dims();
    check(new Set(overlayFrames).size > 2 && marker() === 0 &&
      report.layout.overlayRight["#zen-tabbox-wrapper"][3] === report.layout.overlayRightClosed["#zen-tabbox-wrapper"][3] &&
      report.layout.overlayRight["#nyro-space-switcher"][1] > window.innerWidth - 16, "floating on right");
    toolbox.removeAttribute("zen-user-show");
    Services.prefs.setBoolPref("zen.tabs.vertical.right-side", false);
    await delay(450);
    const {before} = report.layout;
    for (const [name, direction] of [["motion", 1], ["back", -1], ["hoverMotion", 1], ["leaveMotion", -1]]) {
      const frames = report[name];
      checkSlide(frames, direction, name);
      check(frames.every(f => f[2] === before["#urlbar"][0] &&
        f[3] === before[".titlebar-close"][0]), "top bar stationary during animation");
    }
    for (const sel of ["#urlbar",".titlebar-close","#PanelUI-menu-button","#nyro-bookmarks","#unified-extensions-button"]) {
      check(JSON.stringify(report.layout.open[sel]) === JSON.stringify(before[sel]), "fixed top bar " + sel);
    }
    report.traffic = document.getElementById("nyro-traffic")?.firstElementChild.value;
    Services.prefs.setBoolPref("nyro.toolbar.traffic", false);
    check(report.menuOpen === "open" && report.toolsState === "open", "menu and tools open");
    check(!report.menuVisible.some(id => /print|save-file|find-button|zoom|bookmarks-button|help|quit|unsynced|little-window/.test(id)), "removed menu entries");
    check(report.menuVisible.includes("appMenu-settings-button") && report.menuVisible.includes("appMenu-more-button2"), "settings and tools");
    const {first, multi, open: pushed, closed, overlay} = report.layout;
    for (const layout of [multi]) {
      check(layout[".titlebar-close"][0] < 60 && layout[".titlebar-close"][3] > 0, "window controls left");
      check(layout["#unified-extensions-button"][0] > window.innerWidth / 2 &&
        layout["#unified-extensions-button"][0] < layout["#nyro-bookmarks"][0] &&
        layout["#nyro-bookmarks"][0] < layout["#PanelUI-menu-button"][0], "toolbar order");
    }
    for (const layout of [multi]) {
      const actions = ["#unified-extensions-button", "#nyro-bookmarks", "#PanelUI-menu-button"];
      const center = sel => (layout[sel][0] + layout[sel][1]) / 2;
      const outer = [".titlebar-close", actions[2]];
      check(Math.abs(center(outer[0]) - 21) < 1 &&
        Math.abs(window.innerWidth - center(outer[1]) - 20) <= 1, "toolbar insets");
      check(actions.every((sel, i) => !i || center(sel) - center(actions[i-1]) === 30),
        "uniform toolbar action spacing");
    }
    const meter = document.getElementById("nyro-traffic");
    report.meterTitle = meter.getAttribute("tooltiptext");
    check(!report.traffic.includes("Mbit/s") && report.traffic.includes("↓") &&
      report.traffic.includes("↑") && report.meterTitle?.includes("Mbit/s") && meter.hidden, "compact traffic meter");
    check(multi["#unified-extensions-button"][0] - multi["#nyro-traffic"][1] <= 4, "meter spacing");
    const frame = "#zen-tabbox-wrapper";
    check(pushed[frame][0] >= pushed["#navigator-toolbox"][1] && pushed[frame][3] < closed[frame][3], "sidebar push and release");
    check(overlay[frame][3] === closed[frame][3], "sidebar overlay");
    check(JSON.stringify(multi[frame]) === JSON.stringify(pushed[frame]), "same as fixed sidebar");
    Services.prefs.setStringPref("nyro.sidebar.behavior", "fixed");
    Services.prefs.setBoolPref("zen.view.compact.hide-toolbar", true);
    await delay(320);
    check(gZenCompactModeManager.canHideToolbar && !gZenCompactModeManager.canHideSidebar &&
      dims()[frame][0] === multi[frame][0], "independent toolbar");
    Services.prefs.setBoolPref("zen.view.compact.hide-toolbar", false);
    Services.prefs.setBoolPref("zen.tabs.vertical.right-side", true);
    Services.prefs.setStringPref("nyro.sidebar.behavior", "push");
    await delay(480);
    const rightClosed = dims();
    checkEdge(true, rightClosed);
    await capture(window, "right-closed.png");
    toolbox.setAttribute("zen-user-show","true");
    report.rightOpen = await sample(true);
    checkSlide(report.rightOpen, -1, "right open");
    report.layout.right = dims();
    await capture(window, "right.png");
    check(report.layout.right[frame][3] < rightClosed[frame][3] &&
      report.layout.right["#urlbar"][0] === rightClosed["#urlbar"][0], "push on right");
    toolbox.removeAttribute("zen-user-show");
    report.rightBack = await sample(true);
    checkSlide(report.rightBack, 1, "right close");
    for (const frames of [report.back, report.leaveMotion, report.rightBack]) {
      check(new Set(frames.map(f => f[6])).size > 4 && frames.every(f => Math.abs(f[6] - f[7]) <= 1),
        "live viewport follows both edges throughout retraction");
    }
    toolbox.setAttribute("zen-user-show","true");
    await delay(80);
    toolbox.removeAttribute("zen-user-show");
    await delay(40);
    toolbox.setAttribute("zen-user-show","true");
    await delay(320);
    check(JSON.stringify(dims()[frame]) === JSON.stringify(report.layout.right[frame]), "reverse while closing");
    Services.prefs.setBoolPref("zen.view.sidebar-expanded", false);
    await delay(300);
    toolbox.setAttribute("zen-user-show","true");
    await delay(300);
    report.layout.icons = dims();
    toolbox.removeAttribute("zen-user-show");
    await delay(460);
    report.layout.iconsClosed = dims();
    check(report.layout.icons[frame][3] < report.layout.iconsClosed[frame][3], "icons push");
    Services.prefs.setBoolPref("zen.view.compact.animate-sidebar", false);
    await delay(200);
    check(getComputedStyle(toolbox).transitionDuration === "0s", "sidebar animations disabled");
    toolbox.setAttribute("zen-user-show", "true");
    await delay(50);
    check(!gBrowser.selectedBrowser.hasAttribute("nyro-viewport") &&
      gBrowser.selectedBrowser.clientWidth === gBrowser.selectedBrowser.parentElement.clientWidth,
      "disabled animation resizes without compensation");
    toolbox.removeAttribute("zen-user-show");
    await delay(50);
    Services.prefs.setBoolPref("zen.view.compact.animate-sidebar", true);
    await delay(100);
    check(parseFloat(getComputedStyle(toolbox).transitionDuration) > 0, "sidebar animations enabled");

    Services.prefs.setStringPref("nyro.sidebar.behavior", "fixed");
    Services.prefs.setBoolPref("zen.view.sidebar-expanded", true);
    Services.prefs.setBoolPref("zen.tabs.vertical.right-side", false);
    await delay(400);
    const switcher = document.getElementById("nyro-space-switcher");
    const popup = document.getElementById("nyro-spaces-popup");
    const firstId = gZenWorkspaces.activeWorkspace;
    Services.prefs.setStringPref("nyro.test.previousSpace", firstId);
    Services.prefs.setBoolPref("nyro.test.importRestart", true);
    const separator = gZenWorkspaces.pinnedTabsContainer.separatorElement;
    const line = separator.querySelector("toolbarseparator");
    const noDivider = () => !bounds(separator)[4] && !bounds(gZenWorkspaces.activeWorkspaceIndicator)[4];
    check(noDivider(), "no separator or empty gap without Essentials");
    const essential = gBrowser.addTrustedTab("about:robots", {skipAnimation: true});
    gBrowser.pinTab(essential);
    gZenPinnedTabManager.addToEssentials(essential);
    await delay(450);
    check(bounds(separator)[4] > 0, "first Essential reveals the separator");
    await capture(window, "separator.png", new window.DOMRect(0, 0, 218, 237));
    const narrow = bounds(line);
    const width = toolbox.style.width;
    toolbox.style.width = "285px";
    toolbox.style.setProperty("--zen-sidebar-width", "285px");
    await delay(320);
    const wide = bounds(line);
    report.separator = [narrow, wide];
    check(wide[3] > narrow[3] && Math.abs(wide[3] - bounds(toolbox)[3] + 16) <= 2 &&
      wide[4] === 1, "separator follows sidebar width");
    toolbox.style.width = width;
    toolbox.style.setProperty("--zen-sidebar-width", width);
    gZenPinnedTabManager.removeEssentials(essential);
    gBrowser.removeTab(essential, {animate: false});
    await delay(320);
    check(noDivider(), "last Essential removed without a gap");
    report.footer = [bounds(switcher), bounds(toolbox), marker()];
    check(bounds(switcher)[0] < 16 && marker() === 0 && !document.querySelector("#zen-library-button"), "spaces in former library corner");
    check(switcher.closest("#zen-sidebar-foot-buttons") && bounds(switcher)[3] > 0 &&
      bounds(switcher)[2] > window.innerHeight - 80 && bounds(gZenWorkspaces.activeWorkspaceIndicator)[4] === 0,
      "single space switcher in footer and one separator");
    await gZenWorkspaces.createAndSaveWorkspace("NYRO Test", undefined, true);
    await delay(400);
    switcher.open = true;
    await delay(320);
    const spaceItems = [...popup.querySelectorAll("[zen-workspace-id]")];
    report.spaces = [popup.state, spaceItems.map(el => [el.label, el.getAttribute("checked")])];
    check(popup.state === "open" && spaceItems.length === 2 &&
      spaceItems[0].getAttribute("checked") === "true", "open workspace picker");
    spaceItems[1].doCommand();
    popup.hidePopup();
    await delay(550);
    check(gZenWorkspaces.activeWorkspace === spaceItems[1].getAttribute("zen-workspace-id"), "switch via menu");
    document.getElementById("cmd_zenWorkspaceSwitch1").doCommand();
    await delay(550);
    check(gZenWorkspaces.activeWorkspace === firstId, "switch via existing keyboard command");
    const options = document.getElementById("zenWorkspaceMoreActions");
    for (const [direction, index] of [["down", 1], ["up", 0]]) {
      options.openPopup(switcher, "before_start");
      await until(() => options.state === "open");
      const action = options.querySelector('[data-l10n-id="nyro-space-' + direction + '"]');
      check(options.querySelector('[command="cmd_zenCloseUnpinnedTabs"]'), "clean-up in space menu without divider");
      check(action && !options.querySelector("#context_zenManageWorkspaces"), "space context menu");
      action?.doCommand();
      options.hidePopup();
      await delay(280);
      check(gZenWorkspaces.getWorkspaces()[index].uuid === firstId, "move space " + direction);
    }

  } catch (error) {
    report.failures.push(String(error) + " " + error.stack);
  } finally {
    report.errors = Services.console.getMessageArray().filter(e => /error|reject|preferences|blocked|undefined|null|exception/i.test(e.message)).slice(-18).map(e => e.message.slice(0,370));
    await IOUtils.writeJSON(path(restart ? "restart.json" : "report.json"), report);
    Services.startup.quit(Ci.nsIAppStartup.eForceQuit);
  }
});
