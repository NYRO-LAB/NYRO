// SPDX-License-Identifier: MPL-2.0
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import test from "node:test";
import { runInNewContext } from "node:vm";
import { layoutFrom, mergeSidebar, profileLabel, sidebarFrom, themeFrom } from "../../src/nyro/NYROImport.mjs";
import { parseProfileIndex } from "../../src/nyro/Profiles.mjs";
import { readUpdateLines, updateProgress } from "../../src/nyro/NYROUpdate.sys.mjs";
import { watchNewTabPreload } from "../../src/nyro/Windows.mjs";

test("Updater handles split progress messages, unknown totals and signed completion", async () => {
  const chunks = ["progre", "ss 15 -1\r", "\nprogress 70 100\r\nverify", "ing\nready", ""];
  const lines = [];
  await readUpdateLines({ readString: () => chunks.shift() }, line => lines.push(line));
  assert.deepEqual(lines, ["progress 15 -1", "progress 70 100", "verifying", "ready"]);
  assert.deepEqual(updateProgress(lines[0]), { loaded: 15, total: -1 });
  assert.deepEqual(updateProgress(lines[1]), { loaded: 70, total: 100 });
  for (const bad of ["progress -1 15", "progress 30 10", "progress 0 536870913", "ready"]) {
    assert.throws(() => updateProgress(bad));
  }
});

test("Startup checks once across windows, skips private windows and waits for download consent", async t => {
  const { NYROUpdate } = await import("../../src/nyro/NYROUpdate.sys.mjs?startup-test");
  const requests = [];
  const notifications = [];
  const win = {
    PrivateBrowsingUtils: { isWindowPrivate: target => !!target.private },
    gBrowser: { selectedBrowser: {} },
    PopupNotifications: { show: (...args) => notifications.push(args) },
  };
  let startupChecks = 0;
  const mock = {
    Services: {
      appinfo: { OS: "WINNT" },
      dirsvc: { get: () => ({ parent: { parent: { append() {}, exists: () => true } } }) },
      wm: { getMostRecentWindow: () => win },
      prefs: { getStringPref: () => "" },
      vc: { compare: () => 1 },
    },
    Ci: { nsIWindowsRegKey: { ROOT_KEY_CURRENT_USER: 1 } },
    Localization: class {
      formatMessages() {
        return [{ attributes: [{ name: "label", value: "Update available" }] }, { value: "About NYRO" }];
      }
    },
    ChromeUtils: {
      importESModule: path => path.endsWith("WindowsRegistry.sys.mjs") ? {
        WindowsRegistry: { readRegKey(root, key, name) {
          assert.deepEqual([root, key, name], [1, "Software\\NYRO\\Updates", "CheckOnStartup"]);
          return startupChecks;
        } },
      } : ({ Subprocess: { call(options) {
        requests.push(options.arguments);
        assert.equal(options.stderr, "pipe");
        const output = ["0.1.12a\r\n", ""];
        const errors = ["diagnostic\r\n", ""];
        return {
          stdout: { readString: () => output.shift() },
          stderr: { readString: () => errors.shift() },
          wait() {
            assert.equal(errors.length, 0);
            return { exitCode: 0 };
          },
        };
      } } }),
    },
  };
  Object.assign(globalThis, mock);
  t.after(() => { for (const key of Object.keys(mock)) delete globalThis[key]; });
  await NYROUpdate.onStartup({ ...win, private: true });
  assert.equal(requests.length, 0);
  const { NYROUpdate: optedOut } = await import("../../src/nyro/NYROUpdate.sys.mjs?manual-only");
  await optedOut.onStartup(win);
  assert.equal(requests.length, 0);
  startupChecks = 1;
  await Promise.all([NYROUpdate.onStartup(win), NYROUpdate.onStartup(win)]);
  await NYROUpdate.onStartup(win);
  assert.deepEqual(requests, [["--check"]]);
  assert.equal(notifications.length, 1);
  assert.match(notifications[0][2], /Update available · NYRO 0\.1\.12a/);
  assert.equal(NYROUpdate.state.phase, "available");
  await optedOut.check();
  assert.deepEqual(requests, [["--check"], ["--check"]]);
});

