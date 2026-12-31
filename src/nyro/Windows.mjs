// SPDX-License-Identifier: MPL-2.0
const quietPeriod = 20_000;
const cooldown = 120_000;
let lastCleanup = -Infinity;

export function watchNewTabPreload(win, loader) {
  const browser = win.gBrowser;
  const tabs = browser.tabContainer;
  let timer, idle, intent;
  const enabled = () => !win.closed && win.BROWSER_NEW_TAB_URL === "about:newtab" && loader.enabled;

  function cancel() {
    win.clearTimeout(timer);
    if (idle !== undefined) win.cancelIdleCallback(idle);
    idle = undefined;
    intent?.abort();
    intent = null;
  }
  function schedule(event, delay = 30_000) {
    if (event && !event.target.linkedPanel) return;
    cancel();
    if (!enabled()) return;
    timer = win.setTimeout(() => {
      idle = win.requestIdleCallback(release);
    }, delay);
    return true;
  }
  function release() {
    cancel();
    const spare = browser.preloadedBrowser;
    if (!enabled() || !spare?.isConnected || spare === browser.selectedBrowser ||
        spare.getAttribute("preloadedState") !== "preloaded" ||
        spare.currentURI?.spec !== "about:newtab" || browser.getTabForBrowser(spare)) return;
    loader.removePreloadedBrowser(win);
    watchIntent();
  }
  function watchIntent() {
    intent = new win.AbortController();
    const options = { capture: true, passive: true, signal: intent.signal };
    win.addEventListener("pointerover", event => {
      if (event.target.closest?.('[command="cmd_newNavigatorTab"], #new-tab-button')) prepare();
    }, options);
    win.addEventListener("keydown", event => {
      if (event.key === "Control" && !event.repeat && !event.altKey && !event.shiftKey) prepare(true);
    }, options);
  }
  function prepare(keyboard = false) {
    if (!enabled() || win.document.hidden) return;
    if (!browser.preloadedBrowser) loader.maybeCreatePreloadedBrowser(win);
    const spare = browser.preloadedBrowser;
    if (!spare || !schedule()) return;
    if (keyboard) {
      // TabOpen cancels this listener when the shortcut actually opens a tab.
      intent = new win.AbortController();
      win.addEventListener("keyup", event => {
        if (event.key !== "Control" || event.ctrlKey || browser.preloadedBrowser !== spare) return;
        if (schedule(undefined, 3_000)) watchIntent();
      }, { capture: true, passive: true, signal: intent.signal });
    }
  }

  // Session restore can skip the tab-open event.
  if (enabled()) loader.maybeCreatePreloadedBrowser(win);
  schedule();
  tabs.addEventListener("TabOpen", schedule);
  win.addEventListener("unload", () => {
    tabs.removeEventListener("TabOpen", schedule);
    cancel();
  }, { once: true });
}

function releaseIfEmpty(win, startup) {
  if (win.closed || Date.now() - lastCleanup < cooldown) return;
  const browser = win.gBrowser;
  const tab = browser?.selectedTab;
  const page = browser?.selectedBrowser;
  const url = page?.currentURI?.spec;
  if (!["about:blank", "about:newtab", "about:home"].includes(url)) return;
  if (startup && (browser.tabs.length !== 1 || url !== "about:blank")) return;
  // Memory pressure also evicts the back/forward cache.
  if (page.canGoBack || page.canGoForward) return;
  if (!tab || tab.closing || tab.hasAttribute("busy") || tab.hasAttribute("pending") ||
      tab.hasAttribute("soundplaying") || tab.hasAttribute("sharing") || page.userTypedValue ||
      win.gURLBar?.view?.isOpen || win.document.fullscreenElement ||
      win.document.getElementById("downloads-button")?.hasAttribute("progress") ||
      Services.wm.getMostRecentWindow("Zen:Settings") ||
      Array.from(Services.wm.getEnumerator("navigator:browser")).length !== 1) return;
  // gBrowser.tabs covers only the selected workspace.
  for (const other of win.gZenWorkspaces?.allStoredTabs ?? browser.tabs) {
    if (other !== tab && !other.hasAttribute("zen-empty-tab")) return;
  }
  lastCleanup = Date.now();
  const manager = Cc["@mozilla.org/memory-reporter-manager;1"].getService(Ci.nsIMemoryReporterManager);
  manager.minimizeMemoryUsage(() => {});
}

export function watchIdleMemory(win) {
  let pending, timer, idle;
  let closedTab = false;
  function clearSchedule() {
    win.clearTimeout(timer);
    if (idle !== undefined) win.cancelIdleCallback(idle);
    idle = undefined;
  }
  function cancel() {
    pending?.abort();
    pending = null;
    clearSchedule();
  }
  function schedule(startup) {
    if (Date.now() - lastCleanup < cooldown) return;
    if (!pending) {
      pending = new win.AbortController();
      const options = { capture: true, passive: true, signal: pending.signal };
      for (const type of ["TabOpen", "keydown", "pointerdown", "wheel", "input", "unload"]) {
        win.addEventListener(type, cancel, options);
      }
    } else {
      clearSchedule();
    }
    timer = win.setTimeout(() => {
      idle = win.requestIdleCallback(() => {
        cancel();
        releaseIfEmpty(win, startup);
      });
    }, startup ? 15000 : quietPeriod);
  }
  win.gBrowser.tabContainer.addEventListener("TabClose", event => {
    if (event.detail?.adoptedBy || event.target.hasAttribute("zen-empty-tab")) return;
    closedTab = true;
    schedule(false);
  });
  const started = Services.startup.getStartupInfo().process;
  if (!started || Date.now() - started.getTime() > 10000) return;
  win.gBrowserInit.idleTasksFinished.promise.then(() => {
    if (!win.closed && !closedTab) schedule(true);
  });
}

