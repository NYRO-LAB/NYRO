// SPDX-License-Identifier: MPL-2.0
import { currentSpace, saveSpaceTheme, themeFrom } from "./NYROImport.mjs";

export const maxBackupBytes = 1024 * 1024;
const format = "nyro-settings";
const version = 1;
const bool = v => typeof v === "boolean";
const integer = (min, max) => v => Number.isInteger(v) && v >= min && v <= max;
const oneOf = (...values) => v => values.includes(v);
const plain = (s, max) => typeof s === "string" && s.length <= max &&
  !/[\u0000-\u001f\u007f-\u009f\u202a-\u202e\u2066-\u2069]/u.test(s);
const record = v => v !== null && typeof v === "object" && !Array.isArray(v);
function same(a, b) {
  if (a === b) return true;
  if (!a || !b || typeof a !== "object" || typeof b !== "object" ||
      Array.isArray(a) !== Array.isArray(b)) return false;
  const keys = Object.keys(a);
  return keys.length === Object.keys(b).length &&
    keys.every(k => Object.hasOwn(b, k) && same(a[k], b[k]));
}
const languages = s => plain(s, 1024) && (s === "" ||
  s.split(",").every(tag => /^[a-z]{1,8}(?:-[a-z0-9]{1,8})*$/i.test(tag.trim())));
const color = s => typeof s === "string" && /^#[\da-f]{6}$/i.test(s);
const modifiers = s => plain(s, 32) &&
  /^(?:none|(?:alt|ctrl|shift|meta|accel)(?:\+(?:alt|ctrl|shift|meta|accel))*)$/.test(s);

// Only explicitly listed settings are eligible in either direction.
export const preferences = new Map();
function group(pane, switches, options = {}) {
  for (const name of switches.trim().split(/\s+/).filter(Boolean)) {
    preferences.set(name, { pane, check: bool });
  }
  for (const [name, check] of Object.entries(options)) {
    preferences.set(name, { pane, check });
  }
}

group("general", `
  browser.warnOnQuitShortcut zen.workspaces.continue-where-left-off
  network.prefetch-next nyro.youtube.dislikes
`, {
  "browser.startup.page": oneOf(0, 1, 3),
});

group("appearance", `
  nyro.appearance.raised nyro.appearance.dots nyro.appearance.glass
  nyro.tabs.animateWave nyro.tabs.showMemory nyro.toolbar.extensionsMenuOnly nyro.toolbar.traffic
  zen.view.use-single-toolbar zen.view.sidebar-expanded zen.tabs.vertical.right-side
  zen.tabs.show-newtab-vertical zen.view.show-newtab-button-top
  zen.view.show-clear-tabs-button zen.view.show-scroll-to-selected-tab
  zen.theme.essentials-favicon-bg zen.theme.use-system-colors zen.theme.acrylic-sidebar
  zen.view.compact.hide-toolbar zen.view.compact.show-sidebar-and-toolbar-on-hover
  zen.view.compact.animate-sidebar zen.view.compact.toolbar-flash-popup
  zen.view.compact.show-background-tab-toast zen.urlbar.show-protections-icon
  zen.urlbar.show-domain-only-in-sidebar zen.browser-toolbar.enabled
  zen.browser-toolbar.full-url zen.browser-toolbar.tint-from-page
`, {
  "nyro.sidebar.behavior": oneOf("fixed", "push", "overlay"),
  "nyro.tabs.audioIndicator": oneOf("wave", "strong", "badge", "standard"),
  "zen.theme.border-radius": integer(-1, 40),
  "zen.theme.content-element-separation": integer(0, 16),
  "zen.theme.gradient-legacy-version": oneOf(0, 1),
  "zen.view.window.scheme": integer(0, 2),
  "widget.windows.mica.toplevel-backdrop": integer(0, 3),
  "layout.css.prefers-color-scheme.content-override": integer(0, 3),
  "browser.uidensity": integer(0, 2),
  "browser.toolbars.bookmarks.visibility": oneOf("always", "never", "newtab"),
});

