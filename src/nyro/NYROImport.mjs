// SPDX-License-Identifier: MPL-2.0

const layoutPrefs = new Set([
  "zen.view.use-single-toolbar",
  "zen.view.sidebar-expanded",
  "zen.view.show-newtab-button-top",
  "zen.tabs.vertical.right-side",
  "zen.view.compact.enable-at-startup",
  "zen.view.compact.hide-toolbar",
  "zen.view.compact.hide-tabbar",
  "zen.theme.acrylic-sidebar",
  "zen.theme.essentials-favicon-bg",
  "zen.theme.use-system-colors",
  "zen.urlbar.show-protections-icon",
  "zen.urlbar.show-domain-only-in-sidebar",
  "zen.view.compact.animate-sidebar",
  "zen.view.compact.toolbar-flash-popup",
  "zen.view.compact.show-sidebar-and-toolbar-on-hover",
  "zen.view.hide-window-controls",
  "zen.view.draggable-sidebar",
  "zen.view.show-clear-tabs-button",
  "zen.tabs.show-newtab-vertical",
  "zen.tabs.select-recently-used-on-close",
  "zen.tabs.close-on-back-with-no-history",
  "zen.tabs.ctrl-tab.ignore-pending-tabs",
  "zen.tabs.ctrl-tab.ignore-essential-tabs",
  "zen.workspaces.separate-essentials",
  "zen.browser-toolbar.tint-from-page",
  "zen.browser-toolbar.full-url",
  "zen.pinned-tab-manager.restore-pinned-tabs-to-pinned-url",
  "browser.tabs.loadInBackground",
  "browser.tabs.warnOnClose",
  "browser.ctrlTab.sortByRecentlyUsed",
  "general.smoothScroll",
]);

// Keep in sync with zenThemeModifier.
export const pageGap = value => Math.min(16, Math.max(0, value));

const limits = new Map([
  ["layout.css.prefers-color-scheme.content-override", [0, 3]],
  ["zen.theme.gradient-legacy-version", [0, 1]],
  ["zen.view.window.scheme", [0, 2]],
  ["widget.windows.mica.toplevel-backdrop", [0, 3]],
  ["zen.theme.border-radius", [-1, 40]],
  ["zen.theme.content-element-separation", [0, 32]],
  ["browser.uidensity", [0, 2]],
]);

// Never evaluate prefs.js or import extension, proxy, privacy or startup prefs.
export function layoutValues(text) {
  const values = new Map();
  for (const [, name, raw] of text.matchAll(
    /^user_pref\("([\w.-]+)",[ \t]*(true|false|-?\d{1,3}|"[a-z+]{1,32}")\);[ \t]*\r?$/gm
  )) {
    if (layoutPrefs.has(name) && /^(true|false)$/.test(raw)) {
      values.set(name, raw === "true");
    } else if (limits.has(name)) {
      const [min, max] = limits.get(name);
      const value = Number(raw);
      if (Number.isInteger(value) && value >= min && value <= max) {
        values.set(name, name === "zen.theme.content-element-separation" ? pageGap(value) : value);
      }
    } else if (name === "zen.glance.activation-modifiers" &&
        /^"(none|ctrl|alt|shift|meta|accel)(\+(ctrl|alt|shift|meta|accel))*"$/.test(raw)) {
      values.set(name, JSON.parse(raw));
    }
  }
  return values;
}

export function layoutFrom(text) {
  return Array.from(layoutValues(text), ([key, value]) =>
    'user_pref("' + key + '", ' + JSON.stringify(value) + ');\n'
  ).join("");
}

const browserURI = "chrome://browser/content/browser.xhtml";
async function sidebarWidth(source) {
  const file = child(source, "xulstore.json");
  if (!file.exists()) {
    return null;
  }
  const data = await IOUtils.readJSON(file.path);
  const width = data[browserURI]?.["navigator-toolbox"]?.width;
  return /^\d{2,3}px$/.test(width) && parseInt(width, 10) >= 60 &&
    parseInt(width, 10) <= 500 ? width : null;
}

