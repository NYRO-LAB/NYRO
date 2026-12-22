/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

import { watchWindowTheme } from "chrome://browser/content/nyro/Windows.mjs";
import { currentSpace, saveSpaceTheme } from "chrome://browser/content/nyro/NYROImport.mjs";

const kSingleToolbarPref = "zen.view.use-single-toolbar";
const kExpandedSidebarPref = "zen.view.sidebar-expanded";
const kBackdropPref = "widget.windows.mica.toplevel-backdrop";

export class ZenSettingsAppearance {
  constructor(settings) {
    this.settings = settings;
    this.#initLayout();
    this.#initBackdrop();
    this.#initSidebar();
    this.#initBackground();
    this.#followBrowserTheme();
  }

  #followBrowserTheme() {
    const sync = watchWindowTheme(window, {
      preview: true,
      onChange: () => this.settings.preferences.syncAppearance(),
    });
    // Occluded windows may not render a frame until raised.
    this.settings.watchPrefs([
      kBackdropPref, "zen.view.window.scheme", "zen.theme.border-radius",
    ], () => Services.tm.dispatchToMainThread(sync));
  }

  #initBackground() {
    const pattern = document.getElementById("nyro-pattern");
    const format = new Intl.NumberFormat(Services.locale.appLocaleAsBCP47, {
      style: "percent", maximumFractionDigits: 2,
    });
    const slider = key => document.getElementById("nyro-" + key);
    const display = key => {
      const percent = format.format(slider(key).valueAsNumber);
      document.getElementById("nyro-" + key + "-value").value = percent;
      slider(key).setAttribute("aria-valuetext", percent);
    };
    const set = (key, value) => {
      const target = currentSpace();
      if (target) {
        saveSpaceTheme(target, { ...target.space.theme, [key]: value });
      }
    };
    pattern.addEventListener("command", () => set("textureType", pattern.value));
    for (const key of ["texture", "opacity"]) {
      slider(key).addEventListener("input", () => display(key));
      slider(key).addEventListener("change", () => set(key, slider(key).valueAsNumber));
    }
    this.refreshBackground = () => {
      const theme = currentSpace()?.space.theme;
      pattern.disabled = !theme;
      pattern.value = theme?.textureType ?? "grain";
      slider("texture").disabled = !theme || pattern.value === "none";
      slider("opacity").disabled = !theme?.gradientColors?.length;
      slider("texture").value = theme?.texture ?? 0;
      slider("opacity").value = theme?.opacity ?? 0.5;
      display("texture");
      display("opacity");
    };
    this.settings.watchTopics(["zen-space-gradient-update"], this.refreshBackground);
    window.addEventListener("focus", this.refreshBackground);
  }

  onPaneShown(pane) {
    if (pane === "appearance") {
      this.refreshBackground();
    }
  }

  #initSidebar() {
    const pref = Services.prefs;
    const behavior = "nyro.sidebar.behavior";
    const list = document.getElementById("nyro-sidebar");
    const note = document.getElementById("nyro-sidebar-note");
    this.settings.watchPrefs([behavior], () => {
      list.value = pref.getStringPref(behavior);
      document.l10n.setAttributes(note, "nyro-" + list.value + "-note");
    });
    list.addEventListener("command", () => pref.setStringPref(behavior, list.value));
    const bar = document.querySelector('[data-pref="zen.view.compact.hide-toolbar"]');
    this.settings.watchPrefs([kSingleToolbarPref, kExpandedSidebarPref], () => {
      const single = pref.getBoolPref(kSingleToolbarPref) && pref.getBoolPref(kExpandedSidebarPref);
      bar.parentElement.inert = single;
      bar.parentElement.setAttribute("aria-disabled", single);
    });
  }

  #initBackdrop() {
    const list = document.getElementById("zen-settings-backdrop");
    if (!list) {
      return;
    }
    const available = window.matchMedia("(-moz-windows-mica)").matches;
    this.settings.watchPrefs([kBackdropPref], () => {
      const backdrop = Services.prefs.getIntPref(kBackdropPref, 0);
      list.value = backdrop == 1 || backdrop == 2 ? String(backdrop) : "3";
      list.disabled = !available || Services.prefs.prefIsLocked(kBackdropPref);
    });
    list.addEventListener("command", () => {
      Services.prefs.setIntPref(kBackdropPref, parseInt(list.value, 10));
    });
  }

  #initLayout() {
    const group = document.getElementById("zen-settings-layout");
    const options = [...group.querySelectorAll(".zen-settings-layout-option")];
    const currentLayout = () => {
      if (!Services.prefs.getBoolPref(kExpandedSidebarPref, true)) {
        return "collapsed";
      }
      return Services.prefs.getBoolPref(kSingleToolbarPref, true)
        ? "single"
        : "multiple";
    };
    const select = layout => {
      Services.prefs.setBoolPref(kExpandedSidebarPref, layout != "collapsed");
      Services.prefs.setBoolPref(kSingleToolbarPref, layout == "single");
    };
    this.settings.watchPrefs([kSingleToolbarPref, kExpandedSidebarPref], () => {
      const layout = currentLayout();
      group.dataset.value = layout;
      for (const option of options) {
        const isSelected = option.dataset.layout == layout;
        option.setAttribute("aria-checked", isSelected);
        option.tabIndex = isSelected ? 0 : -1;
      }
    });
    group.addEventListener("click", event => {
      const option = event.target.closest(".zen-settings-layout-option");
      if (option) {
        select(option.dataset.layout);
      }
    });
    group.addEventListener("keydown", event => {
      const offset = {
        ArrowRight: 1,
        ArrowDown: 1,
        ArrowLeft: -1,
        ArrowUp: -1,
      }[event.key];
      const index = options.indexOf(document.activeElement);
      const next = options[index + offset];
      if (offset && next) {
        event.preventDefault();
        next.focus();
        select(next.dataset.layout);
      }
    });
  }
}