const source = path => readFileSync(new URL("../../" + path, import.meta.url), "utf8");

function idleWindow(starting = false) {
  const win = new EventTarget();
  const tab = { hasAttribute: () => false };
  const page = { currentURI: { spec: "about:newtab" } };
  const timers = new Map();
  const idle = new Set();
  const calls = [];
  const windows = [win];
  let now = 0;
  Object.assign(win, {
    gBrowserInit: { idleTasksFinished: { promise: Promise.resolve() } },
    gBrowser: { selectedTab: tab, selectedBrowser: page, tabs: [tab], tabContainer: new EventTarget() },
    document: { getElementById: () => null }, AbortController,
    setTimeout(task, delay) { timers.set(task, now + delay); return task; },
    clearTimeout(task) { timers.delete(task); },
    requestIdleCallback(task) { idle.add(task); return task; },
    cancelIdleCallback(task) { idle.delete(task); },
  });
  const context = {
    win, Date: { now: () => now },
    Services: {
      startup: { getStartupInfo: () => starting ? { process: { getTime: () => 0 } } : {} },
      wm: { getEnumerator: () => windows, getMostRecentWindow: () => null },
    },
    Cc: { "@mozilla.org/memory-reporter-manager;1": {
      getService: () => ({ minimizeMemoryUsage() { calls.push("minimize"); } }),
    } },
    Ci: {},
  };
  runInNewContext(source("src/nyro/Windows.mjs").replaceAll("export ", "") + "\nwatchIdleMemory(win);", context);
  return {
    win, page, calls, windows, timers, idle,
    close(detail = {}, placeholder = false) {
      const target = win.gBrowser.tabContainer;
      target.hasAttribute = name => placeholder && name === "zen-empty-tab";
      target.dispatchEvent(Object.assign(new Event("TabClose"), { detail }));
    },
    advance(delay) {
      now += delay;
      for (const [task, at] of timers) {
        if (at <= now) { timers.delete(task); task(); }
      }
    },
    runIdle() { for (const task of idle) { idle.delete(task); task(); } },
  };
}

function preloadWindow() {
  const lab = idleWindow();
  const { win } = lab;
  const browser = win.gBrowser;
  win.BROWSER_NEW_TAB_URL = "about:newtab";
  browser.getTabForBrowser = () => null;
  const loader = {
    enabled: true,
    maybeCreatePreloadedBrowser() {
      browser.preloadedBrowser ??= {
        isConnected: true,
        currentURI: { spec: "about:newtab" },
        getAttribute: name => name === "preloadedState" ? "preloaded" : null,
      };
    },
    removePreloadedBrowser() { browser.preloadedBrowser = null; },
  };
  watchNewTabPreload(win, loader);
  return { ...lab, browser, loader };
}

test("Only the unused new-tab reserve expires, and opening another tab resets the delay", () => {
  const { win, browser, advance, runIdle, calls } = preloadWindow();
  const spare = browser.preloadedBrowser;
  advance(30000);
  browser.tabContainer.linkedPanel = "panel";
  browser.tabContainer.dispatchEvent(new Event("TabOpen"));
  runIdle();
  assert.equal(browser.preloadedBrowser, spare);
  advance(30000);
  runIdle();
  assert.equal(browser.preloadedBrowser, null);
  assert.deepEqual(calls, []);
  const key = name => win.dispatchEvent(Object.assign(new Event("keydown"), { key: name }));
  key("ArrowDown");
  assert.equal(browser.preloadedBrowser, null);
  key("Control");
  assert.ok(browser.preloadedBrowser);
  advance(30000);
  runIdle();
  assert.equal(browser.preloadedBrowser, null);
  win.closest = () => ({});
  win.dispatchEvent(new Event("pointerover"));
  assert.ok(browser.preloadedBrowser);
  win.dispatchEvent(new Event("unload"));
  advance(30000);
  runIdle();
  assert.ok(browser.preloadedBrowser);
});