// Custom stops become CSS in browser chrome.
const inRange = (v, min, max) => Number.isFinite(v) && v >= min && v <= max;
const safeToken = value => typeof value === "string" && /^[\w-]{0,40}$/.test(value) ? value : "";

export function themeFrom(theme) {
  if (theme?.type !== "gradient" || !Array.isArray(theme.gradientColors) ||
      theme.gradientColors.length > 32) {
    return null;
  }
  const gradientColors = [];
  for (const stop of theme.gradientColors) {
    const isCustom = stop?.isCustom === true;
    const c = stop?.c;
    if (isCustom ? typeof c !== "string" || !/^#[a-f\d]{6}$/i.test(c)
      : !Array.isArray(c) || c.length !== 3 || !c.every(v => inRange(v, 0, 255))) {
      return null;
    }
    const clean = {
      c: isCustom ? c : [...c],
      isCustom, isPrimary: stop.isPrimary === true,
      algorithm: safeToken(stop.algorithm),
      type: safeToken(stop.type),
      lightness: inRange(stop.lightness, 0, 100) ? stop.lightness : 50,
    };
    const position = stop.position;
    if (inRange(position?.x, -4096, 4096) && inRange(position?.y, -4096, 4096)) {
      clean.position = { x: position.x, y: position.y };
    }
    gradientColors.push(clean);
  }
  return {
    type: "gradient", gradientColors,
    opacity: inRange(theme.opacity, 0, 1) ? theme.opacity : 0.5,
    texture: inRange(theme.texture, 0, 1) ? theme.texture : 0,
    textureType: ["grain", "none", "sand", "denim", "tweed"].includes(theme.textureType)
      ? theme.textureType : "grain",
  };
}

async function readThemes(source, prefsText, spaces) {
  if (!spaces) {
    const file = child(source, "zen-sessions.jsonlz4");
    if (!file.exists()) {
      return null;
    }
    spaces = (await IOUtils.readJSON(file.path, { decompress: true })).spaces;
  }
  if (!Array.isArray(spaces)) {
    return null;
  }
  const active = /^user_pref\("zen\.workspaces\.active",\s*"([^"\r\n]+)"\);/m.exec(prefsText)?.[1];
  const byId = new Map();
  for (const space of spaces) {
    const theme = themeFrom(space?.theme);
    if (theme && typeof space.uuid === "string") {
      byId.set(space.uuid, theme);
    }
  }
  const selected = byId.get(active) ?? byId.values().next().value;
  return selected ? { byId, selected } : null;
}

export function currentSpace(win = Services.wm.getMostRecentWindow("navigator:browser")) {
  if (!win?.gZenWorkspaces || win.gZenWorkspaces.privateWindowOrDisabled || !win.gZenThemePicker) {
    return null;
  }
  const space = win.gZenWorkspaces.getActiveWorkspace();
  return space ? { win, space } : null;
}

export function saveSpaceTheme({ win, space }, theme) {
  space.theme = win.JSON.parse(JSON.stringify(theme));
  win.gZenWorkspaces.saveWorkspace(space);
  win.gZenThemePicker.onWorkspaceChange(space);
  Services.obs.notifyObservers(null, "zen-space-gradient-update");
}

export function finishThemeImport(win) {
  const name = "nyro.appearance.pendingTheme";
  const target = currentSpace(win);
  if (!target) {
    return;
  }
  let theme;
  try {
    theme = themeFrom(JSON.parse(Services.prefs.getStringPref(name, "null")));
  } catch {
    Services.prefs.clearUserPref(name);
    return;
  }
  if (theme) {
    saveSpaceTheme(target, theme);
  }
  Services.prefs.clearUserPref(name);
}

