// SPDX-License-Identifier: MPL-2.0
// Wait for session restore before reclaiming memory in an empty window.
export function releaseEmptyStartup(win) {
  const started = Services.startup.getStartupInfo().process;
  if (!started || Date.now() - started.getTime() > 10000) return;
  win.gBrowserInit.idleTasksFinished.promise.then(() => {
    if (win.closed) return;
    win.setTimeout(() => win.requestIdleCallback(() => {
      const browser = win.gBrowser;
      if (win.closed || !browser || browser.tabs.length !== 1 ||
          browser.selectedTab.hasAttribute("busy") || browser.selectedTab.hasAttribute("pending") ||
          browser.selectedBrowser.currentURI?.spec !== "about:blank" ||
          browser.selectedBrowser.canGoBack || browser.selectedBrowser.canGoForward ||
          Services.wm.getMostRecentWindow("Zen:Settings") ||
          Array.from(Services.wm.getEnumerator("navigator:browser")).length !== 1) return;
      const manager = Cc["@mozilla.org/memory-reporter-manager;1"].getService(Ci.nsIMemoryReporterManager);
      manager.minimizeMemoryUsage(() => {});
    }), 15000);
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
  const id = win.docShell.usePrivateBrowsing ? "NYRO.Browser.Private" : "NYRO.Browser";
  taskbar.setGroupIdForWindow(win, id);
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