test("Preload cleanup leaves attached, selected, replaced and disabled pages alone", () => {
  for (const change of [
    ({ browser }) => { browser.selectedBrowser = browser.preloadedBrowser; },
    ({ browser }) => { browser.getTabForBrowser = () => browser.selectedTab; },
    ({ browser }) => { browser.preloadedBrowser.getAttribute = () => null; },
    ({ browser }) => { browser.preloadedBrowser.currentURI.spec = "about:blank"; },
    ({ win }) => { win.BROWSER_NEW_TAB_URL = "moz-extension://example/newtab"; },
    ({ loader }) => { loader.enabled = false; },
  ]) {
    const lab = preloadWindow();
    change(lab);
    lab.advance(30000);
    lab.runIdle();
    assert.ok(lab.browser.preloadedBrowser);
  }
});

test("A released reserve stays asleep in hidden windows or after a new-tab override", () => {
  const { win, browser, advance, runIdle, loader } = preloadWindow();
  advance(30000);
  runIdle();
  const enter = () => win.dispatchEvent(new Event("pointerover"));
  win.closest = () => null;
  enter();
  assert.equal(browser.preloadedBrowser, null);
  win.closest = () => ({});
  win.document.hidden = true;
  enter();
  assert.equal(browser.preloadedBrowser, null);
  win.document.hidden = false;
  loader.enabled = false;
  enter();
  assert.equal(browser.preloadedBrowser, null);
  loader.enabled = true;
  win.BROWSER_NEW_TAB_URL = "moz-extension://example/newtab";
  enter();
  assert.equal(browser.preloadedBrowser, null);
  win.BROWSER_NEW_TAB_URL = "about:newtab";
  win.dispatchEvent(new Event("unload"));
  enter();
  assert.equal(browser.preloadedBrowser, null);
});

test("A burst of tab closures has one idle cleanup and a cooldown", () => {
  const lab = idleWindow();
  lab.close({ adoptedBy: {} });
  lab.close({}, true);
  assert.equal(lab.timers.size, 0);
  lab.close();
  lab.advance(15000);
  lab.close();
  lab.advance(19000);
  assert.equal(lab.idle.size, 0);
  lab.advance(1000);
  assert.deepEqual(lab.calls, []);
  lab.runIdle();
  assert.deepEqual(lab.calls, ["minimize"]);
  lab.close();
  assert.equal(lab.timers.size, 0);
  lab.advance(120000);
  lab.close();
  assert.equal(lab.timers.size, 1);
});

test("Input and new tabs cancel cleanup even after the timer expires", () => {
  for (const type of ["TabOpen", "keydown", "pointerdown", "wheel", "input", "unload"]) {
    const lab = idleWindow();
    lab.close();
    lab.advance(20000);
    lab.win.dispatchEvent(new Event(type));
    lab.runIdle();
    assert.deepEqual(lab.calls, [], type);
  }
});

test("Startup waits for restore and cannot race a later close", async () => {
  const lab = idleWindow(true);
  lab.page.currentURI.spec = "about:blank";
  assert.equal(lab.timers.size, 0);
  await Promise.resolve();
  lab.advance(15000);
  lab.runIdle();
  assert.deepEqual(lab.calls, ["minimize"]);
  const duringRestore = idleWindow(true);
  duringRestore.page.currentURI.spec = "about:blank";
  duringRestore.close();
  await Promise.resolve();
  duringRestore.advance(15000);
  duringRestore.runIdle();
  assert.deepEqual(duringRestore.calls, []);
  duringRestore.win.dispatchEvent(new Event("pointerdown"));
  duringRestore.advance(10000);
  duringRestore.runIdle();
  assert.deepEqual(duringRestore.calls, []);
});