// Occluded windows can defer -moz-pref updates.
export function watchWindowGlass(win) {
  const pref = "nyro.appearance.glass";
  const update = () => win.document.documentElement.toggleAttribute(
    "nyro-opaque", !Services.prefs.getBoolPref(pref, true)
  );
  update();
  Services.prefs.addObserver(pref, update);
  win.addEventListener("unload", () => Services.prefs.removeObserver(pref, update), { once: true });
}

export async function applyWindowBrand(win) {
  if (Services.appinfo.OS !== "WINNT" || Services.env.get("MOZ_HEADLESS") ||
      !Services.prefs.getBoolPref("nyro.windowsEngine", false) ||
      win.document.documentElement.hasAttribute("taskbartab")) {
    return;
  }
  const taskbar = Cc["@mozilla.org/windows-taskbar;1"].getService(Ci.nsIWinTaskbar);
  const id = win.docShell.usePrivateBrowsing ? "NYRO.Browser.Private" : "NYRO.Browser";
  taskbar.setGroupIdForWindow(win, id);
  const utils = Cc["@mozilla.org/windows-ui-utils;1"].getService(Ci.nsIWindowsUIUtils);
  const decoder = Cc["@mozilla.org/image/tools;1"].getService(Ci.imgITools);
  async function loadIcon(size) {
    const response = await win.fetch("chrome://branding/content/icon" + size + ".png");
    return decoder.decodeImageFromArrayBuffer(await response.arrayBuffer(), "image/png");
  }
  const [small, large] = await Promise.all([loadIcon(32), loadIcon(128)]);
  if (win.closed) {
    return;
  }
  utils.setWindowIcon(win, small, large);
  return taskbar.getGroupIdForWindow(win);
}

export function setupAuxiliaryWindow(win) {
  watchWindowGlass(win);
  applyWindowBrand(win).catch(console.error);
  for (const action of ["minimize", "maximize", "restore", "close"]) {
    const command = win.document.getElementById("cmd_" + action + "Window");
    if (command && !command.hasAttribute("disabled")) {
      command.addEventListener("command", () => win[action]());
    }
  }
}

function syncWindowTheme(target, source) {
  const win = source?.ownerDocument.defaultView;
  if (!win || win.closed || target.closed) return false;
  const root = target.document.documentElement;
  const backdrop = target.document.getElementById("nyro-settings-background");
  const browser = win.document;
  const scheme = win.getComputedStyle(source).colorScheme;
  const style = win.getComputedStyle(browser.documentElement);
  root.style.colorScheme = scheme;
  root.setAttribute("zen-default-theme", browser.documentElement.getAttribute("zen-default-theme") ?? "false");
  root.style.setProperty("--nyro-text", win.getComputedStyle(browser.getElementById("navigator-toolbox")).color);
  for (const prop of ["--zen-primary-color", "--zen-border-radius", "--zen-themed-toolbar-bg-transparent"]) {
    root.style.setProperty(prop, style.getPropertyValue(prop));
  }
  for (const prop of ["--zen-main-browser-background", "--zen-grainy-background-opacity"]) {
    backdrop.style.setProperty(prop, source.style.getPropertyValue(prop));
  }
  for (const attr of ["zen-grain-texture", "zen-show-grainy-background"]) {
    backdrop.setAttribute(attr, source.getAttribute(attr) ?? "");
  }
  root.setAttribute("nyro-themed", "true");
  return true;
}

export function watchWindowTheme(target, { preview = false, onChange } = {}) {
  let source;
  const sync = () => {
    if (syncWindowTheme(target, source)) onChange?.();
  };
  const observer = new target.MutationObserver(sync);
  const detach = () => {
    observer.disconnect();
    if (preview) source?.removeAttribute("nyro-settings-preview");
    source = null;
  };
  const attach = () => {
    const win = Services.wm.getMostRecentWindow("navigator:browser");
    const next = win?.document.getElementById("zen-browser-background");
    if (next !== source) {
      detach();
      source = next;
      if (source) {
        if (preview) source.setAttribute("nyro-settings-preview", "true");
        observer.observe(source, {
          attributeFilter: ["style", "zen-grain-texture", "zen-show-grainy-background"],
        });
      }
    }
    sync();
  };
  target.addEventListener("focus", attach);
  target.addEventListener("unload", detach, { once: true });
  target.matchMedia("(prefers-color-scheme: dark)").addEventListener("change", sync);
  attach();
  return sync;
}