export async function applyLayout(source) {
  if (source.isSymlink() || source.path.startsWith("\\\\")) {
    throw new Error("nyro-invalid");
  }
  const text = await IOUtils.readUTF8(child(source, "prefs.js").path);
  const values = layoutValues(text);
  const themes = await readThemes(source, text);
  const target = currentSpace();
  const width = await sidebarWidth(source);
  const prefs = Services.prefs;
  const setters = { boolean: "setBoolPref", number: "setIntPref", string: "setStringPref" };
  let count = 0;
  for (const [name, value] of values) {
    if (!prefs.prefIsLocked(name) && !["zen.view.compact.enable-at-startup", "zen.view.compact.hide-tabbar"].includes(name)) {
      prefs[setters[typeof value]](name, value);
      count++;
    }
  }
  for (const win of Services.wm.getEnumerator("navigator:browser")) {
    if (width && win.gNavToolbox) {
      win.gNavToolbox.setAttribute("width", width);
      win.gNavToolbox.style.width = width;
      win.gNavToolbox.style.setProperty("--zen-sidebar-width", width);
    }
  }
  if (width) {
    Services.xulStore.setValue(browserURI, "navigator-toolbox", "width", width);
    count++;
  }
  if (themes && target) {
    const theme = themes.byId.get(target.space.uuid) ?? themes.selected;
    if (theme.gradientColors.length) {
      prefs.setBoolPref("nyro.appearance.glass", true);
    }
    saveSpaceTheme(target, theme);
    count++;
  }
  return count;
}

function webEntry(entry) {
  if (typeof entry?.url !== "string" || !URL.canParse(entry.url)) {
    return null;
  }
  const url = new URL(entry.url);
  if (!["http:", "https:"].includes(url.protocol) || url.username || url.password) {
    return null;
  }
  return { url: url.href, title: String(entry.title ?? "") };
}

const scalarFields = (obj, names) => Object.fromEntries(names
  .filter(key => ["string", "boolean", "number"].includes(typeof obj?.[key]))
  .map(key => [key, obj[key]]));
const validId = id => typeof id === "string" && /^[\w{}.-]{1,128}$/.test(id);

function safeIcon(icon) {
  return typeof icon === "string" && (/^chrome:\/\/browser\/skin\/zen-icons\/selectable\/[\w-]+\.svg$/.test(icon) ||
    /^[\p{Emoji}\p{Emoji_Component}\u200d\ufe0f]{1,24}$/u.test(icon)) ? icon : undefined;
}

function splitTree(node, ids, depth = 0) {
  if (!node || depth > 16) return null;
  const sizeInParent = Number.isFinite(node.sizeInParent) ? node.sizeInParent : 1;
  if (node.type === "leaf" && ids.has(node.tabId)) return { type: "leaf", tabId: node.tabId, sizeInParent };
  if (node.type !== "splitter" || !Array.isArray(node.children)) return null;
  const children = node.children.map(child => splitTree(child, ids, depth + 1));
  if (!children.length || children.includes(null)) return null;
  return { type: "splitter", sizeInParent, direction: safeToken(node.direction), children };
}