test("The idle check protects live pages, other windows, media, pending tabs and navigation history", () => {
  for (const change of [
    lab => lab.page.currentURI.spec = "https://example.org",
    lab => lab.win.gBrowser.tabs.push({ hasAttribute: () => false }),
    lab => lab.win.gZenWorkspaces = { allStoredTabs: [{ hasAttribute: () => false }] },
    lab => lab.win.document.getElementById = () => ({ hasAttribute: name => name === "progress" }),
    lab => lab.windows.push({}),
    lab => lab.win.closed = true,
    lab => lab.page.userTypedValue = "input",
    lab => lab.page.canGoBack = true,
    lab => lab.page.canGoForward = true,
    ...["soundplaying", "sharing", "busy", "pending"].map(name =>
      lab => lab.win.gBrowser.selectedTab.hasAttribute = value => value === name),
  ]) {
    const lab = idleWindow();
    lab.close();
    lab.advance(20000);
    change(lab);
    lab.runIdle();
    assert.deepEqual(lab.calls, []);
  }
});

test("Only approved layout preferences are accepted", () => {
  const valid = 'user_pref("zen.tabs.vertical.right-side", true);';
  const text = [
    'user_pref("network.proxy.type", 2);',
    'user_pref("privacy.trackingprotection.enabled", false);',
    'user_pref("zen.tabs.vertical.right-side", false);',
    'user_pref("zen.tabs.vertical.right-side", "true");',
    'user_pref("zen.theme.use-system-colors", true); anything();',
    'user_pref("xpinstall.signatures.required", false);',
    'user_pref("nyro.sharedRuntime", false);',
    valid,
  ].join("\r\n");
  assert.equal(layoutFrom(text), valid + "\n");
});

test("Restored tabs keep only the current web entry, pin and layout data", () => {
  const tab = {
    entries: [
      { url: "https://example.invalid/previous" },
      { url: "https://example.invalid/current", postdata: "secret", title: "Test" },
    ],
    index: 2, pinned: true, userContextId: 0, zenWorkspace: "A", groupId: "B",
    storage: "secret", formdata: "secret", cookies: ["secret"], extData: "secret",
    _zenPinnedInitialState: { entry: { url: "https://example.invalid/", postdata: "secret" } },
  };
  const clean = sidebarFrom({ spaces: [{ uuid: "A" }], tabs: [tab] });
  assert.equal(clean.tabs[0].entries[0].url, "https://example.invalid/current");
  assert.equal(clean.tabs[0].entries.length, 1);
  assert.equal(clean.tabs[0].userContextId, 0);
  assert.equal(clean.tabs[0].pinned, true);
  assert.equal(clean.tabs[0].groupId, "B");
  assert.doesNotMatch(JSON.stringify(clean), /secret|previous/);
});

test("Local files, credentials in URLs, privileged schemes and private tabs are ignored", () => {
  const tabs = ["file:///tmp/test", "chrome://browser/", "data:text/html,test",
    "javascript:void(0)", "https://user:password@example.invalid", "about:config",
    "moz-extension://a/test", "bad URL"].map(url => ({ entries: [{url}] }));
  tabs.push({ entries: [{ url: "https://example.invalid/" }], isPrivate: true });
  assert.equal(sidebarFrom({ spaces: [{uuid:"A"}], tabs }).tabs.length, 0);
  assert.throws(() => sidebarFrom({ tabs }), /invalid/);
});

