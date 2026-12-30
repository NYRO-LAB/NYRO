// SPDX-License-Identifier: MPL-2.0
import { chooseSource, openImport, profileLabel, profileService } from "./NYROImport.mjs";

// Install defaults override Default=1. Absolute paths require the folder picker.
export function parseProfileIndex(text, install) {
  const sections = new Map();
  let section;
  for (const raw of text.replace(/^\uFEFF/, "").split(/\r?\n/)) {
    const header = /^\[([^\]]+)\]$/.exec(raw.trim());
    if (header) {
      section = new Map();
      sections.set(header[1], section);
    } else if (section && raw.includes("=")) {
      const i = raw.indexOf("=");
      section.set(raw.slice(0, i).trim(), raw.slice(i + 1).trim());
    }
  }
  const normalized = value => value?.replaceAll("\\", "/").toLowerCase();
  const installs = [...sections].filter(([key]) => /^Install[\da-f]+$/i.test(key));
  const active = installs.find(([key]) => key.toLowerCase() === "install" + String(install).toLowerCase());
  const preferred = normalized((active?.[1] ??
    (installs.length === 1 ? installs[0][1] : null))?.get("Default"));
  const result = [];
  for (const [key, values] of sections) {
    if (!/^Profile\d+$/.test(key) || values.get("IsRelative") !== "1") {
      continue;
    }
    const path = values.get("Path")?.replaceAll("\\", "/");
    const match = /^Profiles\/([^/\\:*?"<>|\x00-\x1f]+)$/i.exec(path);
    if (!match || /[. ]$/.test(match[1])) {
      continue;
    }
    result.push({
      folder: match[1],
      name: values.get("Name") || match[1],
      preferred: preferred ? normalized(path) === preferred : values.get("Default") === "1",
    });
  }
  const seen = new Set();
  return result.sort((a, b) => Number(b.preferred) - Number(a.preferred)).filter(({ folder }) => {
    const key = normalized(folder);
    if (seen.has(key)) return false;
    seen.add(key);
    return true;
  });
}

const element = id => document.getElementById("nyro-" + id);
const translate = (node, id, args) =>
  document.l10n.setAttributes(node, "nyro-" + id, args);

function append(parent, tag, className, label) {
  const node = document.createElementNS("http://www.w3.org/1999/xhtml", tag);
  node.className = className;
  if (label) translate(node, label);
  parent.appendChild(node);
  return node;
}

export class Profiles {
  #folders = [];
  #initialized = false;
  #service = profileService();

  constructor(settings) {
    this.settings = settings;
    for (const action of ["export-settings", "import-settings", "backup-undo"]) {
      element(action).addEventListener("click", async event => {
        if (!event.isTrusted) return;
        try {
          await this.transfer(action);
        } catch {
          if (!window.closed) translate(element("backup-status"), "backup-error");
        }
      });
    }
  }

  async transfer(action, picker) {
    const { transferSettings } = await import("./SettingsTransfer.mjs");
    if (!window.closed) await transferSettings(action, picker);
  }

  onPaneShown(pane) {
    if (pane !== "nyro" || document.documentElement.hasAttribute("data-filtering")) {
      return;
    }
    this.renderLocal();
    if (this.#initialized) {
      return;
    }
    this.#initialized = true;
    this.#action(element("new-profile"), () => this.controller.createProfileWizard());
    this.#action(element("restart"), () => this.controller.restart(false), false);
    const safe = element("restart-safe");
    safe.hidden = Services.policies?.isAllowed("safeMode") === false;
    if (!safe.hidden) this.#action(safe, () => this.controller.restart(true), false);
    element("choose").addEventListener("click", async () => {
      const folder = await chooseSource();
      if (folder && !window.closed) {
        this.addFolder(folder, folder.leafName, true);
      }
    });
    element("password-manager").addEventListener("click", event => {
      if (!event.isTrusted) return;
      const win = Services.wm.getMostRecentWindow("navigator:browser");
      const { LoginHelper } = ChromeUtils.importESModule("resource://gre/modules/LoginHelper.sys.mjs");
      LoginHelper.openPasswordManager(win);
      win.focus();
    });
    element("data").addEventListener("click", () => openImport(this.source));
    element("source-list").addEventListener("command", () => this.#clearResult());
    this.discover().catch(() => this.#noSource());
  }

  #clearResult() {
    const result = element("result");
    result.removeAttribute("data-l10n-id");
    result.textContent = "";
  }

  #noSource() {
    if (!window.closed && !this.#folders.length) translate(element("result"), "no-source");
  }

  get source() {
    return this.#folders[element("source-list").selectedIndex];
  }

  async discover() {
    if (Services.appinfo.OS !== "WINNT") {
      return;
    }
    const base = Services.dirsvc.get("AppData", Ci.nsIFile);
    base.append("zen");
    const ini = base.clone();
    ini.append("profiles.ini");
    if (base.isSymlink() || !ini.exists() || ini.isSymlink()) {
      return this.#noSource();
    }
    const install = Cc["@mozilla.org/windows-taskbar;1"].getService(
      Ci.nsIWinTaskbar
    ).defaultGroupId;
    const profiles = parseProfileIndex(await IOUtils.readUTF8(ini.path), install);
    const label = await document.l10n.formatValue("nyro-standard");
    base.append("Profiles");
    if (window.closed || base.isSymlink()) {
      return this.#noSource();
    }
    for (const {folder, name, preferred} of profiles) {
      const dir = base.clone();
      try {
        dir.append(folder);
        if (!dir.exists() || dir.isSymlink() || !dir.isDirectory()) continue;
      } catch {
        // Skip inaccessible entries.
        continue;
      }
      this.addFolder(dir, preferred ? name + " · " + label : name);
    }
    if (!this.#folders.length) this.#noSource();
  }

  addFolder(dir, name, select = false) {
    const list = element("source-list");
    let index = this.#folders.findIndex(item => item.equals(dir));
    if (index < 0) {
      index = this.#folders.push(dir) - 1;
      list.appendItem(name, String(index)).setAttribute("tooltiptext", dir.path);
    }
    if (select || list.selectedIndex < 0 || !index) {
      list.selectedIndex = index;
      element("data").disabled = false;
      this.#clearResult();
    }
  }

  // Use Gecko’s profile prompts and removal checks.
  #controller;
  get controller() {
    if (!this.#controller) {
      const scope = { window, document, ChromeUtils, Services, Cc, Ci, Cr };
      Services.scriptloader.loadSubScript("chrome://global/content/aboutProfiles.js", scope);
      Object.defineProperty(scope, "ProfileService", { value: this.#service });
      scope.rebuildProfileList = () => {
        if (!window.closed) this.renderLocal();
      };
      this.#controller = scope;
    }
    return this.#controller;
  }

  #action(button, run, mutating = true) {
    button.addEventListener("click", async event => {
      if (!event.isTrusted || button.disabled) return;
      button.disabled = true;
      const status = element("profile-status");
      status.removeAttribute("data-l10n-id");
      status.textContent = "";
      try {
        if (mutating && this.#service.isListOutdated) {
          translate(status, "profile-conflict");
          return;
        }
        await run();
      } catch (error) {
        translate(status, "profile-error");
        console.error("NYRO profile action failed", error);
      } finally {
        button.disabled = false;
      }
    });
  }

  #canUse(profile) {
    if (profile.rootDir.equals(Services.dirsvc.get("ProfD", Ci.nsIFile))) return false;
    try {
      const lock = profile.lock({});
      lock.unlock();
      return true;
    } catch (error) {
      return error.result === Cr.NS_ERROR_FILE_NOT_FOUND || error.result === Cr.NS_ERROR_FILE_NOT_DIRECTORY;
    }
  }

  async #details(box, profile, active) {
    const actions = append(box, "div", "nyro-profile-actions");
    const action = (label, run) => {
      const button = append(actions, "button", "zen-settings-button", label);
      this.#action(button, run);
      return button;
    };
    action("rename", () => this.controller.renameProfile(profile));
    const folder = (dir, label) => {
      const line = append(box, "div", "nyro-path");
      append(line, "span", "nyro-path-label", label);
      const path = append(line, "span", "nyro-path-value");
      path.dir = "ltr";
      path.textContent = dir.path;
      if (dir.exists()) {
        const open = append(line, "button", "zen-settings-button nyro-open-folder", "folder-open");
        this.#action(open, () => dir.reveal(), false);
      }
    };
    folder(profile.rootDir, "folder-profile");
    if (profile.localDir && !profile.localDir.equals(profile.rootDir)) folder(profile.localDir, "folder-cache");
    if (active) return;
    if (!this.#canUse(profile)) {
      append(actions, "span", "zen-settings-note", "profile-in-use");
      return;
    }
    if (profile.rootDir.exists()) {
      action("launch", () => {
        if (!this.#canUse(profile)) throw new Error("Profile already in use");
        this.controller.openProfile(profile);
      });
    }
    const { canDeleteProfile } = ChromeUtils.importESModule(
      "moz-src:///toolkit/profile/ProfilesDatastoreService.sys.mjs"
    );
    if (await canDeleteProfile(profile)) {
      action("remove", () => {
        if (!this.#canUse(profile)) throw new Error("Profile already in use");
        return this.controller.removeProfile(profile);
      }).classList.add("nyro-remove-profile");
    } else {
      append(actions, "span", "zen-settings-note", "profile-protected");
    }
  }

  renderLocal() {
    const list = element("profile-list");
    const current = Services.dirsvc.get("ProfD", Ci.nsIFile);
    const preferred = this.#service.defaultProfile;
    const profiles = Array.from(this.#service.profiles);
    const rank = profile => current.equals(profile.rootDir) ? 0 : profile === preferred ? 1 : 2;
    profiles.sort((a, b) => rank(a) - rank(b));
    list.replaceChildren();
    for (const [index, profile] of profiles.entries()) {
      const active = current.equals(profile.rootDir);
      const isDefault = profile === preferred;
      const label = profileLabel(profile, preferred);
      const row = append(list, "div", "zen-settings-row nyro-profile");
      row.toggleAttribute("data-active", active);
      const head = append(row, "div", "nyro-profile-head");
      const summary = append(head, "button", "nyro-profile-summary");
      const avatar = append(summary, "span", "nyro-profile-avatar");
      avatar.setAttribute("aria-hidden", "true");
      if (!active) avatar.textContent = Array.from(label.trim())[0]?.toLocaleUpperCase() ?? "";
      const name = append(summary, "strong", "nyro-profile-name");
      name.textContent = label;
      name.title = profile.name;
      name.dir = "auto";
      if (isDefault) append(summary, "span", "nyro-profile-default", "standard");
      if (active) append(head, "span", "nyro-profile-active", "current");
      if (!isDefault) {
        const use = append(head, "button", "zen-settings-button nyro-default-action", "switch");
        this.#action(use, () => {
          this.#service.defaultProfile = profile;
          this.#service.flush();
          this.renderLocal();
          translate(element("profile-status"), "switched", { name: profileLabel(profile, profile) });
        });
      }
      const expander = append(head, "button", "nyro-profile-expand");
      const details = append(row, "div", "nyro-profile-details");
      details.id = "nyro-details-" + index;
      details.hidden = true;
      translate(expander, "profile-details", { name: label });
      for (const control of [summary, expander]) {
        control.setAttribute("aria-expanded", "false");
        control.setAttribute("aria-controls", details.id);
        control.addEventListener("click", () => {
          details.hidden = !details.hidden;
          for (const trigger of [summary, expander]) trigger.setAttribute("aria-expanded", String(!details.hidden));
          if (!details.hidden && !details.childElementCount) {
            this.#details(details, profile, active).catch(error => {
              translate(element("profile-status"), "profile-error");
              console.error(error);
            });
          }
        });
      }
    }
  }
}
