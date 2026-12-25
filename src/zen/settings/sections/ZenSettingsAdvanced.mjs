/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

const kRecommendedPerformancePref =
  "browser.preferences.defaultPerformanceSettings.enabled";
const kHardwareAccelerationPref = "layers.acceleration.disabled";

export class ZenSettingsAdvanced {
  constructor(settings) {
    this.settings = settings;
    this.#initPerformance();
  }

  #initPerformance() {
    const release = document.getElementById("nyro-memory-release");
    const status = document.getElementById("nyro-memory-status");
    release.addEventListener("click", () => {
      if (release.disabled) {
        return;
      }
      release.disabled = true;
      document.l10n.setAttributes(status, "nyro-memory-running");
      const finish = id => {
        if (release.isConnected && !window.closed) {
          release.disabled = false;
          document.l10n.setAttributes(status, id);
        }
      };
      try {
        const manager = Cc["@mozilla.org/memory-reporter-manager;1"].getService(Ci.nsIMemoryReporterManager);
        Services.obs.notifyObservers(null, "child-mmu-request");
        manager.minimizeMemoryUsage(() => finish("nyro-memory-done"));
      } catch {
        finish("nyro-memory-error");
      }
    });
    const row = document.getElementById("zen-settings-hardware-acceleration");
    let wasRecommended = null;
    this.settings.watchPrefs(
      [kRecommendedPerformancePref, kHardwareAccelerationPref],
      () => {
        const isRecommended = Services.prefs.getBoolPref(
          kRecommendedPerformancePref,
          true
        );
        if (
          isRecommended &&
          wasRecommended === false &&
          !Services.prefs.prefIsLocked(kHardwareAccelerationPref)
        ) {
          Services.prefs.clearUserPref(kHardwareAccelerationPref);
        }
        wasRecommended = isRecommended;
        row.inert = isRecommended && !Services.prefs.prefHasUserValue(kHardwareAccelerationPref);
        row.setAttribute("aria-disabled", row.inert);
      }
    );
  }
}