// Never spread an imported session record into an active session.
export function sidebarFrom(state) {
  if (!Array.isArray(state?.spaces) || !Array.isArray(state.tabs)) throw new Error("nyro-invalid");
  const spaces = state.spaces.filter(s => validId(s?.uuid)).map(space => ({
    ...scalarFields(space, ["uuid", "name", "position", "emoji", "isDefault"]),
    icon: safeIcon(space.icon),
    containerTabId: 0,
    theme: themeFrom(space.theme) ?? { type: "gradient", gradientColors: [], opacity: 0.5, texture: 0 },
  }));
  if (!spaces.length) throw new Error("nyro-invalid");
  const spaceIds = new Set(spaces.map(s => s.uuid));
  const tabs = [];
  for (const tab of state.tabs) {
    const current = webEntry(tab?.entries?.[(tab.index || 1) - 1]);
    if (!current || tab.zenIsGlance || tab.isPrivate || tab.userContextId ||
        (tab.zenWorkspace && !spaceIds.has(tab.zenWorkspace) && !tab.zenEssential)) continue;
    const clean = {
      entries: [current], index: 1, pinned: !!tab.pinned, zenEssential: !!tab.zenEssential,
      ...scalarFields(tab, ["zenWorkspace", "zenSyncId", "zenStaticLabel", "groupId", "splitViewId"]),
      userContextId: 0,
    };
    const initial = webEntry(tab._zenPinnedInitialState?.entry);
    if (initial) clean._zenPinnedInitialState = { entry: initial };
    tabs.push(clean);
  }
  const tabIds = new Set(tabs.map(t => t.zenSyncId).filter(validId));
  const splitViewData = [];
  for (const split of state.splitViewData || []) {
    if (!validId(split?.groupId) || !Array.isArray(split.tabs) || split.tabs.length < 2 ||
        !split.tabs.every(id => tabIds.has(id))) continue;
    const layoutTree = splitTree(split.layoutTree, tabIds);
    if (layoutTree) splitViewData.push({
      ...scalarFields(split, ["groupId", "gridType"]), tabs: [...split.tabs], layoutTree,
    });
  }
  const groups = (state.groups || []).filter(g => validId(g?.id)).map(g =>
    scalarFields(g, ["id", "name", "color", "collapsed", "pinned", "saveOnWindowClose", "workspaceId"]));
  const folders = (state.folders || []).filter(f => validId(f?.id)).map(f => ({
    ...scalarFields(f, ["id", "name", "pinned", "collapsed", "saveOnWindowClose", "parentId",
      "workspaceId", "essential", "splitViewGroup"]),
    userIcon: safeIcon(f.userIcon),
    emptyTabIds: [],
    prevSiblingInfo: validId(f.prevSiblingInfo?.id) &&
        ["group", "tab"].includes(f.prevSiblingInfo.type) ? scalarFields(f.prevSiblingInfo, ["type", "id"]) : null,
  }));
  return { spaces, groups, folders, splitViewData, tabs };
}

export function mergeSidebar(local, incoming) {
  const merged = { ...local };
  for (const [key, id] of [["spaces", "uuid"], ["groups", "id"], ["folders", "id"], ["splitViewData", "groupId"]]) {
    const items = merged[key] = [...(local[key] || [])];
    const seen = new Set(items.map(item => item[id]));
    for (const item of incoming[key]) {
      if (!seen.has(item[id])) {
        seen.add(item[id]);
        items.push(item);
      }
    }
  }
  const tabs = merged.tabs = [...(local.tabs || [])];
  const byId = new Set(tabs.map(t => t.zenSyncId).filter(Boolean));
  const key = t => JSON.stringify([t.zenEssential ? null : t.zenWorkspace, !!t.zenEssential, !!t.pinned,
    t.groupId, t.entries?.[(t.index || 1) - 1]?.url]);
  const byURL = new Set(tabs.map(key));
  for (const tab of incoming.tabs) {
    if (byId.has(tab.zenSyncId) || (!tab.zenSyncId && byURL.has(key(tab)))) continue;
    tabs.push(tab);
    if (tab.zenSyncId) byId.add(tab.zenSyncId);
    byURL.add(key(tab));
  }
  return merged;
}

const pendingName = "nyro-import-spaces.jsonlz4";
const pendingPref = "nyro.import.spacesPending";

// Merge after startup filtering to preserve tabs opened since import.
export async function readPendingSpaces() {
  const file = child(Services.dirsvc.get("ProfD", Ci.nsIFile), pendingName);
  if (!file.exists()) {
    Services.prefs.clearUserPref(pendingPref);
    return null;
  }
  const incoming = sidebarFrom(await IOUtils.readJSON(file.path, { decompress: true }));
  return {
    merge: local => mergeSidebar(local, incoming),
    async finish() {
      await IOUtils.remove(file.path);
      Services.prefs.clearUserPref(pendingPref);
    },
  };
}

function child(dir, name) {
  const file = dir.clone();
  file.append(name);
  if (file.exists() && (file.isSymlink() || !file.isFile())) {
    throw new Error("nyro-invalid");
  }
  return file;
}

function holdClosedProfile(source) {
  // Hold a read handle to exclude Gecko’s exclusive parent.lock for the whole import.
  const lock = child(source, "parent.lock");
  if (!lock.exists()) {
    throw new Error("nyro-invalid");
  }
  const handle = Cc["@mozilla.org/network/file-input-stream;1"].createInstance(
    Ci.nsIFileInputStream
  );
  try {
    handle.init(lock, 1, 0, 0);
    handle.available();
  } catch {
    throw new Error("nyro-busy");
  }
  return handle;
}

