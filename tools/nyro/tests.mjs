// SPDX-License-Identifier: MPL-2.0
import assert from "node:assert/strict";
import { getEventListeners } from "node:events";
import { readFileSync } from "node:fs";
import test from "node:test";
import { runInNewContext } from "node:vm";
import { layoutFrom, mergeSidebar, profileLabel, sidebarFrom, themeFrom } from "../../src/nyro/NYROImport.mjs";
import { parseProfileIndex } from "../../src/nyro/Profiles.mjs";
import {
  applySettings, decodeSettings, encodeSettings, localPath, maxBackupBytes, planSettings,
  preferenceCatalog, validHome,
} from "../../src/nyro/SettingsBackup.mjs";
import { kNYROVersion, readUpdateLines, updateProgress } from "../../src/nyro/NYROUpdate.sys.mjs";
import { estimateTabMemory, formatTabMemory } from "../../src/nyro/TabMemory.mjs";
import { watchNewTabPreload } from "../../src/nyro/Windows.mjs";

globalThis.JSWindowActorChild ??= class {};
globalThis.JSWindowActorParent ??= class {};
globalThis.ChromeUtils = { defineESModuleGetters: target => Object.assign(target, { setTimeout, clearTimeout }) };
const { watchedVideo } = await import("../../src/nyro/NYRODislikes.sys.mjs");
const { NYRODislikesChild, countSheet, formatCount } =
  await import("../../src/nyro/NYRODislikesChild.sys.mjs");
const { NYRODislikesParent, VoteStore, readCount } =
  await import("../../src/nyro/NYRODislikesParent.sys.mjs");

delete globalThis.ChromeUtils;
delete globalThis.JSWindowActorParent;
delete globalThis.JSWindowActorChild;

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

function memoryProcess(childID, bytes) {
  return {
    childID, canSend: true, reads: 0,
    getActor(name) {
      assert.equal(name, "NYROTabMemory");
      return { sendQuery: async query => {
        assert.equal(query, "NYROTabMemory:Read");
        this.reads++;
        return bytes;
      } };
    },
  };
}
const frame = (domProcess, ...children) => ({ currentWindowGlobal: { domProcess }, children });
const memoryTab = browsingContext => ({
  linkedPanel: "panel", linkedBrowser: { browsingContext }, hasAttribute: () => false,
});

test("A shared process contributes only its weighted share to each tab across windows and spaces", async () => {
  const web = memoryProcess(1, 500);
  const embedded = memoryProcess(2, 180);
  const unrelated = memoryProcess(3, 1000);
  const first = memoryTab(frame(web, frame(web), frame(embedded)));
  const second = memoryTab(frame(web));
  const third = memoryTab(frame(embedded));
  const windows = [
    { gBrowser: { tabs: [first, memoryTab(frame(unrelated))] } },
    { gZenWorkspaces: { allStoredTabs: [second, third] }, gBrowser: { tabs: [second] } },
    { closed: true, gBrowser: { tabs: [memoryTab(frame(web))] } },
  ];
  assert.equal(await estimateTabMemory(first, windows), 360);
  assert.equal(await estimateTabMemory(second, windows), 200);
  assert.equal(await estimateTabMemory(third, windows), 120);
  assert.deepEqual([web.reads, embedded.reads, unrelated.reads], [1, 1, 0]);
});

test("Revisiting a tab reuses the process sample for five seconds and refreshes on demand", async t => {
  let now = 0;
  t.mock.method(Date, "now", () => now);
  const process = memoryProcess(1, 200);
  const tab = memoryTab(frame(process));
  await Promise.all([estimateTabMemory(tab, []), estimateTabMemory(tab, [])]);
  now += 4999;
  assert.equal(await estimateTabMemory(tab, []), 200);
  assert.equal(process.reads, 1);
  now++;
  await estimateTabMemory(tab, []);
  assert.equal(process.reads, 2);
});

test("Measuring memory never restores sleeping tabs or charges browser processes", async () => {
  const sleeping = {
    linkedPanel: "panel", hasAttribute: name => name === "pending",
    get linkedBrowser() { assert.fail("restored a sleeping tab"); },
  };
  const browser = memoryProcess(0, 100);
  const exited = { ...memoryProcess(5, 800), canSend: false };
  const web = memoryTab(frame(memoryProcess(3, 250)));
  for (const tab of [sleeping, { ...web, closing: true }, { ...web, linkedPanel: null },
    memoryTab(frame(browser)), memoryTab(frame(exited))]) {
    assert.equal(await estimateTabMemory(tab, []), null);
  }
  assert.equal(await estimateTabMemory(web, [{ gBrowser: { tabs: [sleeping] } }]), 250);
  assert.equal(browser.reads, 0);
  for (const invalid of [-1, 0, null, NaN, "100", 3.14]) {
    assert.equal(await estimateTabMemory(memoryTab(frame(memoryProcess(1, invalid))), []), null);
  }
});