group("tabs", `
  browser.tabs.loadInBackground browser.tabs.warnOnClose browser.tabs.warnOnOpen
  browser.ctrlTab.sortByRecentlyUsed browser.tabs.hoverPreview.enabled
  browser.tabs.hoverPreview.showThumbnails browser.tabs.dragDrop.createGroup.enabled
  browser.taskbar.previews.enable zen.tabs.select-recently-used-on-close
  zen.tabs.close-on-back-with-no-history zen.pinned-tab-manager.restore-pinned-tabs-to-pinned-url
  zen.workspaces.separate-essentials zen.window-sync.sync-only-pinned-tabs
  zen.tabs.ctrl-tab.ignore-pending-tabs zen.tabs.ctrl-tab.ignore-essential-tabs
`, {
  "browser.link.open_newwindow": oneOf(1, 2, 3),
  "browser.link.open_newwindow.override.external": oneOf(-1, 1, 2, 3, 7),
});

group("links", "zen.glance.open-essential-external-links", {
  "zen.glance.activation-modifiers": modifiers,
});
group("search", `
  zen.urlbar.site-search.space-key browser.search.suggest.enabled
  browser.search.suggest.enabled.private browser.urlbar.showSearchSuggestionsFirst
  browser.urlbar.showSearchTerms.enabled browser.urlbar.suggest.bookmark
  browser.urlbar.suggest.clipboard browser.urlbar.suggest.engines
  browser.urlbar.suggest.history browser.urlbar.suggest.openpage
  browser.urlbar.suggest.quickactions browser.urlbar.suggest.recentsearches
  browser.urlbar.suggest.searches browser.urlbar.suggest.topsites
  browser.urlbar.suggest.trending
`);
group("language", `
  browser.translations.enable browser.translations.automaticallyPopup
  intl.regional_prefs.use_os_locales
`, {
  "intl.accept_languages": languages,
  "intl.locale.requested": languages,
  "layout.spellcheckDefault": integer(0, 2),
});
group("shortcuts", "zen.keyboard.shortcuts.override-page-shortcuts", {
  "permissions.default.shortcuts": oneOf(0, 2),
});
group("advanced", `
  general.smoothScroll general.autoScroll zen.view.drag-window-from-content
  zen.haptic-feedback.enabled media.eme.enabled
  media.videocontrols.picture-in-picture.enabled
  media.videocontrols.picture-in-picture.video-toggle.enabled
  media.videocontrols.picture-in-picture.enable-when-switching-tabs.enabled
  browser.preferences.defaultPerformanceSettings.enabled layers.acceleration.disabled
  browser.tabs.unloadOnLowMemory nyro.memory.backgroundGC nyro.media.trimPlayedVideo
`);
group("paneHome", `
  browser.newtabpage.enabled browser.sessionstore.newTabOnRestore
  browser.newtabpage.activity-stream.showSearch browser.newtabpage.activity-stream.showWeather
  browser.newtabpage.activity-stream.feeds.topsites
  browser.newtabpage.activity-stream.feeds.section.highlights
  browser.newtabpage.activity-stream.section.highlights.includeVisited
  browser.newtabpage.activity-stream.section.highlights.includeBookmarks
  browser.newtabpage.activity-stream.section.highlights.includeDownloads
`, {
  "browser.newtabpage.activity-stream.topSitesRows": integer(1, 4),
  "browser.newtabpage.activity-stream.section.highlights.rows": integer(1, 4),
  "browser.newtabpage.activity-stream.newtabWallpapers.wallpaper": s =>
    typeof s === "string" && /^(?!firefox|custom|upload)[a-z0-9_-]{0,80}$/i.test(s),
});
group("paneDownloads", `
  browser.download.useDownloadDir browser.download.always_ask_before_handling_new_types
  browser.download.alwaysOpenPanel browser.download.deletePrivate pdfjs.disabled
`);
group("paneAccessibility", `
  accessibility.browsewithcaret accessibility.typeaheadfind accessibility.blockautorefresh
  browser.zoom.full browser.display.use_system_colors layout.css.always_underline_links
  media.hardwaremediakeys.enabled ui.osk.enabled
`, {
  "browser.display.document_color_use": integer(0, 2),
  "browser.display.use_document_fonts": oneOf(0, 1),
  "browser.display.foreground_color": color,
  "browser.display.background_color": color,
  "browser.anchor_color": color,
  "browser.visited_color": color,
  "accessibility.tabfocus": integer(0, 7),
});
group("panePrivacy", `
  browser.privatebrowsing.autostart places.history.enabled browser.formfill.enable
  dom.security.https_first dom.security.https_first_pbm
  dom.security.https_only_mode dom.security.https_only_mode_pbm
  privacy.globalprivacycontrol.enabled privacy.donottrackheader.enabled
  privacy.fingerprintingProtection privacy.fingerprintingProtection.pbmode
  privacy.trackingprotection.enabled privacy.trackingprotection.pbmode.enabled
  privacy.trackingprotection.fingerprinting.enabled privacy.trackingprotection.cryptomining.enabled
  privacy.trackingprotection.emailtracking.enabled privacy.trackingprotection.emailtracking.pbmode.enabled
  privacy.trackingprotection.allow_list.baseline.enabled
  privacy.trackingprotection.allow_list.convenience.enabled
  privacy.trackingprotection.socialtracking.enabled
  privacy.clearOnShutdown_v2.browsingHistoryAndDownloads privacy.clearOnShutdown_v2.cache
  privacy.clearOnShutdown_v2.cookiesAndStorage privacy.clearOnShutdown_v2.siteSettings
  privacy.clearOnShutdown_v2.formdata privacy.sanitize.sanitizeOnShutdown
`, {
  "network.cookie.cookieBehavior": integer(0, 5),
  "network.cookie.cookieBehavior.pbmode": integer(0, 5),
  "browser.contentblocking.category": oneOf("standard", "strict", "custom"),
});
group("panePasswordsAutofill", `
  signon.rememberSignons signon.autofillForms signon.generation.enabled
  signon.management.page.breach-alerts.enabled extensions.formautofill.addresses.enabled
  extensions.formautofill.creditCards.enabled
`);
group("panePermissionsData", "dom.disable_open_during_load", {
  "permissions.default.camera": oneOf(0, 2),
  "permissions.default.microphone": oneOf(0, 2),
  "permissions.default.geo": oneOf(0, 2),
  "permissions.default.desktop-notification": oneOf(0, 2),
  "permissions.default.xr": oneOf(0, 2),
  "media.autoplay.default": oneOf(0, 1, 5),
});