// Places merges records without replacing the local database.
async function mergeBookmarks(db, places, local) {
  const b = places.bookmarks;
  const roots = new Set([b.toolbarGuid, b.menuGuid, b.unfiledGuid, b.mobileGuid]);
  const rows = await db.execute(`
    SELECT b.id, b.parent, b.guid, b.type, b.title, p.url
    FROM moz_bookmarks b LEFT JOIN moz_places p ON p.id = b.fk
    ORDER BY b.parent, b.position`);
  const children = new Map();
  const queue = [];
  for (const row of rows) {
    const [id, parent, guid, type, title, url] = [0,1,2,3,4,5].map(i => row.getResultByIndex(i));
    if (roots.has(guid)) {
      queue.push([id, guid]);
    } else if (places.isValidGuid(guid)) {
      if (!children.has(parent)) children.set(parent, []);
      children.get(parent).push({ id, guid, type, title: title || "", url });
    }
  }
  if (!queue.length) throw new Error("nyro-missing");
  const existing = new Map();
  const byContent = new Map();
  const identity = (parent, type, value) => JSON.stringify([parent, type, value]);
  const records = await local.execute(`
    SELECT b.guid, b.type, parent.guid, COALESCE(p.url, b.title, '')
    FROM moz_bookmarks b JOIN moz_bookmarks parent ON parent.id = b.parent
    LEFT JOIN moz_places p ON p.id = b.fk`);
  for (const row of records) {
    const [guid, type, parent, value] = [0,1,2,3].map(i => row.getResultByIndex(i));
    existing.set(guid, type);
    byContent.set(identity(parent, type, value), guid);
  }
  let count = 0;
  // Match by GUID before folder name so local moves survive reimport.
  for (const [id, parentGuid] of queue) {
    const items = children.get(id) || [];
    children.delete(id);
    for (const item of items) {
      const { guid, type, title } = item;
      if (![b.TYPE_BOOKMARK, b.TYPE_FOLDER, b.TYPE_SEPARATOR].includes(type)) continue;
      const key = identity(parentGuid, type, item.url || title);
      const match = existing.has(guid) ? guid : type !== b.TYPE_SEPARATOR && byContent.get(key);
      if (match) {
        if (type === b.TYPE_FOLDER && existing.get(match) === type) queue.push([item.id, match]);
        continue;
      }
      const info = { parentGuid, guid, type };
      if (type !== b.TYPE_SEPARATOR) info.title = title;
      if (type === b.TYPE_BOOKMARK) {
        const entry = webEntry(item);
        if (!entry || entry.url.length > 65536) continue;
        info.url = entry.url;
      }
      await b.insert(info);
      existing.set(guid, type);
      byContent.set(key, guid);
      if (type === b.TYPE_FOLDER) queue.push([item.id, guid]);
      count++;
    }
  }
  return count;
}