test("A busy or disappearing process cannot block the tooltip or leave a partial tab total", async t => {
  const web = memoryProcess(1, 200);
  const gone = memoryProcess(2, Promise.reject(new Error("closed")));
  const busy = memoryProcess(3, new Promise(() => {}));
  assert.equal(await estimateTabMemory(memoryTab(frame(web, frame(gone))), []), null);
  let deadline;
  t.mock.method(globalThis, "setTimeout", callback => { deadline = callback; });
  const reading = estimateTabMemory(memoryTab(frame(busy)), []);
  deadline();
  assert.equal(await reading, null);
});

test("Tab memory uses localized approximate MB and GB and never implies zero for unknown data", () => {
  assert.equal(formatTabMemory(null, "en-US"), "—");
  assert.match(formatTabMemory(123, "en-US"), /^< 1\s*MB$/);
  assert.match(formatTabMemory(96 * 1048576, "en-US"), /^≈ 96\s*MB$/);
  assert.match(formatTabMemory(1536 * 1048576, "de"), /^≈ 1,5\s*GB$/);
});

const nextMajor = Number.parseInt(kNYROVersion, 10) + 1;
const futureVersion = (minor, patch = 0) => [nextMajor, minor, patch].join(".");

function updateFixture(t, pending = "") {
  const requests = [];
  const notifications = [];
  const removed = [];
  const fixture = { requests, notifications, removed, pending, startup: 0, latest: futureVersion(12) + "a", signature: true };
  const win = {
    PrivateBrowsingUtils: { isWindowPrivate: target => !!target.private },
  };
  fixture.notify = (target, message, dismiss) => {
    assert.equal(target, win);
    notifications.push(message);
    return () => { fixture.dismissed = true; dismiss(); };
  };
  const compare = new Intl.Collator("en", { numeric: true }).compare;
  const mock = {
    Services: {
      appinfo: { OS: "WINNT" },
      dirsvc: { get: () => ({
        path: "LocalAppData", append(name) { this.path += "/" + name; },
        exists() { return !(fixture.missingSignature && this.path.endsWith(".sig")); },
        parent: { path: "stage", parent: { append() {}, exists: () => true } },
      }) },
      wm: { getMostRecentWindow: () => win },
      prefs: {
        getStringPref: () => fixture.pending,
        setStringPref: (_, value) => { fixture.pending = value; },
        clearUserPref: () => { fixture.pending = ""; },
      },
      vc: { compare },
      env: { get: () => "1" },
      uuid: { generateUUID: () => "b".repeat(32) },
    },
    IOUtils: { async remove(path) { removed.push(path); } },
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
          return fixture.startup;
        } },
      } : ({ Subprocess: { call(options) {
        requests.push(options.arguments);
        assert.equal(options.stderr, "pipe");
        const checking = options.arguments[0] === "--check";
        const ok = checking ? !!fixture.latest : fixture.signature;
        const output = checking ? [fixture.latest, ""] :
          ["progress 42 42\r\nverifying\r\n", ok ? "ready\r\n" : "", ""];
        const errors = ["diagnostic\r\n", ""];
        return {
          stdout: { readString: () => output.shift() },
          stderr: { readString: () => errors.shift() },
          async kill() { fixture.cancelled = true; },
          wait() {
            assert.equal(errors.length, 0);
            return { exitCode: ok ? 0 : 1 };
          },
        };
      } } }),
    },
  };
  Object.assign(globalThis, mock);
  t.after(() => { for (const key of Object.keys(mock)) delete globalThis[key]; });
  return Object.assign(fixture, { win });
}

test("Startup checks once across windows, skips private windows and waits for download consent", async t => {
  const { NYROUpdate } = await import("../../src/nyro/NYROUpdate.sys.mjs?startup-test");
  const fixture = updateFixture(t);
  const { win, requests, notifications } = fixture;
  await NYROUpdate.onStartup({ ...win, private: true }, fixture.notify);
  assert.equal(requests.length, 0);
  const { NYROUpdate: optedOut } = await import("../../src/nyro/NYROUpdate.sys.mjs?manual-only");
  await optedOut.onStartup(win, fixture.notify);
  assert.equal(requests.length, 0);
  fixture.startup = 1;
  await Promise.all([NYROUpdate.onStartup(win, fixture.notify), NYROUpdate.onStartup(win, fixture.notify)]);
  await NYROUpdate.onStartup(win, fixture.notify);
  assert.deepEqual(requests, [["--check"]]);
  assert.equal(notifications.length, 1);
  assert.equal(notifications[0].title, "Update available");
  assert.equal(notifications[0].version, "NYRO " + fixture.latest);
  NYROUpdate.subscribe(() => {})();
  assert.equal(fixture.dismissed, true);
  assert.equal(NYROUpdate.state.phase, "available");
  await optedOut.check();
  assert.deepEqual(requests, [["--check"], ["--check"]]);
});

