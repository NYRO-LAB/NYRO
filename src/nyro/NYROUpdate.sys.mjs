// SPDX-License-Identifier: MPL-2.0
const pendingPref = "nyro.update.pending";
export const kNYROVersion = "0.2.1a";
const release = /^(\d{1,5}\.\d{1,5}\.\d{1,5})a$/;
const offerLifetimeMs = 60_000;

function updater() {
  const file = Services.dirsvc.get("XREExeF", Ci.nsIFile).parent.parent;
  file.append("browser-" + Services.appinfo.appBuildID);
  file.append("NYROUpdate.exe");
  return file;
}

function automaticChecksEnabled() {
  const { WindowsRegistry } = ChromeUtils.importESModule("resource://gre/modules/WindowsRegistry.sys.mjs");
  return WindowsRegistry.readRegKey(
    Ci.nsIWindowsRegKey.ROOT_KEY_CURRENT_USER, "Software\\NYRO\\Updates", "CheckOnStartup"
  ) === 1;
}

function stagedFile(version, token, suffix = "") {
  const local = Services.dirsvc.get("LocalAppData", Ci.nsIFile);
  for (const part of ["NYRO", "Updates", token, "NYRO-Setup-" + version + "a-win64.exe" + suffix]) {
    local.append(part);
  }
  return local;
}

async function removeStage(version, token) {
  const file = stagedFile(version, token);
  for (const path of [file.path, file.path + ".sig", file.parent.path]) {
    await IOUtils.remove(path, { ignoreAbsent: true }).catch(() => {});
  }
}

export async function readUpdateLines(pipe, receive) {
  let rest = "";
  for (;;) {
    const chunk = await pipe.readString();
    if (!chunk) break;
    const lines = (rest + chunk).split("\n");
    rest = lines.pop();
    for (const line of lines) receive(line.trim());
    if (rest.length > 256) throw new Error("Invalid updater response");
  }
  if (rest) receive(rest.trim());
}

export function updateProgress(line) {
  const parts = /^progress (\d+) (-1|\d+)$/.exec(line);
  if (!parts) throw new Error("Invalid update progress");
  const loaded = Number(parts[1]);
  const total = Number(parts[2]);
  if (loaded > 536870912 || total > 536870912 || (total >= 0 && loaded > total)) {
    throw new Error("Invalid download size");
  }
  return { loaded, total };
}

export async function updateNoticeLabels() {
  const l10n = new Localization(["browser/appMenuNotifications.ftl", "browser/zen-about.ftl",
    "toolkit/global/notification.ftl"]);
  const [available, about, close] = await l10n.formatMessages([
    { id: "appmenu-update-available2" }, { id: "nyro-about-title" }, { id: "notification-close-button" },
  ]);
  return {
    title: available?.attributes?.find(attr => attr.name === "label")?.value ?? "Update available",
    about: about?.value ?? "About NYRO",
    close: close?.attributes?.find(attr => attr.name === "aria-label")?.value ?? "Close",
  };
}