async function mergeHistory(db, places, local) {
  // Gecko accepts milliseconds.
  let cursor = 0, count = 0;
  for (;;) {
    const rows = await db.execute(`
      SELECT v.id, p.url, v.visit_date, v.visit_type, p.title
      FROM moz_historyvisits v JOIN moz_places p ON p.id = v.place_id
      WHERE v.id > :cursor AND v.visit_type IN (1, 2, 3, 5, 6, 9)
      ORDER BY v.id LIMIT 400`, { cursor });
    if (!rows.length) return count;
    const batch = new Map();
    for (const row of rows) {
      cursor = row.getResultByIndex(0);
      const entry = webEntry({ url: row.getResultByIndex(1) });
      const ms = Math.floor(row.getResultByIndex(2) / 1000);
      if (!entry || entry.url.length > 65536 || !Number.isSafeInteger(ms) ||
          ms <= 0 || ms > Date.now()) continue;
      const { url } = entry;
      batch.set(JSON.stringify([url, ms]), {
        url, ms, transition: row.getResultByIndex(3), title: row.getResultByIndex(4),
      });
    }
    if (!batch.size) continue;
    const known = await local.execute(`
      SELECT p.url, CAST(v.visit_date / 1000 AS INTEGER) FROM json_each(:visits) input
      JOIN moz_places p ON p.url_hash = hash(input.value ->> 0) AND p.url = input.value ->> 0
      JOIN moz_historyvisits v ON v.place_id = p.id
        AND v.visit_date BETWEEN (input.value ->> 1) * 1000 AND (input.value ->> 1) * 1000 + 999`,
      { visits: "[" + Array.from(batch.keys()).join(",") + "]" });
    for (const row of known) {
      batch.delete(JSON.stringify([row.getResultByIndex(0), row.getResultByIndex(1)]));
    }
    const pages = new Map();
    for (const { url, ms, transition, title } of batch.values()) {
      if (!pages.has(url)) {
        const page = { url, visits: [] };
        if (title) page.title = title;
        pages.set(url, page);
      }
      pages.get(url).visits.push({ date: new Date(ms), transition });
    }
    if (pages.size) {
      let failed = false;
      await places.history.insertMany([...pages.values()], null, () => { failed = true; });
      if (failed) throw new Error("nyro-failed");
      count += batch.size;
    }
  }
}

async function mergePlaces(source, selection) {
  const file = child(source, "places.sqlite");
  if (!file.exists()) throw new Error("nyro-missing");
  for (const suffix of ["-wal", "-shm", "-journal"]) child(source, "places.sqlite" + suffix);
  const { Sqlite } = ChromeUtils.importESModule("resource://gre/modules/Sqlite.sys.mjs");
  const { PlacesUtils } = ChromeUtils.importESModule("resource://gre/modules/PlacesUtils.sys.mjs");
  const local = await PlacesUtils.promiseDBConnection();
  const db = await Sqlite.openConnection({ path: file.path, readOnly: true, sharedMemoryCache: false });
  try {
    let count = 0;
    if (selection.has("bookmarks")) count += await mergeBookmarks(db, PlacesUtils, local);
    if (selection.has("history")) count += await mergeHistory(db, PlacesUtils, local);
    return count;
  } finally {
    await db.close();
  }
}

export function profileService() {
  return Cc["@mozilla.org/toolkit/profile-service;1"].getService(Ci.nsIToolkitProfileService);
}

export function profileLabel(profile, preferred) {
  return profile === preferred && /^Zen-Import(?:-\d+)?$/i.test(profile.name) ? "NYRO" : profile.name;
}

function checkTarget(service, current) {
  if (service.isListOutdated) throw new Error("nyro-busy");
  if (!service.defaultProfile?.rootDir.equals(current)) throw new Error("nyro-wrong-profile");
}

const categories = new Set(["bookmarks", "history", "spaces", "appearance"]);

async function mergeImport(source, selection, service, current) {
  if (Services.appinfo.name !== "NYRO" || Services.appinfo.OS !== "WINNT" ||
      !source?.isDirectory() || source.isSymlink() || source.path.startsWith("\\\\") ||
      Services.dirsvc.get("DefProfRt", Ci.nsIFile).contains(source) ||
      source.equals(current) || !current.equals(Services.dirsvc.get("ProfD", Ci.nsIFile)) ||
      !child(source, "zen-sessions.jsonlz4").exists() || !child(source, "prefs.js").exists() ||
      !selection.size || [...selection].some(key => !categories.has(key))) {
    throw new Error("nyro-invalid");
  }
  checkTarget(service, current);
  const handle = holdClosedProfile(source);
  try {
    let incoming, pending, count = 0;
    if (selection.has("spaces")) {
      pending = child(current, pendingName);
      if (pending.exists()) {
        // Recover a completed staging write if shutdown interrupted the pref save.
        Services.prefs.setBoolPref(pendingPref, true);
        throw new Error("nyro-pending");
      }
      incoming = sidebarFrom(await IOUtils.readJSON(child(source, "zen-sessions.jsonlz4").path,
        { decompress: true }));
    }
    if (selection.has("bookmarks") || selection.has("history")) count += await mergePlaces(source, selection);
    if (selection.has("appearance")) count += await applyLayout(source);
    if (incoming) {
      await IOUtils.writeJSON(pending.path, incoming, {
        compress: true, mode: "create", tmpPath: child(current, pendingName + ".tmp").path,
      });
      Services.prefs.setBoolPref(pendingPref, true);
    }
    return count;
  } finally {
    handle.close();
  }
}