test("Opening Settings checks once, shares a running check and never starts a download", async t => {
  const { NYROUpdate: client } = await import("../../src/nyro/NYROUpdate.sys.mjs?settings");
  const fixture = updateFixture(t);
  const { win, requests } = fixture;
  await client.onSettingsOpen(win);
  fixture.startup = 1;
  await client.onSettingsOpen(null);
  await client.onSettingsOpen({ ...win, closed: true });
  await client.onSettingsOpen({ ...win, private: true });
  Services.env.get = () => "0";
  await client.onSettingsOpen(win);
  assert.deepEqual(requests, []);
  Services.env.get = () => "1";
  const phases = [];
  const unsubscribe = client.subscribe(({ phase }) => phases.push(phase));
  await Promise.all([client.onStartup(win, fixture.notify), client.onSettingsOpen(win)]);
  assert.deepEqual(requests, [["--check"]]);
  assert.deepEqual(fixture.notifications, []);
  assert.equal(client.state.version + "a", fixture.latest);
  fixture.latest = kNYROVersion;
  await client.onSettingsOpen(win);
  assert.deepEqual(requests, [["--check"], ["--check"]]);
  assert.deepEqual(phases, ["idle", "checking", "available", "checking", "current"]);
  unsubscribe();
  await client.onSettingsOpen(win);
  assert.equal(phases.at(-1), "current");
  assert.equal(phases.length, 5);
});

test("A long-running client downloads only the latest full release after multiple updates", async t => {
  const { NYROUpdate: client } = await import("../../src/nyro/NYROUpdate.sys.mjs?stale-offer");
  const fixture = updateFixture(t);
  let now = 0;
  t.mock.method(Date, "now", () => now);
  fixture.latest = futureVersion(2, 1) + "a";
  await client.check();
  assert.equal(client.state.version, futureVersion(2, 1));
  now += 3600000;
  fixture.latest = futureVersion(10) + "a";
  await Promise.all([client.download(), client.download()]);
  assert.deepEqual(fixture.requests, [["--check"], ["--check"], ["--stage", futureVersion(10), "b".repeat(32)]]);
  assert.deepEqual(client.state, { phase: "ready", version: futureVersion(10) });
});

test("Staged updates can be superseded without losing a verified package on failure", async t => {
  const { NYROUpdate: client } = await import("../../src/nyro/NYROUpdate.sys.mjs?superseded");
  const saved = futureVersion(2, 1) + "/" + "a".repeat(32);
  const fixture = updateFixture(t, saved);
  fixture.startup = 1;
  fixture.latest = futureVersion(3) + "a";
  await client.onStartup(fixture.win, fixture.notify);
  assert.deepEqual(client.state, { phase: "available", version: futureVersion(3) });
  assert.deepEqual(fixture.requests, [["--check"]]);
  fixture.signature = false;
  await client.download();
  assert.equal(fixture.pending, saved);
  assert.ok(!fixture.removed.some(path => path.includes(futureVersion(2, 1) + "a")));
  fixture.latest = futureVersion(3, 2) + "a";
  fixture.signature = true;
  await client.check();
  await client.download();
  assert.deepEqual(client.state, { phase: "ready", version: futureVersion(3, 2) });
  assert.equal(fixture.pending, futureVersion(3, 2) + "/" + "b".repeat(32));
  assert.equal(fixture.removed.filter(path => path.includes(futureVersion(2, 1) + "a")).length, 2);
});

test("A ready update survives offline checks and manual-only mode permits refreshing it", async t => {
  const { NYROUpdate: client } = await import("../../src/nyro/NYROUpdate.sys.mjs?manual-ready");
  const fixture = updateFixture(t, futureVersion(2, 5) + "/" + "a".repeat(32));
  await client.onStartup(fixture.win, fixture.notify);
  assert.deepEqual(fixture.requests, []);
  for (const latest of ["", futureVersion(2, 5) + "a", futureVersion(2, 1) + "a"]) {
    fixture.latest = latest;
    await client.check();
    assert.deepEqual(client.state, { phase: "ready", version: futureVersion(2, 5) });
  }
  fixture.latest = futureVersion(3, 4) + "a";
  await client.check();
  assert.deepEqual(client.state, { phase: "available", version: futureVersion(3, 4) });
  assert.deepEqual(fixture.removed, []);
  assert.ok(fixture.requests.every(args => args[0] === "--check"));
});