export function showUpdateNotice(win, { title, version, about, close }, onDismiss) {
  const doc = win.document;
  const create = tag => doc.createElementNS("http://www.w3.org/1999/xhtml", tag);
  const notice = create("div");
  notice.id = "nyro-update-notice";
  notice.setAttribute("role", "status");
  const open = create("button");
  open.id = "nyro-update-open";
  open.title = about;
  open.setAttribute("aria-label", [title, version, about].join(" · "));
  const heading = create("strong");
  heading.textContent = title;
  const detail = create("span");
  detail.textContent = version;
  open.append(heading, detail);
  const cancel = create("button");
  cancel.id = "nyro-update-close";
  cancel.title = close;
  cancel.setAttribute("aria-label", close);
  notice.append(open, cancel);

  const events = new win.AbortController();
  const { signal } = events;
  let timer;
  function dismiss() {
    if (signal.aborted) return;
    events.abort();
    win.clearTimeout(timer);
    notice.remove();
    onDismiss?.();
  }
  function pause() {
    win.clearTimeout(timer);
  }
  function schedule() {
    pause();
    if (!signal.aborted && !doc.hidden && !doc.fullscreenElement && doc.hasFocus() &&
        !notice.matches(":hover, :focus-within") && !doc.documentElement.hasAttribute("customizing")) {
      timer = win.setTimeout(dismiss, 15_000);
    }
  }
  open.addEventListener("click", () => {
    dismiss();
    win.openAboutDialog();
  }, { signal });
  cancel.addEventListener("click", dismiss, { signal });
  notice.addEventListener("keydown", event => {
    if (event.key === "Escape") {
      event.stopPropagation();
      dismiss();
    }
  }, { signal });
  notice.addEventListener("pointerenter", pause, { signal });
  notice.addEventListener("pointerleave", schedule, { signal });
  notice.addEventListener("focusin", pause, { signal });
  notice.addEventListener("focusout", () => win.queueMicrotask(schedule), { signal });
  win.addEventListener("unload", dismiss, { signal });
  win.addEventListener("activate", schedule, { signal });
  win.addEventListener("deactivate", pause, { signal });
  win.addEventListener("beforecustomization", pause, { signal });
  win.addEventListener("aftercustomization", schedule, { signal });
  doc.addEventListener("visibilitychange", schedule, { signal });
  doc.addEventListener("fullscreenchange", schedule, { signal });
  doc.documentElement.append(notice);
  schedule();
  return dismiss;
}

class UpdateController {
  #listeners = new Set();
  #job;
  #staged;
  #checkedAt = 0;
  #current = kNYROVersion.slice(0, -1);
  #initialized = false;
  #started = false;
  #dismissNotice;
  state = { phase: "idle" };

  get supported() {
    return Services.appinfo.OS === "WINNT" && updater().exists();
  }

