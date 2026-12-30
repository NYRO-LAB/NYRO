// SPDX-License-Identifier: MPL-2.0
const pendingPref = "nyro.update.pending";
export const kNYROVersion = "0.1.10a";
const release = /^(\d{1,5}\.\d{1,5}\.\d{1,5})a$/;

function updater() {
  const file = Services.dirsvc.get("XREExeF", Ci.nsIFile).parent.parent;
  file.append("browser-" + Services.appinfo.appBuildID);
  file.append("NYROUpdate.exe");
  return file;
}

function startupChecksEnabled() {
  const { WindowsRegistry } = ChromeUtils.importESModule("resource://gre/modules/WindowsRegistry.sys.mjs");
  return WindowsRegistry.readRegKey(
    Ci.nsIWindowsRegKey.ROOT_KEY_CURRENT_USER, "Software\\NYRO\\Updates", "CheckOnStartup"
  ) === 1;
}

function stagedFile(version, token) {
  const local = Services.dirsvc.get("LocalAppData", Ci.nsIFile);
  for (const part of ["NYRO", "Updates", token, "NYRO-Setup-" + version + "a-win64.exe"]) {
    local.append(part);
  }
  return local;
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

class UpdateController {
  #listeners = new Set();
  #job;
  #token;
  #current = kNYROVersion.slice(0, -1);
  #initialized = false;
  #started = false;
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

  async onStartup(win) {
    if (this.#started || win.closed || win.PrivateBrowsingUtils.isWindowPrivate(win) || !this.supported) return;
    this.#started = true;
    this.#initialize();
    if (this.state.phase === "idle" && startupChecksEnabled()) {
      await this.check();
      if (this.state.phase === "failed") this.#set("idle");
    }
    if (!["available", "ready"].includes(this.state.phase) || this.#listeners.size) return;
    const l10n = new Localization(["browser/appMenuNotifications.ftl", "browser/zen-about.ftl"]);
    const [available, about] = await l10n.formatMessages([
      { id: "appmenu-update-available2" }, { id: "nyro-about-title" },
    ]);
    const title = available?.attributes?.find(attr => attr.name === "label")?.value ?? "Update available";
    const target = Services.wm.getMostRecentWindow("navigator:browser");
    if (!target || target.closed || target.PrivateBrowsingUtils.isWindowPrivate(target) ||
        this.#listeners.size || !["available", "ready"].includes(this.state.phase)) return;
    target.PopupNotifications.show(target.gBrowser.selectedBrowser, "nyro-update",
      title + " · NYRO " + this.state.version + "a", null, {
        label: about.value, accessKey: "N", callback: () => target.openAboutDialog(),
      }, [], { displayURI: false, hideClose: false });
  }

  subscribe(render) {
    this.#initialize();
    this.#listeners.add(render);
    render(this.state);
    return () => this.#listeners.delete(render);
  }

  #restore() {
    const saved = Services.prefs.getStringPref(pendingPref, "");
    if (!saved) return;
    const [version, token] = saved.split("/");
    if (Services.env.get("NYRO_REGISTERED") === "1" &&
        release.test(version + "a") && /^[a-f0-9]{32}$/.test(token) &&
        Services.vc.compare(version, this.#current) > 0 && stagedFile(version, token).exists()) {
      this.#token = token;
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
    if (!["idle", "failed", "current"].includes(this.state.phase)) return;
    this.#started = true;
    this.#set("checking");
    try {
      let tag;
      await this.#run(["--check"], line => { tag = line; });
      const version = release.exec(tag)?.[1];
      if (!version) throw new Error("Missing release");
      if (Services.vc.compare(version, this.#current) > 0) {
        this.#set("available", { version });
      } else {
        this.#set("current");
      }
    } catch {
      this.#set("failed");
    }
  }

  async download() {
    if (this.state.phase !== "available") return;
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
        this.#token = token;
        Services.prefs.setStringPref(pendingPref, version + "/" + token);
        this.#set("ready", { version });
        return;
      }
      this.#set(complete ? "failed" : "available", { version });
    } catch {
      this.#set("failed", { version });
    }
    const file = stagedFile(version, token);
    for (const path of [file.path, file.path + ".sig", file.parent.path]) {
      await IOUtils.remove(path, { ignoreAbsent: true }).catch(() => {});
    }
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
    const args = ["--apply", version, this.#token, String(Services.appinfo.processID)];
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