test("Cancelling a replacement keeps the last verified installer and its signature", async t => {
  const { NYROUpdate: client } = await import("../../src/nyro/NYROUpdate.sys.mjs?cancel-update");
  const saved = futureVersion(2, 1) + "/" + "a".repeat(32);
  const fixture = updateFixture(t, saved);
  await client.check();
  const unsubscribe = client.subscribe(state => {
    if (state.phase === "downloading" && state.loaded > 0) client.cancel();
  });
  await client.download();
  unsubscribe();
  assert.equal(fixture.cancelled, true);
  assert.equal(fixture.pending, saved);
  assert.equal(client.state.phase, "available");
  assert.ok(!fixture.removed.some(path => path.includes(futureVersion(2, 1) + "a")));
});

test("An incomplete pending package cannot block a fresh direct update", async t => {
  const { NYROUpdate: client } = await import("../../src/nyro/NYROUpdate.sys.mjs?missing-proof");
  const fixture = updateFixture(t, futureVersion(2, 1) + "/" + "a".repeat(32));
  fixture.missingSignature = true;
  await client.onStartup(fixture.win, fixture.notify);
  assert.equal(client.state.phase, "idle");
  assert.equal(fixture.pending, "");
  await client.check();
  assert.deepEqual(client.state, { phase: "available", version: futureVersion(12) });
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

test("An unused Control shortcut releases its reserve after the key is up", () => {
  const { win, browser, advance, runIdle, calls } = preloadWindow();
  const key = (type, key, ctrlKey) =>
    win.dispatchEvent(Object.assign(new Event(type), { key, ctrlKey }));
  advance(30000);
  runIdle();
  for (let n = 0; n < 2; n++) {
    key("keydown", "Control", true);
    const spare = browser.preloadedBrowser;
    assert.ok(spare);
    key("keydown", "c", true);
    key("keyup", "c", true);
    key("keyup", "Control", true);
    advance(5000);
    runIdle();
    assert.equal(browser.preloadedBrowser, spare);
    key("keyup", "Control", false);
    advance(2999);
    runIdle();
    assert.equal(browser.preloadedBrowser, spare);
    advance(1);
    assert.equal(browser.preloadedBrowser, spare);
    runIdle();
    assert.equal(browser.preloadedBrowser, null);
  }
  assert.deepEqual(calls, []);
});

test("A second shortcut or a pointer over New Tab keeps the same reserve warm", () => {
  for (const pointer of [false, true]) {
    const { win, browser, advance, runIdle } = preloadWindow();
    const ctrl = down => win.dispatchEvent(Object.assign(new Event(down ? "keydown" : "keyup"),
      { key: "Control", ctrlKey: down }));
    advance(30000);
    runIdle();
    ctrl(true);
    const spare = browser.preloadedBrowser;
    assert.ok(spare);
    ctrl(false);
    advance(3000);
    if (pointer) {
      win.closest = () => ({});
      win.dispatchEvent(new Event("pointerover"));
    } else {
      ctrl(true);
    }
    runIdle();
    assert.equal(browser.preloadedBrowser, spare);
    if (!pointer) ctrl(false);
    advance(pointer ? 30000 : 3000);
    runIdle();
    assert.equal(browser.preloadedBrowser, null);
    assert.equal(getEventListeners(win, "keydown").length, 1);
    win.dispatchEvent(new Event("unload"));
    for (const name of ["keydown", "keyup", "pointerover"]) {
      assert.equal(getEventListeners(win, name).length, 0);
    }
  }
});

test("A missing keyup cannot retain an expired preloaded browser", () => {
  const { win, browser, advance, runIdle } = preloadWindow();
  advance(30000);
  runIdle();
  for (let i = 0; i < 3; i++) {
    win.dispatchEvent(Object.assign(new Event("keydown"), { key: "Control" }));
    assert.ok(browser.preloadedBrowser);
    assert.equal(getEventListeners(win, "keyup").length, 1);
    advance(30000);
    runIdle();
    assert.equal(browser.preloadedBrowser, null);
    assert.equal(getEventListeners(win, "keyup").length, 0);
  }
  win.dispatchEvent(new Event("unload"));
  assert.equal(getEventListeners(win, "keydown").length, 0);
});

test("Opening a tab cancels early release before or after Control is released", () => {
  for (const releaseFirst of [true, false]) {
    const { win, browser, advance, runIdle } = preloadWindow();
    const key = type => win.dispatchEvent(Object.assign(new Event(type), { key: "Control" }));
    advance(30000);
    runIdle();
    key("keydown");
    const prepared = browser.preloadedBrowser;
    if (releaseFirst) key("keyup");
    browser.selectedBrowser = prepared;
    const next = browser.preloadedBrowser = { ...prepared };
    browser.tabContainer.linkedPanel = "panel";
    browser.tabContainer.dispatchEvent(new Event("TabOpen"));
    if (!releaseFirst) key("keyup");
    advance(5000);
    runIdle();
    assert.equal(browser.selectedBrowser, prepared);
    assert.equal(browser.preloadedBrowser, next);
    advance(25000);
    runIdle();
    assert.equal(browser.preloadedBrowser, null);
  }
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

const reply = (data, status = 200, headers = {}) => ({
  ok: status === 200, status, headers: new Map(Object.entries(headers)), json: () => data,
});

test("Dislikes only look at watch pages and accept only complete estimates", () => {
  const page = "https://www.youtube.com/watch?v=";
  assert.equal(watchedVideo(page + "aB3-_xyz789&t=5"), "aB3-_xyz789");
  for (const bad of [undefined, page, page + "short", page + "aB3-_xyz789x", "https://www.youtube.com/shorts/aB3-_xyz789",
    "https://music.youtube.com/watch?v=aB3-_xyz789", "http://www.youtube.com/watch?v=aB3-_xyz789"]) {
    assert.equal(watchedVideo(bad), null, String(bad));
  }
  const vote = { id: "a", dislikes: 0, likes: 3, viewCount: 9, deleted: false };
  assert.equal(readCount(vote, "a"), 0);
  assert.equal(readCount({ ...vote, likes: 0, viewCount: 0 }, "a"), null, "unknown video");
  for (const bad of [null, { ...vote, id: "b" }, { ...vote, deleted: true }, { ...vote, dislikes: -1 }, { ...vote, dislikes: "7" }]) {
    assert.equal(readCount(bad, "a"), null);
  }
});

test("Dislike counts are rounded down and cannot leave the CSS string", () => {
  assert.equal(formatCount(1999, "en"), "1.9K");
  assert.equal(formatCount(7, "de"), "7");
  assert.ok(formatCount(5, "not a language"));
  const sheet = decodeURIComponent(countSheet('1"} * { display: none } \\'));
  assert.equal(sheet.match(/\{/g).length, 2);
  assert.doesNotMatch(sheet, /display/);
  assert.ok(decodeURIComponent(countSheet("1.9K")).includes('content: "\\31 \\2e \\39 \\4b "'));
});

test("Dislike requests are shared, cached, limited and stop after a 429", async () => {
  let now = 1_000_000;
  let answer = url => reply({ id: url.slice(-1), dislikes: 5, likes: 1, viewCount: 1 });
  const urls = [];
  const store = new VoteStore(async url => { urls.push(url); return answer(url); }, () => now);
  assert.deepEqual(await Promise.all([store.get("a"), store.get("a")]), [5, 5]);
  assert.equal(await store.get("a"), 5);
  assert.deepEqual(urls, ["https://returnyoutubedislikeapi.com/votes?videoId=a"]);
  now += 11 * 60_000;
  await store.get("a");
  assert.equal(urls.length, 2, "expired");
  answer = () => reply(null, 429, { "Retry-After": "120" });
  assert.equal(await store.get("b"), null);
  now += 119_000;
  assert.equal(await store.get("c"), null);
  assert.equal(urls.length, 3, "waits for Retry-After");
  now += 2_000;
  answer = () => { throw new Error("offline"); };
  assert.equal(await store.get("c"), null);
  answer = url => reply({ id: url.slice(-1), dislikes: 1 });
  assert.equal(await store.get("c"), 1, "failures are not cached");
  now += 61_000;
  urls.length = 0;
  for (let i = 0; i < 80; i++) await store.get("limit" + i);
  assert.equal(urls.length, 60);
});

function dislikePage(href) {
  const sheets = [];
  const utils = { USER_SHEET: 1,
    loadSheetUsingURIString: uri => sheets.push(uri),
    removeSheetUsingURIString: uri => sheets.splice(sheets.indexOf(uri), 1) };
  const document = { location: { href }, documentElement: { lang: "en" } };
  const queries = [];
  const child = new NYRODislikesChild();
  Object.assign(child, { document, contentWindow: { windowUtils: utils, document },
    sendQuery: (name, id) => new Promise(resolve => queries.push({ id, resolve })) });
  const settle = () => new Promise(resolve => setImmediate(resolve));
  return { child, document, queries, sheets, settle };
}

test("Quick video changes never show the previous count", async t => {
  const services = globalThis.Services;
  t.after(() => { globalThis.Services = services; });
  let enabled = true;
  globalThis.Services = { prefs: { getBoolPref: () => enabled } };
  const page = "https://www.youtube.com/watch?v=";
  const { child, document, queries, sheets, settle } = dislikePage(page + "aaaaaaaaaaa");
  child.handleEvent({ type: "DOMContentLoaded" });
  child.handleEvent({ type: "yt-navigate-finish" });
  assert.equal(queries.length, 1, "one request per video");
  child.handleEvent({ type: "yt-navigate-start" });
  document.location.href = page + "bbbbbbbbbbb";
  child.handleEvent({ type: "yt-navigate-finish" });
  queries[1].resolve(20);
  await settle();
  queries[0].resolve(10);
  await settle();
  assert.deepEqual(sheets, [countSheet("20")]);
  child.handleEvent({ type: "yt-navigate-start" });
  assert.deepEqual(sheets, [], "removed on navigation");
  document.location.href = "https://www.youtube.com/";
  child.handleEvent({ type: "yt-navigate-finish" });
  enabled = false;
  document.location.href = page + "ccccccccccc";
  child.handleEvent({ type: "yt-navigate-finish" });
  assert.equal(queries.length, 2, "home page and disabled setting");
});

test("Only the current YouTube watch tab can ask for its own video", async t => {
  const page = "https://www.youtube.com/watch?v=aaaaaaaaaaa";
  const services = globalThis.Services;
  t.after(() => { globalThis.Services = services; });
  let enabled = true;
  const sent = [];
  globalThis.Services = { prefs: { getBoolPref: () => enabled, getStringPref: () => "" } };
  t.mock.method(VoteStore.prototype, "get", id => { sent.push(id); return Promise.resolve(7); });
  const actor = new NYRODislikesParent();
  function reset() {
    actor.manager = {
      documentPrincipal: { originNoSuffix: "https://www.youtube.com" },
      documentURI: { spec: page },
    };
    actor.browsingContext = {
      usePrivateBrowsing: false, isActive: true, currentWindowGlobal: actor.manager,
      currentURI: { spec: page + "&t=25" },
    };
    actor.browsingContext.top = actor.browsingContext;
    return actor.browsingContext;
  }
  const ask = (data = "aaaaaaaaaaa", name = "NYRODislikes:Get") => actor.receiveMessage({ name, data });
  reset();
  for (const bad of [null, {}, "short", "aaaaaaaaaaa&x=1", "../aaaaaaaa", "bbbbbbbbbbb"]) {
    assert.equal(ask(bad), null);
  }
  assert.equal(ask("aaaaaaaaaaa", "Other"), null);
  for (const spec of ["https://www.youtube.com/", page + "&v=bbbbbbbbbbb", page.replace("watch", "embed"),
    page.replace("aaaaaaaaaaa", "bbbbbbbbbbb"), page.replace("www.", "music.")]) {
    reset().currentURI.spec = spec;
    assert.equal(ask(), null);
    reset().currentWindowGlobal.documentURI.spec = spec;
    assert.equal(ask(), null);
  }
  for (const invalid of [{ usePrivateBrowsing: true }, { isActive: false }, { top: {} },
    { currentWindowGlobal: {} }, { currentURI: null }]) {
    Object.assign(reset(), invalid);
    assert.equal(ask(), null);
  }
  reset().currentWindowGlobal.documentPrincipal.originNoSuffix = "https://www.youtube.com.evil.example";
  assert.equal(ask(), null);
  reset();
  enabled = false;
  assert.equal(ask(), null);
  assert.deepEqual(sent, []);
  enabled = true;
  assert.equal(await ask(), 7);
  assert.deepEqual(sent, ["aaaaaaaaaaa"]);
});

test("The UTC budget survives a restart and counts only requests, including failures", async () => {
  let now = Date.UTC(2026, 11, 26, 23, 58);
  const day = Math.floor(now / 86_400_000);
  const key = "nyro.youtube.dislikes.quota";
  const values = new Map([[key, day + ":9998"]]);
  const prefs = {
    getStringPref: (name, fallback) => values.get(name) ?? fallback,
    setStringPref: (name, value) => values.set(name, value),
  };
  let calls = 0;
  const open = () => new VoteStore(async url => {
    calls++;
    const id = new URL(url).searchParams.get("videoId");
    if (id === "b") throw new Error("offline");
    return reply({ id, dislikes: 2 });
  }, () => now, prefs);
  const store = open();
  assert.deepEqual(await Promise.all(["a", "a", "b", "c"].map(id => store.get(id))), [2, 2, null, null]);
  assert.equal(await store.get("a"), 2, "cache hits still work when exhausted");
  store.clear();
  assert.equal(await store.get("a"), null);
  assert.deepEqual([...values], [[key, day + ":10000"]]);
  const next = open();
  assert.equal(await next.get("d"), null);
  assert.equal(calls, 2);
  now += 120_000;
  assert.equal(await next.get("d"), 2);
  assert.deepEqual([...values], [[key, (day + 1) + ":1"]]);
});

test("Only the most recent 64 estimates survive and the daily budget stops at 10,000", async () => {
  let now = Date.UTC(2026, 11, 26);
  let calls = 0;
  const store = new VoteStore(async url => {
    calls++;
    return reply({ id: url.split("=")[1], dislikes: calls });
  }, () => now);
  for (let id = 0; id < 10_000; id++) {
    assert.equal(await store.get(String(id)), id + 1);
    now += 1_500;
  }
  assert.equal(await store.get("9936"), 9937);
  assert.equal(await store.get("9935"), null, "evicted entry cannot be fetched again today");
  assert.equal(await store.get("10000"), null);
  assert.equal(calls, 10_000);
});

test("An HTTP-date Retry-After survives clearing the estimates", async () => {
  let now = Date.UTC(2026, 11, 26, 12);
  const retry = new Date(now + 90_000).toUTCString();
  let calls = 0;
  const store = new VoteStore(async () => ++calls === 1
    ? reply(null, 429, { "Retry-After": retry })
    : reply({ id: "a", dislikes: 8 }), () => now);
  assert.equal(await store.get("a"), null);
  store.clear();
  now += 89_999;
  assert.equal(await store.get("a"), null);
  assert.equal(calls, 1);
  now++;
  assert.equal(await store.get("a"), 8);
});

test("Disabling cancels pending requests and a late reply cannot replace a new one", async () => {
  const queued = [];
  const store = new VoteStore((url, controller) =>
    new Promise(resolve => queued.push({ controller, resolve })));
  const old = store.get("a");
  store.clear();
  assert.ok(queued[0].controller.signal.aborted);
  const fresh = store.get("a");
  queued[0].resolve(reply({ id: "a", dislikes: 3 }));
  assert.equal(await old, null);
  assert.equal(store.get("a"), fresh);
  queued[1].resolve(reply({ id: "a", dislikes: 7 }));
  assert.equal(await fresh, 7);
  assert.equal(await store.get("a"), 7);
});

test("The displayed count clears on disable, page hide and actor teardown", async t => {
  const services = globalThis.Services;
  t.after(() => { globalThis.Services = services; });
  let enabled = true;
  globalThis.Services = { prefs: { getBoolPref: () => enabled } };
  const page = "https://www.youtube.com/watch?v=";
  const { child, document, queries, sheets, settle } = dislikePage(page + "aaaaaaaaaaa");
  const event = (type, persisted = false) => child.handleEvent({ type, persisted });
  document.hidden = true;
  event("DOMContentLoaded");
  assert.equal(queries.length, 0);
  document.hidden = false;
  event("visibilitychange");
  queries[0].resolve(20);
  await settle();
  assert.deepEqual(sheets, [countSheet("20")]);
  event("pagehide", true);
  assert.deepEqual(sheets, []);
  event("pageshow", true);
  queries[1].resolve(30);
  await settle();
  assert.deepEqual(sheets, [countSheet("30")]);
  enabled = false;
  child.didDestroy();
  assert.deepEqual(sheets, []);
});

test("Outdated replies are ignored even after A to B to A or a silent URL change", async t => {
  const services = globalThis.Services;
  t.after(() => { globalThis.Services = services; });
  let enabled = true;
  globalThis.Services = { prefs: { getBoolPref: () => enabled } };
  const page = "https://www.youtube.com/watch?v=";
  const { child, document, queries, sheets, settle } = dislikePage(page + "aaaaaaaaaaa");
  const visit = id => {
    child.handleEvent({ type: "yt-navigate-start" });
    document.location.href = page + id;
    child.handleEvent({ type: "yt-navigate-finish" });
  };
  visit("aaaaaaaaaaa");
  visit("bbbbbbbbbbb");
  visit("aaaaaaaaaaa");
  queries[2].resolve(42);
  queries[0].resolve(123);
  queries[1].resolve(21);
  await settle();
  assert.deepEqual(sheets, [countSheet("42")]);
  visit("bbbbbbbbbbb");
  document.location.href = page + "ccccccccccc";
  queries[3].resolve(3);
  await settle();
  assert.deepEqual(sheets, []);
  visit("aaaaaaaaaaa");
  enabled = false;
  queries[4].resolve(9);
  await settle();
  assert.deepEqual(sheets, []);
  enabled = true;
  visit("aaaaaaaaaaa");
  child.didDestroy();
  queries[5].resolve(55);
  await settle();
  assert.deepEqual(sheets, []);
});

test("Only portable, editable preferences enter a NYRO backup", () => {
  const values = new Map([
    ["nyro.toolbar.traffic", false], ["nyro.sidebar.behavior", "push"],
    ["nyro.tabs.showMemory", true],
    ["nyro.youtube.dislikes.budget", "1234"], ["nyro.appearance.glass", true],
    ["browser.download.dir", "private"], ["browser.startup.homepage", "https://example.org/"],
    ["browser.uiCustomization.state", "private"], ["services.sync.username", "private"],
    ["toolkit.telemetry.enabled", false], ["nyro.update.pending", "private"],
  ]);
  const prefs = {
    PREF_INVALID: 0, PREF_STRING: 32, PREF_BOOL: 128,
    getPrefType: id => !values.has(id) ? 0 : typeof values.get(id) === "boolean" ? 128 : 32,
    prefHasUserValue: () => true,
    prefIsLocked: id => id === "nyro.appearance.glass",
    getStringPref: id => values.get(id), getBoolPref: id => values.get(id),
  };
  const catalog = preferenceCatalog(prefs);
  const output = encodeSettings(planSettings(catalog).entries);
  assert.deepEqual(Object.fromEntries(decodeSettings(output)), {
    "nyro.toolbar.traffic": false, "nyro.sidebar.behavior": "push",
    "nyro.tabs.showMemory": true,
  });
  const input = decodeSettings(output);
  input.set("nyro.toolbar.traffic", true);
  input.set("nyro.appearance.glass", false);
  input.set("__proto__", "test");
  const plan = planSettings(catalog, input);
  assert.equal(plan.skipped, 2);
  assert.deepEqual(plan.entries.map(e => e.id), ["nyro.toolbar.traffic"]);
  for (const invalid of ["false", null, 0, [], {}]) {
    input.set("nyro.toolbar.traffic", invalid);
    assert.throws(() => planSettings(catalog, input));
  }
});

test("Settings files are bounded, versioned and reject unsafe locations", () => {
  for (const text of ["", "null", "[]", "{}", "{", "x".repeat(maxBackupBytes + 1),
    JSON.stringify({ format: "nyro-settings", version: 1, settings: [] }),
    JSON.stringify({ format: "nyro-settings", version: 2, settings: { lang: "en" } })]) {
    assert.throws(() => decodeSettings(text));
  }
  for (const bad of ["file:///C:/test", "javascript:void(0)", "https://user:pass@example.org",
    "about:config", "https://example.org|chrome://browser/test", "https://example.org\n"]) {
    assert.equal(validHome(bad), false, bad);
  }
  assert.ok(validHome("about:home|https://example.org/ü?q=1"));
  for (const bad of ["\\\\host\\share", "C:\\..\\dir", "C:\\file:stream", "C:\\NUL", "C:\\dir."]) {
    assert.equal(localPath(bad), false, bad);
  }
  assert.ok(localPath("D:\\Meine Dateien\\Übersicht"));
});

test("Failed imports roll back and undo protects later edits", async () => {
  const state = [1, 2];
  const entries = state.map((before, id) => ({
    id, before, value: before + 1, check: Number.isInteger, read: () => state[id],
    write: value => { state[id] = value; }, restore: () => { state[id] = before; },
  }));
  const fail = () => { throw new Error("write failed"); };
  await assert.rejects(applySettings([entries[0], { ...entries[1], write: fail }]), /write failed/);
  assert.deepEqual(state, [1, 2]);
  await applySettings(entries);
  assert.deepEqual(state, [2, 3]);
  state[1] = 4;
  await assert.rejects(applySettings(entries, true), /Settings changed/);
  assert.deepEqual(state, [2, 4]);
  state[1] = 3;
  await applySettings(entries, true);
  assert.deepEqual(state, [1, 2]);
});

test("A missing search provider is skipped without adding a provider", () => {
  const id = "search.default";
  const catalog = new Map([[id, { id, value: "local", check: v => typeof v === "string",
    available: v => v === "local" }]]);
  assert.deepEqual(planSettings(catalog, new Map([[id, "missing"]])), { entries: [], skipped: 1 });
});