export function validHome(value) {
  return plain(value, 4096) && value.split("|").length <= 12 && value.split("|").every(page => {
    if (["about:home", "about:blank", "about:newtab"].includes(page)) return true;
    if (!/^https?:\/\/[^/\\]/i.test(page) || !URL.canParse(page)) return false;
    const url = new URL(page);
    return !url.username && !url.password && !!url.hostname;
  });
}

export function localPath(path) {
  return plain(path, 1024) && /^[a-z]:\\/i.test(path) && !/[:*?"<>|/]/.test(path.slice(2)) &&
    path.slice(3).split("\\").every(part => part && !/[. ]$/.test(part) &&
      !/^(?:con|nul|prn|aux|com\d|lpt\d)(?:\.|$)/i.test(part));
}

function validFolder(value) {
  return value === "desktop" || value === "downloads" || localPath(value);
}

function validShortcut(value) {
  if (value === null) return true;
  if (!record(value) || Object.keys(value).some(k =>
    !["key", "keycode", "modifiers", "zen-website-conflict"].includes(k))) return false;
  const { key, keycode, modifiers, "zen-website-conflict": conflict } = value;
  if (key === undefined && keycode === undefined) return !Object.keys(value).length;
  if (key !== undefined && keycode !== undefined) return false;
  if (key !== undefined && (!plain(key, 2) || [...key].length !== 1)) return false;
  if (keycode !== undefined && (!plain(keycode, 32) || !/^VK_[A-Z0-9_]+$/.test(keycode))) return false;
  if (modifiers !== undefined && (!plain(modifiers, 48) ||
      !modifiers.split(/[,\s]+/).every(m => /^(?:accel|control|alt|shift|meta|altgr|os)$/.test(m)))) return false;
  return conflict === undefined || ["zen", "website", "ask"].includes(conflict);
}

function validTheme(value) {
  const clean = themeFrom(value);
  return !!clean && same(clean, value);
}

function validAlias(value) {
  return record(value) && Object.keys(value).length === 2 &&
    bool(value.hidden) && plain(value.alias, 64) && !/\s/.test(value.alias);
}

function validate(entry, value) {
  if (value === undefined || !entry.check(value)) throw new Error("Invalid setting");
}

export function encodeSettings(entries) {
  const settings = Object.create(null);
  for (const entry of entries) {
    validate(entry, entry.value);
    settings[entry.id] = entry.value;
  }
  if (!Object.keys(settings).length) throw new Error("Empty selection");
  const data = JSON.stringify({ format, version, settings }, null, 2) + "\n";
  if (new TextEncoder().encode(data).length > maxBackupBytes) throw new Error("Backup too large");
  return data;
}

export function decodeSettings(source) {
  if (typeof source !== "string" || source.length > maxBackupBytes ||
      new TextEncoder().encode(source).length > maxBackupBytes) throw new Error("Backup too large");
  const data = JSON.parse(source.replace(/^\uFEFF/, ""));
  if (!record(data) || data.format !== format || data.version !== version || !record(data.settings)) {
    throw new Error("Unsupported backup");
  }
  const input = new Map(Object.entries(data.settings));
  if (!input.size || input.size > 4096) throw new Error("Invalid settings count");
  return input;
}

export function planSettings(catalog, input = null) {
  const entries = [];
  let skipped = 0;
  if (input) for (const id of input.keys()) if (!catalog.has(id)) skipped++;
  for (const entry of catalog.values()) {
    if (input && !input.has(entry.id)) continue;
    const value = input ? input.get(entry.id) : entry.value;
    validate(entry, value);
    if (input && entry.available && !entry.available(value)) {
      skipped++;
      continue;
    }
    if (input && same(value, entry.value)) continue;
    if (!input && entry.hideDefault && value === null) continue;
    entries.push({ ...entry, value, before: entry.value });
  }
  return { entries, skipped };
}

// Prepare the full selection before mutating prefs. Restore user/default state on failure.
export async function applySettings(entries, undo = false) {
  if (!entries.length) throw new Error("Empty selection");
  for (const entry of entries) {
    validate(entry, entry.value);
    await entry.prepare?.(entry.value, entries, undo);
    if (!same(await entry.read(), undo ? entry.value : entry.before)) {
      throw new Error("Settings changed");
    }
  }
  const written = [];
  try {
    for (const entry of entries) {
      written.push(entry);
      if (undo) await entry.restore();
      else await entry.write(entry.value);
    }
  } catch (error) {
    const failures = [error];
    for (const entry of written.reverse()) {
      try {
        if (undo) await entry.write(entry.value);
        else await entry.restore();
      } catch (failure) {
        failures.push(failure);
      }
    }
    if (failures.length > 1) throw new AggregateError(failures, "Incomplete rollback");
    throw error;
  }
}

const special = new Map([
  ["nyro.sidebar.behavior", "nyro-sidebar"],
  ["zen.view.sidebar-expanded", "nyro-layout-type"],
  ["zen.view.use-single-toolbar", "nyro-layout-type-single"],
  ["widget.windows.mica.toplevel-backdrop", "zen-settings-window-backdrop"],
  ["zen.glance.activation-modifiers", "zen-settings-window-glance-header"],
  ["layout.css.prefers-color-scheme.content-override", "nyro-web-style"],
  ["browser.download.useDownloadDir", "zen-settings-window-download-location"],
  ["browser.startup.homepage", "nyro-backup-home"],
  ["intl.locale.requested", "zen-settings-window-pane-language"],
  ["intl.accept_languages", "zen-settings-window-website-languages"],
]);

function snapshot(prefs, id) {
  const has = prefs.prefHasUserValue(id);
  const type = prefs.getPrefType(id);
  const reader = type === prefs.PREF_BOOL ? "getBoolPref" :
    type === prefs.PREF_INT ? "getIntPref" : "getStringPref";
  const writer = reader.replace("get", "set");
  const original = has ? prefs[reader](id) : undefined;
  function unlocked() {
    if (prefs.prefIsLocked(id)) throw new Error("Locked preference");
  }
  return {
    read() {
      unlocked();
      const value = prefs[reader](id);
      if ((id === "browser.startup.homepage" || id === "intl.accept_languages") &&
          !prefs.prefHasUserValue(id) && String(value).startsWith("chrome:")) {
        return prefs.getComplexValue(id, Ci.nsIPrefLocalizedString).data;
      }
      return value;
    },
    write(value) {
      unlocked();
      prefs[writer](id, value);
    },
    restore() {
      unlocked();
      if (has) prefs[writer](id, original);
      else prefs.clearUserPref(id);
    },
  };
}

function add(catalog, option) {
  const value = option.read();
  if (!option.check(value)) return;
  catalog.set(option.id, {
    restore: () => option.write(value), ...option, value,
  });
}

function fontSettings(prefs) {
  const result = new Map();
  for (const id of prefs.getDefaultBranch("").getChildList("font.")) {
    const match = /^font\.(default|name\.(?:serif|sans-serif|monospace)|size\.(?:variable|fixed)|minimum-size)\.[a-z0-9-]+$/i.exec(id);
    if (!match) continue;
    const check = match[1] === "default" ? oneOf("serif", "sans-serif") :
      match[1].startsWith("name.") ? s => plain(s, 128) && !/[\\/:"<>]/.test(s) :
      integer(0, 96);
    result.set(id, { pane: "paneAccessibility", check });
  }
  return result;
}

export function preferenceCatalog(prefs, rules = preferences) {
  const catalog = new Map();
  for (const [id, { pane, check }] of rules) {
    if (prefs.prefIsLocked(id) || prefs.getPrefType(id) === prefs.PREF_INVALID) continue;
    const item = snapshot(prefs, id);
    add(catalog, { id, pane, check, ...item, title: special.get(id) });
  }
  return catalog;
}

function downloadDirectory(catalog) {
  const prefs = Services.prefs;
  const dir = "browser.download.dir";
  const mode = "browser.download.folderList";
  if (prefs.prefIsLocked(dir) || prefs.prefIsLocked(mode)) return;
  const folder = snapshot(prefs, dir);
  const list = snapshot(prefs, mode);
  const file = path => {
    const result = Cc["@mozilla.org/file/local;1"].createInstance(Ci.nsIFile);
    result.initWithPath(path);
    return result;
  };
  add(catalog, {
    id: "download.directory", pane: "paneDownloads", personal: true,
    title: "zen-settings-window-download-location", check: validFolder,
    read() {
      switch (list.read()) {
        case 0: return "desktop";
        case 1: return "downloads";
        case 2:
          try { return prefs.getComplexValue(dir, Ci.nsIFile).path; }
          catch { return "downloads"; }
        default: return null;
      }
    },
    prepare(path, entries, undo) {
      if (prefs.prefIsLocked(dir) || prefs.prefIsLocked(mode)) throw new Error("Locked directory");
      if (!undo && localPath(path) && !file(path).isDirectory()) throw new Error("Missing directory");
    },
    write(value) {
      if (localPath(value)) prefs.setComplexValue(dir, Ci.nsIFile, file(value));
      list.write(value === "downloads" ? 1 : value === "desktop" ? 0 : 2);
    },
    restore() { folder.restore(); list.restore(); },
  });
}

function appearance(catalog, win) {
  if (!win) return;
  const uri = "chrome://browser/content/browser.xhtml";
  const id = "navigator-toolbox";
  const store = Services.xulStore;
  const width = store.getValue(uri, id, "width");
  const setWidth = value => {
    const px = value + "px";
    for (const browser of Services.wm.getEnumerator("navigator:browser")) {
      const toolbox = browser.gNavToolbox;
      if (!toolbox) continue;
      toolbox.setAttribute("width", px);
      toolbox.style.width = px;
      toolbox.style.setProperty("--zen-sidebar-width", px);
    }
    store.setValue(uri, id, "width", px);
  };
  add(catalog, {
    id: "sidebar.width", pane: "appearance", title: "nyro-backup-width",
    check: integer(60, 500),
    read: () => Math.round(parseFloat(win.gNavToolbox?.getAttribute("width") ||
      store.getValue(uri, id, "width") || win.gNavToolbox?.style.width)),
    write: setWidth,
    restore() {
      setWidth(this.before);
      if (!width) store.removeValue(uri, id, "width");
    },
  });
  const active = currentSpace(win);
  if (!active) return;
  add(catalog, {
    id: "workspace.theme", pane: "appearance", title: "nyro-space-background",
    check: validTheme,
    read: () => themeFrom(currentSpace(win)?.space.theme),
    prepare() {
      if (active.space.uuid !== currentSpace(win)?.space.uuid) throw new Error("Workspace changed");
    },
    write: value => saveSpaceTheme(active, value),
  });
}

async function zoom(catalog, win) {
  if (!win?.ZoomUI || !win.FullZoom) return;
  const value = await win.ZoomUI.getGlobalValue();
  const check = v => typeof v === "number" && v >= 0.3 && v <= 5 && Number.isFinite(v);
  if (!check(value)) return;
  const write = next => new Promise((resolve, reject) => {
    const service = Cc["@mozilla.org/content-pref/service;1"].getService(Ci.nsIContentPrefService2);
    service.setGlobal(win.FullZoom.name, next, Cu.createLoadContext(),
      { handleCompletion: resolve, handleError: reject });
  });
  catalog.set("zoom.default", {
    id: "zoom.default", pane: "paneAccessibility", title: "preferences-default-zoom-label", value, check,
    read: () => win.ZoomUI.getGlobalValue(), write, restore: () => write(value),
  });
}

async function shortcuts(catalog, win) {
  if (!win) return;
  const { CustomKeys } = ChromeUtils.importESModule("moz-src:///browser/components/customkeys/CustomKeys.sys.mjs");
  const { ZenKeyboardShortcuts } = ChromeUtils.importESModule(
    "resource:///modules/zen/kbs/ZenKeyboardShortcuts.sys.mjs"
  );
  for (const { keys } of await ZenKeyboardShortcuts.getShortcuts(win)) {
    for (const { id, title, internal, systemAssigned } of keys) {
      const element = win.document.getElementById(id);
      if (internal || systemAssigned || element?.localName !== "key" ||
          CustomKeys.isSystemAssigned(element) || !/^[\w.-]+$/.test(id)) continue;
      add(catalog, {
        id: "shortcut." + id, pane: "shortcuts", label: title, check: validShortcut, hideDefault: true,
        read() {
          if (!CustomKeys.getDefaultKey(id)) return null;
          const binding = {};
          for (const key of ["key", "keycode", "modifiers"]) {
            if (element.getAttribute(key)) binding[key] = element.getAttribute(key);
          }
          const conflict = CustomKeys.getZenConflict(id);
          if (conflict) binding["zen-website-conflict"] = conflict;
          return binding;
        },
        write(value) {
          if (value === null) CustomKeys.resetKey(id);
          else CustomKeys.changeKey(id, { "zen-website-conflict": null, ...value });
        },
      });
    }
  }
}

async function search(catalog) {
  const { SearchService } = ChromeUtils.importESModule(
    "moz-src:///toolkit/components/search/SearchService.sys.mjs"
  );
  const engines = await SearchService.getEngines();
  const installed = new Map(engines.map(engine => [engine.id, engine]));
  const current = await SearchService.getDefault();
  if (!current) return;
  add(catalog, {
    id: "search.default", pane: "search", title: "zen-settings-window-search-engine",
    check: value => plain(value, 256) && !!value,
    available: value => installed.has(value),
    display: value => installed.get(value)?.name,
    read: () => SearchService.defaultEngine.id,
    write: value => SearchService.setDefault(installed.get(value), SearchService.CHANGE_REASON.USER),
  });
  for (const engine of engines) {
    add(catalog, {
      id: "search.engine." + engine.id, pane: "search", label: engine.name,
      check: validAlias,
      read: () => ({ hidden: engine.hidden, alias: engine.alias ?? "" }),
      prepare(value, entries, undo) {
        if (undo) return;
        const selected = entries.find(e => e.id === "search.default")?.value ?? current.id;
        if (value.hidden && engine.id === selected) throw new Error("Selected engine is hidden");
        if (!value.alias) return;
        for (const other of engines) {
          if (other.id === engine.id) continue;
          const changed = entries.find(e => e.id === "search.engine." + other.id);
          const aliases = other.aliases.filter(alias => alias !== other.alias);
          if ([changed?.value.alias ?? other.alias, ...aliases].includes(value.alias)) {
            throw new Error("Duplicate keyword");
          }
        }
      },
      write(value) {
        if (value.hidden && engine.id === SearchService.defaultEngine.id) {
          throw new Error("Cannot hide the selected search engine");
        }
        engine.alias = value.alias;
        engine.hidden = value.hidden;
      },
    });
  }
}

export async function collectSettings(win, input = null) {
  const prefs = Services.prefs;
  const catalog = preferenceCatalog(prefs, new Map([...preferences, ...fontSettings(prefs)]));
  const home = "browser.startup.homepage";
  if (!prefs.prefIsLocked(home) && prefs.getPrefType(home) === prefs.PREF_STRING) {
    add(catalog, {
      id: home, pane: "paneHome", title: special.get(home), personal: true,
      check: validHome, ...snapshot(prefs, home),
    });
  }
  downloadDirectory(catalog);
  appearance(catalog, win);
  const wants = prefix => !input || [...input.keys()].some(id => id.startsWith(prefix));
  if (wants("zoom.")) await zoom(catalog, win);
  if (wants("search.")) await search(catalog);
  if (wants("shortcut.")) await shortcuts(catalog, win);
  return planSettings(catalog, input);
}

export async function readBackup(file) {
  if (!file || !localPath(file.path) || !/\.json$/i.test(file.leafName) ||
      file.isSymlink() || !file.isFile()) throw new Error("Invalid file");
  const bytes = await IOUtils.read(file.path, { maxBytes: maxBackupBytes + 1 });
  if (bytes.length > maxBackupBytes) throw new Error("Backup too large");
  return decodeSettings(new TextDecoder("utf-8", { fatal: true }).decode(bytes));
}

export async function writeBackup(file, entries, replace) {
  if (!file || !localPath(file.path) || !/\.json$/i.test(file.leafName) ||
      (file.exists() && (file.isSymlink() || !file.isFile()))) throw new Error("Invalid file");
  for (const folder of ["ProfD", "ProfLD"]) {
    if (Services.dirsvc.get(folder, Ci.nsIFile).contains(file)) throw new Error("Profile destination");
  }
  const data = encodeSettings(entries);
  await IOUtils.writeUTF8(file.path, data, {
    mode: replace ? "overwrite" : "create",
    tmpPath: file.path + "." + crypto.randomUUID() + ".tmp",
  });
}