test("The Zen importer adds to the current default without migrating cookie or key files", () => {
  const script = source("src/nyro/NYROImport.mjs");
  const controls = source("src/nyro/import.inc.xhtml");
  assert.doesNotMatch(script, /createUniqueProfile|\.sqlite-wal"|cookies\.sqlite|key4\.db|logins\.json|FirefoxProfileMigrator/);
  assert.deepEqual([...controls.matchAll(/data-import="([^"]+)"/g)].map(m => m[1]),
    ["bookmarks", "history", "spaces", "appearance"]);
  const old = { name: "Zen-Import" };
  assert.equal(profileLabel(old, old), "NYRO");
  assert.equal(old.name, "Zen-Import");
  assert.equal(profileLabel({ name: "Work" }, old), "Work");
});

test("Repeat import retains local space edits, tabs and groups and drops nested session data", () => {
  const localTab = { zenSyncId: "local", entries: [{url: "https://local.invalid/"}], storage: { local: 1 } };
  const local = { spaces: [{ uuid: "A", name: "Mine" }], tabs: [localTab], selected: 1,
    groups: [{id: "X", name: "Local"}] };
  const incoming = sidebarFrom({
    spaces: [{ uuid: "A", name: "Theirs" }, { uuid: "B", name: "New", icon: "🌊", storage: "secret" }],
    groups: [{ id: "X", name: "Remote" }, { id: "Y", cookies: ["secret"] }],
    folders: [{ id: "Y", name: "Folder", formdata: "secret", prevSiblingInfo: { id: "X", type: "group", cookies: "secret" } }],
    tabs: [
      { zenSyncId: "local", entries: [{url: "https://replaced.invalid/"}] },
      { zenWorkspace: "B", entries: [{url: "https://added.invalid/"}], zenStaticLabel: { storage: "secret" } },
    ],
  });
  const result = mergeSidebar(local, incoming);
  assert.deepEqual(mergeSidebar(result, incoming), result);
  assert.equal(result.selected, 1);
  assert.equal(result.spaces[0].name, "Mine");
  assert.equal(result.spaces[1].icon, "🌊");
  assert.equal(result.groups[0].name, "Local");
  assert.equal(result.folders[0].name, "Folder");
  assert.equal(result.tabs.length, 2);
  assert.equal(result.tabs[0], localTab);
  assert.equal(local.tabs.length, 1);
  assert.doesNotMatch(JSON.stringify(result), /secret|replaced/);
});

const interfaceLocales = [
  "ar", "bg", "bs", "ca", "cs", "cy", "da", "de", "el", "en-GB", "en-US", "es-ES",
  "et", "fa", "fi", "fr", "ga-IE", "he", "hu", "id", "is", "it", "ja", "ko", "lt",
  "nb", "nl", "nn-NO", "pl", "pt-BR", "pt-PT", "ro", "ru", "sk", "sv-SE", "th",
  "tr", "uk", "vi", "zh-CN", "zh-TW",
];

function messageSchema(locale, section) {
  const path = "locales/" + locale + "/browser/browser/zen-" + section + ".ftl";
  const parts = source(path).split(/^## NYRO\r?$/m);
  assert.equal(parts.length, 2, path);
  assert.doesNotMatch(parts[0], /^nyro-/m, path);
  const fields = new Map();
  let message;
  for (const line of parts[1].split(/\r?\n/)) {
    if (!line.trim() || line.startsWith("#")) continue;
    const match = /^(?:(nyro-[\w-]+)|\s+(\.[\w-]+))\s*=\s*(.*)$/.exec(line);
    assert.ok(match, path + " " + line);
    const [, id, attribute, value] = match;
    if (id) message = id;
    const key = message + (attribute ?? "");
    assert.ok(message && !fields.has(key), path + " " + key);
    assert.doesNotMatch(value.replace(/\{\s*\$\w+\s*\}/g, ""), /[{}]|%\d+/, path + " " + key);
    fields.set(key, value ? (value.match(/\$\w+/g) ?? []).sort() : null);
  }
  return fields;
}

test("NYRO messages, attributes and variables match in every interface language", () => {
  for (const section of ["settings", "general", "about"]) {
    const expected = messageSchema("en-US", section);
    assert.ok(expected.size, section);
    for (const locale of interfaceLocales) {
      assert.deepEqual(messageSchema(locale, section), expected, locale + "/" + section);
    }
  }
});

test("About matches the launcher and has all labels in every locale", () => {
  const launcher = source("tools/nyro/launcher.rc");
  const version = launcher.match(/"ProductVersion", "([\d.]+a) Preview"/)[1];
  const about = source("src/zen/about/zen-about.js");
  assert.equal(source("src/nyro/NYROUpdate.sys.mjs").match(/const kNYROVersion = "([\d.]+a)"/)[1], version);
  assert.ok(source("tools/nyro/Updater.cs").includes('new Version("' + version.slice(0, -1) + '")'));
  const numeric = version.slice(0, -1) + ".0";
  assert.ok(launcher.includes("FILEVERSION " + numeric.replaceAll(".", ",")));
  assert.ok(launcher.includes("PRODUCTVERSION " + numeric.replaceAll(".", ",")));
  assert.ok(launcher.includes('"FileVersion", "' + version.slice(0, -1) + '"'));
  assert.ok(source("tools/nyro/Updater.cs").includes('AssemblyVersion("' + numeric + '")'));
  assert.ok(source("tools/nyro/Updater.cs").includes('AssemblyInformationalVersion("' + version + ' Preview")'));
  const setup = source("tools/nyro/NYRO.iss");
  assert.ok(setup.includes("VersionInfoVersion=" + numeric));
  assert.ok(setup.includes("VersionInfoProductVersion=" + numeric));
  assert.ok(source("README.md").includes("/v" + version + "/NYRO-Setup-" + version + "-win64.exe"));
  const markup = source("src/zen/about/zen-about.inc.xhtml");
  const labels = [
    ...markup.matchAll(/data-l10n-id="([\w-]+)"/g),
    ...about.matchAll(/"(nyro-about-[\w-]+)"/g),
  ].map(match => match[1]);
  for (const locale of interfaceLocales) {
    const bundle = source("locales/" + locale + "/browser/browser/zen-about.ftl");
    for (const key of new Set(labels)) assert.ok(bundle.includes("\n" + key + " ="), locale + " " + key);
  }
});

test("Windows shortcuts, launcher and browser use one taskbar ID", () => {
  const setup = source("tools/nyro/NYRO.iss");
  const id = setup.match(/^#define BrowserId "([^"]+)"$/m)[1];
  assert.equal(id, "NYRO.Browser");
  const shortcuts = setup.split("[Icons]")[1].split("[Registry]")[0].match(/^Name: .+/gm);
  assert.equal(shortcuts.length, 2);
  for (const shortcut of shortcuts) {
    assert.ok(shortcut.includes('Filename: "{app}\\NYRO.exe"'));
    assert.ok(shortcut.includes('AppUserModelID: "{#BrowserId}"'));
  }
  const launcher = source("tools/nyro/launcher.c");
  assert.ok(launcher.includes('browserId[] = L"' + id + '"'));
  assert.ok(launcher.includes("SetCurrentProcessExplicitAppUserModelID(browserId)"));
  assert.ok(launcher.includes("startup.dwFlags = STARTF_TITLEISAPPID;"));
  assert.ok(launcher.includes("startup.lpTitle = browserId;"));
  const browser = source("src/nyro/Windows.mjs");
  assert.ok(browser.includes('"' + id + '.Private" : "' + id + '"'));
});

test("Runtime and source pins agree, no upstream MAR is configured", () => {
  const config = JSON.parse(source("surfer.json"));
  const ini = source("tools/nyro/application.ini");
  assert.ok(ini.includes("MinVersion=" + config.version.version));
  assert.ok(ini.includes("MaxVersion=" + config.version.version));
  assert.ok(ini.includes("\nVersion=" + config.version.version));
  assert.ok(ini.includes("Profile=Foxxz"));
  assert.doesNotMatch(ini, /^URL=/m);
  assert.match(ini, /^RuntimeBuildID=@RUNTIME_ID@$/m);
  assert.match(source("tools/nyro/launcher.c"), /NYRO_RUNTIME_BUILD/);
  const build = source("tools/nyro/Build.ps1") + source("tools/nyro/Engine.ps1") + source("tools/nyro/CompileHelpers.ps1");
  assert.doesNotMatch(build, /zen\.exe|brand-engine|ProgramFiles/i);
  assert.match(build, /-DNYRO_RUNTIME_BUILD=/);
  assert.match(source("tools/nyro/SourceTools.ps1"), new RegExp("sourceVersion = '" + config.version.version + "'"));
});

test("Install defaults override legacy defaults, custom paths need a picker", () => {
  const index = [
    "[Profile0]", "IsRelative=1", "Name=Legacy", "Default=1", "Path=Profiles/a",
    "[Profile1]", "Name=Active", "IsRelative=1", "Path=Profiles/B",
    "[Profile2]", "IsRelative=1", "Path=Profiles/..",
    "[Profile3]", "IsRelative=1", "Path=Profiles/../other",
    "[Profile4]", "IsRelative=0", "Path=D:/elsewhere",
    "[Profile5]", "Name=Duplicate", "IsRelative=1", "Path=Profiles/b",
    "[InstallABC]", "Default=Profiles/b", "[InstallDE]", "Default=Profiles/a",
  ].join("\r\n");
  assert.deepEqual(parseProfileIndex(index, "abc"), [
    { folder: "B", name: "Active", preferred: true },
    { folder: "a", name: "Legacy", preferred: false },
  ]);
});

test("Theme and keyboard choices are validated, including bounds", () => {
  const gap = n => 'user_pref("zen.theme.content-element-separation", ' + n + ');\n';
  assert.equal(layoutFrom(gap(32)), gap(16));
  assert.equal(layoutFrom(gap(7)), gap(7));
  assert.equal(layoutFrom(gap(-1)), "");
  const valid = 'user_pref("zen.view.window.scheme", 0);\n' +
    'user_pref("zen.glance.activation-modifiers", "alt");\n';
  assert.equal(layoutFrom(valid +
    'user_pref("zen.view.window.scheme", 99);\n' +
    'user_pref("zen.glance.activation-modifiers", "untrusted");\n' +
    'user_pref("zen.theme.border-radius", -10);'), valid);
});

test("isolated tabs are never converted to regular tabs", () => {
  const state = sidebarFrom({ spaces: [{ uuid: "A", containerTabId: 2 }],
    tabs: [{ userContextId: 2, entries: [{url: "https://example.invalid/"}] }] });
  assert.equal(state.tabs.length, 0);
  assert.equal(state.spaces[0].containerTabId, 0);
});

import { rates } from "../../src/nyro/Toolbar.mjs";
test("traffic rates use elapsed milliseconds and decimal megabits", () => {
  const start = {time: 1000, received: 10, sent: 50};
  assert.deepEqual(rates(start, {time: 3000, received: 2500010, sent: 125050}), [10, 0.5]);
  assert.equal(rates(start, {time: 4000, received: 0, sent: 0}), null);
});

test("Workspace gradients preserve stops and texture, never executable CSS or extra data", () => {
  const stop = { c: [0, 3, 5], isCustom: false, isPrimary: true,
    algorithm: "floating", lightness: 1, type: "undefined", position: { x: 178, y: 179 } };
  const theme = { type: "gradient", opacity: 0.25, texture: 0.3125, gradientColors: [stop] };
  assert.deepEqual(themeFrom({ ...theme, secret: true }), { ...theme, textureType: "grain" });
  assert.equal(themeFrom({ ...theme, gradientColors: [{ isCustom: true, c: "#0f12aa" }] }).gradientColors[0].c, "#0f12aa");
  for (const bad of [null, { isCustom: true, c: "url(https://example.invalid)" },
      { c: [0, 1, 257] }, { c: [1, null, 2] }, { c: [1, 2, 3, 4] }]) {
    assert.equal(themeFrom({ ...theme, gradientColors: [bad] }), null);
  }
  assert.equal(themeFrom({ ...theme, texture: 2 }).texture, 0);
  assert.equal(themeFrom({ ...theme, textureType: "url(file:///)" }).textureType, "grain");
  assert.equal(themeFrom({ ...theme, gradientColors: Array(500).fill(stop) }), null);
});

test("Sidebar easing matches the original Motion spring at every sample", () => {
  const context = { queueMicrotask, performance };
  runInNewContext(source("src/zen/vendor/motion.min.mjs"), context);
  const motion = context.Motion;
  const spring = motion.spring({
    keyframes: [0, 1], stiffness: 720, damping: 47, mass: 1.2,
  });
  const duration = motion.calcGeneratorDuration(spring);
  const easing = motion.generateLinearEasing(t => spring.next(t * duration).value, duration, 5);
  const css = source("src/nyro/browser.css").replace(/\s+/g, " ");
  assert.equal(css.match(/--nyro-slide: (\d+)ms;/)[1], String(duration));
  assert.equal(css.match(/--nyro-spring: ([^;]+);/)[1], easing);
});
