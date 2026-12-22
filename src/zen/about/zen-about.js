/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

import { setupAuxiliaryWindow, watchWindowTheme } from "chrome://browser/content/nyro/Windows.mjs";

// The launcher version is independent of Gecko profile compatibility.
const kNYROVersion = "0.1.2a";

class NYROAboutDialog {
  #copiedTimer;
  #firefox = Services.appinfo.platformVersion;
  #arch = Services.sysinfo.get("arch");

  constructor() {
    setupAuxiliaryWindow(window);
    watchWindowTheme(window);
    if (["x86", "x86-64"].includes(this.#arch)) {
      this.#arch = Services.appinfo.is64Bit ? "64-bit" : "32-bit";
    }
    document.l10n.setAttributes(document.getElementById("zen-about-version-text"),
      "nyro-about-version", { version: kNYROVersion, arch: this.#arch });
    document.getElementById("zen-about-firefox-version").textContent = this.#firefox;
    const update = document.getElementById("nyro-check-update");
    const updater = Services.dirsvc.get("XREExeF", Ci.nsIFile).parent.parent;
    updater.append("browser-" + Services.appinfo.appBuildID);
    updater.append("NYROUpdate.exe");
    if (Services.appinfo.OS === "WINNT" && updater.exists()) {
      document.l10n.setAttributes(update, "zen-settings-window-update-check");
      update.addEventListener("click", () => {
        const process = Cc["@mozilla.org/process/util;1"].createInstance(Ci.nsIProcess);
        process.init(updater);
        process.runAsync([], 0);
      });
    } else {
      update.disabled = true;
    }
    document.getElementById("zen-about-version").addEventListener("click", () => this.copyBuildInfo());
    document.getElementById("zen-about-escape-key").addEventListener("command", () => window.close());
    document.getElementById("zen-about-content").addEventListener("click", event => {
      const link = event.target.closest("a[href]");
      if (!link || event.button !== 0) return;
      event.preventDefault();
      window.openTrustedLinkIn(link.href, "tab");
    });
  }

  get buildInfo() {
    return [
      `NYRO ${kNYROVersion} Preview (${this.#arch})`,
      `Firefox ${this.#firefox}`,
      `Build ID ${Services.appinfo.appBuildID}`,
    ].join("\n");
  }

  copyBuildInfo() {
    Cc["@mozilla.org/widget/clipboardhelper;1"].getService(Ci.nsIClipboardHelper)
      .copyString(this.buildInfo);
    const hint = document.getElementById("zen-about-copied");
    document.l10n.setAttributes(hint, "nyro-about-copied");
    window.clearTimeout(this.#copiedTimer);
    this.#copiedTimer = window.setTimeout(() => {
      hint.removeAttribute("data-l10n-id");
      hint.textContent = "";
    }, 1500);
  }
}

window.zenAboutDialog = new NYROAboutDialog();
