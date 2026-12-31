/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

import { setupAuxiliaryWindow, watchWindowTheme } from "chrome://browser/content/nyro/Windows.mjs";

const { NYROUpdate, kNYROVersion } = ChromeUtils.importESModule("resource:///modules/NYROUpdate.sys.mjs");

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
    if (NYROUpdate.supported) {
      const refresh = document.getElementById("nyro-refresh-update");
      document.l10n.formatValue("zen-settings-window-update-check").then(label => {
        refresh.title = label;
        refresh.setAttribute("aria-label", label);
      });
      refresh.addEventListener("click", () => NYROUpdate.check());
      const unsubscribe = NYROUpdate.subscribe(state => this.renderUpdate(state));
      window.addEventListener("unload", unsubscribe, { once: true });
      update.addEventListener("click", () => {
        switch (NYROUpdate.state.phase) {
          case "available":
            if (Services.env.get("NYRO_REGISTERED") !== "1") {
              return window.openTrustedLinkIn("https://github.com/NYRO-LAB/NYRO/releases", "tab");
            }
            return NYROUpdate.download();
          case "downloading": return NYROUpdate.cancel();
          case "ready": return NYROUpdate.restart();
          default: return NYROUpdate.check();
        }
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

  #mb = new Intl.NumberFormat(Services.locale.appLocaleAsBCP47, {
    minimumFractionDigits: 1, maximumFractionDigits: 1,
  });

  renderUpdate({ phase, version, loaded, total }) {
    const row = document.getElementById("nyro-update-row");
    const label = document.getElementById("nyro-update-label");
    const status = document.getElementById("nyro-update-status");
    const button = document.getElementById("nyro-check-update");
    const bar = document.getElementById("nyro-update-progress");
    const download = phase === "downloading";
    if (phase !== row.dataset.phase || (version ?? "") !== row.dataset.version) {
      row.dataset.phase = phase;
      row.dataset.version = version ?? "";
      if (version && phase !== "failed") {
        label.removeAttribute("data-l10n-id");
        label.textContent = "NYRO " + version + "a";
      } else {
        document.l10n.setAttributes(label, "nyro-about-updates");
      }
      const message = {
        checking: "update-checkingForUpdates", current: "update-noUpdatesFound",
        verifying: "nyro-about-verifying", restarting: "update-restarting",
        failed: "nyro-about-update-error",
      }[phase];
      status.removeAttribute("data-l10n-id");
      status.textContent = "";
      if (message) document.l10n.setAttributes(status, message);
      const action = {
        available: "nyro-about-download", downloading: "nyro-cancel", ready: "nyro-restart",
        idle: "zen-settings-window-update-check", failed: "zen-settings-window-update-check",
        current: "zen-settings-window-update-check",
      }[phase];
      button.hidden = !action;
      document.getElementById("nyro-refresh-update").hidden = phase !== "available" && phase !== "ready";
      if (action) document.l10n.setAttributes(button, action);
      bar.parentElement.hidden = !download && phase !== "checking" && phase !== "verifying";
      bar.removeAttribute("value");
    }
    if (download) {
      const mb = bytes => this.#mb.format(bytes / 1000000);
      if (total > 0) {
        bar.max = total;
        bar.value = loaded;
        status.textContent = mb(loaded) + " / " + mb(total) + " MB · " + Math.floor(100 * loaded / total) + " %";
      } else {
        bar.removeAttribute("value");
        status.textContent = mb(loaded) + " MB";
      }
    }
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