  #initialize() {
    if (!this.#initialized) {
      this.#initialized = true;
      this.#restore();
    }
  }

  async onStartup(win, notify = showUpdateNotice) {
    if (this.#started || win.closed || win.PrivateBrowsingUtils.isWindowPrivate(win) || !this.supported) return;
    this.#started = true;
    this.#initialize();
    if (["idle", "ready"].includes(this.state.phase) && automaticChecksEnabled()) {
      await this.check();
      if (this.state.phase === "failed") this.#set("idle");
    }
    if (!["available", "ready"].includes(this.state.phase) || this.#listeners.size) return;
    const labels = await updateNoticeLabels();
    const target = Services.wm.getMostRecentWindow("navigator:browser");
    if (!target || target.closed || target.PrivateBrowsingUtils.isWindowPrivate(target) ||
        this.#listeners.size || !["available", "ready"].includes(this.state.phase)) return;
    this.#dismissNotice = notify(target, { ...labels, version: "NYRO " + this.state.version + "a" },
      () => { this.#dismissNotice = null; });
  }

  async onSettingsOpen(win) {
    if (!win?.PrivateBrowsingUtils || win.closed || win.PrivateBrowsingUtils.isWindowPrivate(win) ||
        Services.env.get("NYRO_REGISTERED") !== "1" || !this.supported ||
        !automaticChecksEnabled()) return;
    await this.check();
  }

  subscribe(render) {
    this.#dismissNotice?.();
    this.#initialize();
    this.#listeners.add(render);
    render(this.state);
    return () => this.#listeners.delete(render);
  }

  #restore() {
    const saved = Services.prefs.getStringPref(pendingPref, "");
    if (!saved) return;
    const [version, token, extra] = saved.split("/");
    if (Services.env.get("NYRO_REGISTERED") === "1" &&
        extra === undefined && release.test(version + "a") && /^[a-f0-9]{32}$/.test(token) &&
        Services.vc.compare(version, this.#current) > 0 &&
        stagedFile(version, token).exists() && stagedFile(version, token, ".sig").exists()) {
      this.#staged = { version, token };
      this.#set("ready", { version });
    } else {
      Services.prefs.clearUserPref(pendingPref);
    }
  }

  #set(phase, details = {}) {
    this.state = { phase, ...details };
    for (const render of this.#listeners) render(this.state);
  }

  async #run(args, receive) {
    const { Subprocess } = ChromeUtils.importESModule("resource://gre/modules/Subprocess.sys.mjs");
    const job = this.#job = {};
    try {
      // Windows GUI launches need both handles for the helper's console output.
      const child = await Subprocess.call({ command: updater().path, arguments: args, stderr: "pipe" });
      job.child = child;
      if (job.cancelled) await child.kill();
      await Promise.all([
        readUpdateLines(child.stdout, line => {
          if (!job.cancelled) receive(line);
        }),
        readUpdateLines(child.stderr, () => {}),
      ]);
      const { exitCode } = await child.wait();
      if (exitCode !== 0 || job.cancelled) throw new Error("Updater interrupted");
    } catch (error) {
      await job.child?.kill().catch(() => {});
      if (job.cancelled) return false;
      throw error;
    } finally {
      this.#job = null;
    }
    return true;
  }

  async check() {
    this.#initialize();
    if (!["idle", "failed", "current", "available", "ready"].includes(this.state.phase)) return false;
    this.#started = true;
    this.#set("checking");
    try {
      let tag;
      await this.#run(["--check"], line => { tag = line; });
      const version = release.exec(tag)?.[1];
      if (!version) throw new Error("Missing release");
      this.#checkedAt = Date.now();
      if (this.#staged && Services.vc.compare(version, this.#staged.version) <= 0) {
        this.#set("ready", { version: this.#staged.version });
      } else if (Services.vc.compare(version, this.#current) > 0) {
        this.#set("available", { version });
      } else {
        this.#set("current");
      }
      return true;
    } catch {
      if (this.#staged) this.#set("ready", { version: this.#staged.version });
      else this.#set("failed");
      return false;
    }
  }

  async download() {
    if (this.state.phase !== "available") return;
    const age = Date.now() - this.#checkedAt;
    if (age < 0 || age >= offerLifetimeMs) {
      if (!await this.check() || this.state.phase !== "available") return;
    }
    const { version } = this.state;
    const token = Services.uuid.generateUUID().toString().replace(/[{}-]/g, "");
    this.#set("downloading", { version, loaded: 0, total: -1 });
    try {
      let ready = false;
      const complete = await this.#run(["--stage", version, token], line => {
        if (line === "verifying") this.#set("verifying", { version });
        else if (line === "ready") ready = true;
        else this.#set("downloading", { version, ...updateProgress(line) });
      });
      if (complete && ready) {
        const previous = this.#staged;
        Services.prefs.setStringPref(pendingPref, version + "/" + token);
        this.#staged = { version, token };
        this.#set("ready", { version });
        if (previous) await removeStage(previous.version, previous.token).catch(() => {});
        return;
      }
      this.#set(complete ? "failed" : "available", { version });
    } catch {
      this.#set("failed", { version });
    }
    await removeStage(version, token);
  }

  cancel() {
    if (this.state.phase !== "downloading" || !this.#job) return;
    this.#job.cancelled = true;
    this.#job.child?.kill().catch(() => {});
  }

  restart() {
    if (this.state.phase !== "ready" || Services.env.get("NYRO_REGISTERED") !== "1") return;
    const { version } = this.state;
    const cancel = Cc["@mozilla.org/supports-PRBool;1"].createInstance(Ci.nsISupportsPRBool);
    Services.obs.notifyObservers(cancel, "quit-application-requested", "restart");
    if (cancel.data) return;
    const process = Cc["@mozilla.org/process/util;1"].createInstance(Ci.nsIProcess);
    process.init(updater());
    const args = ["--apply", version, this.#staged.token, String(Services.appinfo.processID)];
    let started = false;
    const granted = () => {
      started = true;
      Services.obs.removeObserver(granted, "quit-application-granted");
      Services.prefs.setBoolPref("browser.sessionstore.resume_session_once", true);
      process.runAsync(args, args.length);
    };
    this.#set("restarting", { version });
    Services.obs.addObserver(granted, "quit-application-granted");
    try {
      // The helper relaunches the new launcher after the old engine exits.
      Services.startup.quit(Ci.nsIAppStartup.eAttemptQuit);
    } finally {
      if (!started) {
        Services.obs.removeObserver(granted, "quit-application-granted");
        this.#set("ready", { version });
      }
    }
  }
}

export const NYROUpdate = new UpdateController();