export async function chooseSource() {
  const picker = Cc["@mozilla.org/filepicker;1"].createInstance(Ci.nsIFilePicker);
  picker.init(window.browsingContext, await document.l10n.formatValue("nyro-choose"),
    Ci.nsIFilePicker.modeGetFolder);
  const base = Services.dirsvc.get("AppData", Ci.nsIFile);
  base.append("zen");
  base.append("Profiles");
  if (base.exists() && base.isDirectory()) {
    picker.displayDirectory = base;
  }
  const result = await new Promise(resolve => picker.open(resolve));
  return result === Ci.nsIFilePicker.returnOK ? picker.file : null;
}

export function openImport(source) {
  const dialog = document.getElementById("nyro-import");
  if (dialog.open || !source) {
    return;
  }
  const controls = [...dialog.querySelectorAll("[data-import]")];
  const button = document.getElementById("nyro-start");
  const cancel = document.getElementById("nyro-cancel");
  const status = document.getElementById("nyro-status");
  const l10n = (el, id, args) => document.l10n.setAttributes(el, "nyro-" + id, args);
  const lifetime = new AbortController();
  const options = { signal: lifetime.signal };
  const service = profileService();
  const current = Services.dirsvc.get("ProfD", Ci.nsIFile);
  let busy = false;
  const validTarget = service.defaultProfile?.rootDir.equals(current);

  function selected() {
    return controls.filter(toggle => toggle.pressed);
  }
  function update() {
    button.disabled = busy || !validTarget || !source || !selected().length;
  }
  function setBusy(value) {
    busy = value;
    for (const control of [...controls, cancel]) {
      control.disabled = value;
    }
    update();
  }
  for (const control of controls) {
    control.pressed = false;
    control.addEventListener("toggle", update, options);
  }
  l10n(document.getElementById("nyro-instructions"), "instructions", { name: source.leafName });
  l10n(cancel, "cancel");
  l10n(button, "start");
  status.hidden = !!validTarget;
  if (!validTarget) l10n(status, "wrong-profile");
  setBusy(false);
  dialog.addEventListener("close", () => lifetime.abort(), { once: true });
  dialog.addEventListener("cancel", event => {
    if (busy) {
      event.preventDefault();
    }
  }, options);
  cancel.addEventListener("click", () => dialog.close(), options);
  button.addEventListener("click", async event => {
    if (!event.isTrusted || busy || !source || button.disabled) {
      return;
    }
    const choices = selected();
    const selection = new Set(choices.map(toggle => toggle.dataset.import));
    const details = choices.map(toggle => toggle.ariaLabel).join("\n");
    setBusy(true);
    try {
      checkTarget(service, current);
      const title = await document.l10n.formatValue("nyro-confirm");
      const summary = await document.l10n.formatValue("nyro-summary", { target: profileLabel(service.defaultProfile, service.defaultProfile) });
      const prompts = Services.prompt;
      const flags = prompts.STD_YES_NO_BUTTONS | prompts.BUTTON_POS_1_DEFAULT;
      if (prompts.confirmEx(window, title, summary + "\n\n" + source.path +
          "\n\n" + details, flags, null, null, null, null, {}) !== 0) {
        setBusy(false);
        return;
      }
      status.hidden = false;
      l10n(status, "working");
      const count = await mergeImport(source, selection, service, current);
      l10n(status, selection.has("spaces") ? "done-spaces" : count ? "done" : "nothing");
      cancel.disabled = false;
      l10n(cancel, "close");
    } catch (error) {
      setBusy(false);
      status.hidden = false;
      const known = ["invalid", "busy", "missing", "wrong-profile", "pending"];
      const code = known.find(id => error.message === "nyro-" + id);
      l10n(status, code || "failed");
    }
  }, options);
  dialog.showModal();
}
