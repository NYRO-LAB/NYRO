/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

import { setupAuxiliaryWindow } from "chrome://browser/content/nyro/Windows.mjs";
import { Profiles } from "chrome://browser/content/nyro/Profiles.mjs";
import { pageGap } from "chrome://browser/content/nyro/NYROImport.mjs";
import { ZenSettingsAdvanced } from "./sections/ZenSettingsAdvanced.mjs";
import { ZenSettingsAppearance } from "./sections/ZenSettingsAppearance.mjs";
import { ZenSettingsFilter } from "./sections/ZenSettingsFilter.mjs";
import { Preferences } from "chrome://browser/content/nyro/Preferences.mjs";
import { ZenSettingsGeneral } from "./sections/ZenSettingsGeneral.mjs";
import { ZenSettingsLanguage } from "./sections/ZenSettingsLanguage.mjs";
import { ZenSettingsLinks } from "./sections/ZenSettingsLinks.mjs";
import { ZenSettingsSearch } from "./sections/ZenSettingsSearch.mjs";
import { ZenSettingsShortcuts } from "./sections/ZenSettingsShortcuts.mjs";

const lazy = {};

ChromeUtils.defineESModuleGetters(lazy, {
  BrowserWindowTracker: "resource:///modules/BrowserWindowTracker.sys.mjs",
  NYROUpdate: "resource:///modules/NYROUpdate.sys.mjs",
  kNYROVersion: "resource:///modules/NYROUpdate.sys.mjs",
  updateNoticeLabels: "resource:///modules/NYROUpdate.sys.mjs",
  AppConstants: "resource://gre/modules/AppConstants.sys.mjs",
  SubDialogManager: "resource://gre/modules/SubDialog.sys.mjs",
});

const kDefaultPane = "general";
const kSubDialogStyleSheets = [
  "chrome://browser/skin/preferences/dialog.css",
  "chrome://browser/skin/preferences/preferences.css",
  "chrome://browser/skin/preferences/zen-preferences.css",
  "chrome://browser/content/zen-styles/zen-settings-subdialog.css",
  "chrome://browser/content/nyro/settings-dialog.css",
];

class ZenSettingsPref {
  constructor(element) {
    this.element = element;
    this.name = element.dataset.pref;
    this.type = Services.prefs.getPrefType(this.name);
  }

  get isToggle() {
    return this.element.localName == "moz-toggle";
  }

  get value() {
    switch (this.type) {
      case Services.prefs.PREF_BOOL:
        return Services.prefs.getBoolPref(this.name);
      case Services.prefs.PREF_INT:
        return Services.prefs.getIntPref(this.name);
      case Services.prefs.PREF_STRING:
        return Services.prefs.getStringPref(this.name);
    }
    return null;
  }

  set value(value) {
    switch (this.type) {
      case Services.prefs.PREF_BOOL:
        Services.prefs.setBoolPref(
          this.name,
          value === true || value == "true"
        );
        break;
      case Services.prefs.PREF_INT:
        Services.prefs.setIntPref(this.name, parseInt(value, 10));
        break;
      case Services.prefs.PREF_STRING:
        Services.prefs.setStringPref(this.name, String(value));
        break;
    }
  }

  /** Shows the pref's current value in the control. */
  render() {
    const { element } = this;
    element.disabled =
      this.type == Services.prefs.PREF_INVALID ||
      Services.prefs.prefIsLocked(this.name);
    if (this.type == Services.prefs.PREF_INVALID) {
      return;
    }
    const value = this.name === "zen.theme.content-element-separation" ? pageGap(this.value) : this.value;
    if (!this.isToggle) {
      if (element.localName == "menulist" && this.name.startsWith("zen.theme.") &&
          !Array.from(element.menupopup.children).some(item => item.value == value)) {
        element.appendItem(value + " px", String(value));
      }
      element.value = String(value);
      return;
    }
    if ("prefOn" in element.dataset) {
      element.pressed = String(value) == element.dataset.prefOn;
    } else {
      element.pressed = !!value;
    }
  }

  /** Stores what the control shows in the pref. */
  commit() {
    const { element } = this;
    if (!this.isToggle) {
      this.value = element.value;
    } else if ("prefOn" in element.dataset) {
      this.value = element.pressed
        ? element.dataset.prefOn
        : element.dataset.prefOff;
    } else {
      this.value = element.pressed;
    }
  }
}

class nsZenSettingsWindow {
  #prefObservers = new Map();
  #topicObservers = new Map();
  #subDialogs = null;
  #unsubscribeUpdate;
  #observer = {
    QueryInterface: ChromeUtils.generateQI([
      "nsIObserver",
      "nsISupportsWeakReference",
    ]),
    observe: (subject, topic, data) => this.#observe(topic, data),
  };

  constructor() {
    setupAuxiliaryWindow(window);
    this.#initNavigation();
    this.#initPrefs();
    this.#initToggleRows();
    this.#initSharedLabels();
    this.#initDependencies();

    this.preferences = new Preferences(window);
    document.getElementById("nyro-back").addEventListener("click", () => {
      this.showPane(document.getElementById("nyro-native-error").hidden
        ? this.currentPane : kDefaultPane);
    });
    this.sections = {
      general: new ZenSettingsGeneral(this),
      profiles: new Profiles(this),
      appearance: new ZenSettingsAppearance(this),
      links: new ZenSettingsLinks(this),
      search: new ZenSettingsSearch(this),
      language: new ZenSettingsLanguage(this),
      shortcuts: new ZenSettingsShortcuts(this),
      advanced: new ZenSettingsAdvanced(this),
    };
    this.#initActions();
    this.#initUpdates();
    this.filter = new ZenSettingsFilter(this);

    window.addEventListener("unload", () => this.destroy(), { once: true });

    const pane = window.arguments?.[0];
    this.showPane(typeof pane == "string" ? pane : kDefaultPane);
    this.filter.focus();
  }

  destroy() {
    this.#unsubscribeUpdate?.();
    for (const pref of this.#prefObservers.keys()) {
      Services.prefs.removeObserver(pref, this.#observer);
    }
    this.#prefObservers.clear();
    for (const topic of this.#topicObservers.keys()) {
      Services.obs.removeObserver(this.#observer, topic);
    }
    this.#topicObservers.clear();
  }

  #observe(topic, data) {
    const callbacks =
      topic == "nsPref:changed"
        ? this.#prefObservers.get(data)
        : this.#topicObservers.get(topic);
    for (const callback of callbacks ?? []) {
      callback();
    }
  }

  /**
   * Runs a callback whenever one of the observer topics is notified.
   *
   * @param {string[]} topics
   * @param {Function} callback
   */
  watchTopics(topics, callback) {
    for (const topic of topics) {
      if (!this.#topicObservers.has(topic)) {
        this.#topicObservers.set(topic, new Set());
        Services.obs.addObserver(this.#observer, topic, true);
      }
      this.#topicObservers.get(topic).add(callback);
    }
  }

  /**
   * Runs a callback now and again whenever one of the prefs changes.
   *
   * @param {string[]} prefs
   * @param {Function} callback
   */
  watchPrefs(prefs, callback) {
    for (const pref of prefs) {
      if (!this.#prefObservers.has(pref)) {
        this.#prefObservers.set(pref, new Set());
        Services.prefs.addObserver(pref, this.#observer, true);
      }
      this.#prefObservers.get(pref).add(callback);
    }
    callback();
  }

  /* Navigation */

  get #categories() {
    return document.querySelectorAll(".zen-settings-category[data-pane]");
  }

  get currentPane() {
    return document.documentElement.getAttribute("data-pane");
  }

  #initNavigation() {
    const list = document.getElementById("zen-settings-categories");
    list.addEventListener("click", event => {
      const category = event.target.closest(".zen-settings-category");
      if (category) {
        this.showPane(category.dataset.pane);
      }
    });
    list.addEventListener("keydown", event => {
      const offset = { ArrowDown: 1, ArrowUp: -1 }[event.key];
      if (!offset) {
        return;
      }
      const categories = [...this.#categories].filter(c => !c.hidden);
      const index = categories.indexOf(document.activeElement);
      const next = categories[index + offset];
      if (next) {
        event.preventDefault();
        next.focus();
        this.showPane(next.dataset.pane);
      }
    });
  }

  /**
   * @param {string} [pane] The pane to show, e.g. "links". Without one, or
   *   with an unknown or hidden one, the first pane is shown.
   */
  closeNative() {
    this.preferences.hide();
  }

  showNative(pane, options = {}) {
    if (/^(?:pane)?(?:ai|manageMemories|personalizeSmartWindow)(?:-|$)/i.test(pane)) {
      return this.showPane("general");
    }
    if (pane === "paneAbout") return this.#openAboutAsChild();
    const category = this.preferences.category(pane);
    return this.showPane(category, { pane, ...options });
  }

  showPane(pane, options = {}) {
    this.filter?.clear(options.query);
    let selected = null;
    for (const category of this.#categories) {
      if (category.dataset.pane == pane && !category.hidden) {
        selected = category;
      }
    }
    selected ??= this.#categories[0];
    pane = selected.dataset.pane;

    for (const category of this.#categories) {
      const isSelected = category == selected;
      category.setAttribute("aria-selected", isSelected);
    }
    for (const section of document.querySelectorAll(".zen-settings-pane")) {
      section.hidden = section.dataset.pane != pane;
    }
    document.l10n.setAttributes(
      document.getElementById("zen-settings-title"),
      options.query ? "zen-settings-window-filter-results" :
        selected.querySelector("[data-l10n-id]").dataset.l10nId
    );
    document.documentElement.setAttribute("data-pane", pane);
    document.getElementById("zen-settings-panes").scrollTop = 0;
    const target = options.pane || selected.dataset.native;
    if (target && target !== "profiles" && target !== "paneProfiles") {
      return this.preferences.show(target, options).catch(console.error);
    }
    this.closeNative();
    for (const section of Object.values(this.sections)) {
      section.onPaneShown?.(pane);
    }
  }

  /* Preference controls */

  #initPrefs() {
    for (const element of document.querySelectorAll("[data-pref]")) {
      const pref = new ZenSettingsPref(element);
      this.watchPrefs([pref.name], () => pref.render());
      element.addEventListener(pref.isToggle ? "toggle" : "command", () =>
        pref.commit()
      );
    }
  }

  #initToggleRows() {
    const root = document.getElementById("zen-settings-root");
    const nameToggles = () => {
      for (const row of root.querySelectorAll(".zen-settings-toggle-row")) {
        const text = row.querySelector(".zen-settings-row-text");
        const label = text.firstElementChild ?? text;
        row.querySelector("moz-toggle").ariaLabel = label.textContent.trim();
      }
    };
    new MutationObserver(nameToggles).observe(root, {
      childList: true,
      characterData: true,
      subtree: true,
    });
    nameToggles();

    root.addEventListener("click", event => {
      const text = event.target.closest(
        ".zen-settings-toggle-row > .zen-settings-row-text"
      );
      text?.parentElement.querySelector("moz-toggle").click();
    });
  }

  #initDependencies() {
    for (const row of document.querySelectorAll("[data-depends-on]")) {
      this.watchPrefs([row.dataset.dependsOn], () => {
        const enabled = Services.prefs.getBoolPref(
          row.dataset.dependsOn,
          false
        );
        row.inert = !enabled;
        row.setAttribute("aria-disabled", row.inert);
      });
    }
  }

  async #initSharedLabels() {
    const elements = [...document.querySelectorAll("[data-label-from]")];
    const messages = await document.l10n.formatMessages(
      elements.map(element => ({ id: element.dataset.labelFrom }))
    );
    for (const [index, element] of elements.entries()) {
      element.textContent =
        messages[index]?.attributes?.find(attr => attr.name == "label")
          ?.value ?? "";
    }
  }

  /* Helpers shared with the sections */

  createIconButton(icon, l10nId) {
    const button = document.createElement("button");
    button.className = "zen-settings-icon-button";
    document.l10n.setAttributes(button, l10nId);
    const image = document.createElement("img");
    image.src = `chrome://browser/skin/zen-icons/${icon}.svg`;
    image.alt = "";
    button.append(image);
    return button;
  }

  openDialog(url, ...args) {
    this.#subDialogs ??= new lazy.SubDialogManager({
      dialogStack: document.getElementById("zen-settings-dialog-stack"),
      dialogTemplate: document.getElementById("zen-settings-dialog-template"),
      dialogOptions: { styleSheets: kSubDialogStyleSheets },
    });
    this.#subDialogs.open(url, { features: "resizable=no" }, ...args);
  }

  confirm(title, body, confirmLabel, cancelLabel) {
    const prompts = Services.prompt;
    const flags =
      prompts.BUTTON_POS_0 * prompts.BUTTON_TITLE_IS_STRING +
      prompts.BUTTON_POS_1 * prompts.BUTTON_TITLE_IS_STRING +
      prompts.BUTTON_POS_0_DEFAULT;
    return (
      prompts.confirmEx(
        window,
        title,
        body,
        flags,
        confirmLabel,
        cancelLabel,
        null,
        null,
        {}
      ) == 0
    );
  }

  #initUpdates() {
    document.l10n.setAttributes(document.getElementById("nyro-settings-version"),
      "zen-settings-window-update-version", { version: lazy.kNYROVersion });
    const updater = lazy.NYROUpdate;
    if (!updater.supported) return;
    const button = document.getElementById("nyro-settings-update");
    const title = document.getElementById("nyro-settings-update-title");
    const action = document.getElementById("nyro-settings-update-action");
    const badge = document.getElementById("nyro-settings-update-version");
    let labels;
    this.#unsubscribeUpdate = updater.subscribe(({ phase, version, loaded, total }) => {
      button.hidden = !["available", "downloading", "verifying", "ready"].includes(phase);
      if (button.hidden) return;
      if (!labels) {
        labels = lazy.updateNoticeLabels().then(({ title: text }) => {
          if (!window.closed) title.textContent = text;
        });
      }
      if (button.dataset.phase !== phase) {
        button.dataset.phase = phase;
        if (phase === "downloading") {
          action.removeAttribute("data-l10n-id");
        } else {
          document.l10n.setAttributes(action, {
            available: "nyro-about-download", verifying: "nyro-about-verifying", ready: "nyro-restart",
          }[phase]);
        }
      }
      if (badge.textContent !== version + "a") badge.textContent = version + "a";
      if (phase === "downloading") {
        action.textContent = total > 0 ? Math.floor(100 * loaded / total) + "%" : "…";
      }
    });
    button.addEventListener("click", () => {
      if (updater.state.phase === "ready") {
        updater.restart();
        return;
      }
      this.#openAboutAsChild();
      if (updater.state.phase === "available") updater.download();
    });
    updater.onSettingsOpen(window.opener).catch(console.error);
  }

  #openAboutAsChild() {
    for (const about of Services.wm.getEnumerator("Browser:About")) {
      if (about.closed) {
        continue;
      }
      if (about.opener == window) {
        about.focus();
        return;
      }
      about.close();
    }
    const features =
      lazy.AppConstants.platform == "macosx"
        ? "chrome,centerscreen,resizable=no,minimizable=no"
        : "chrome,centerscreen,dialog=no,resizable=no,minimizable=no,dependent";
    window.openDialog(
      "chrome://browser/content/zen-components/windows/zen-about.xhtml",
      "",
      features
    );
  }

  /* Actions */

  #initActions() {
    const actions = {
      "open-about": () => this.#openAboutAsChild(),
      "open-sync-settings": () => this.showNative("paneSync"),
    };
    for (const section of Object.values(this.sections)) {
      Object.assign(actions, section.actions);
    }
    document.addEventListener("click", event => {
      const native = event.target.closest(".zen-settings-pane [data-native]");
      if (native) {
        this.showPane(native.closest(".zen-settings-pane").dataset.pane, { pane: native.dataset.native });
        return;
      }
      const target = event.target.closest("[data-action]");
      actions[target?.dataset.action]?.();
    });
  }
}

// FullZoom and gSync require a browser window.
Object.defineProperty(window, "nyroBrowserWindow", {
  get: () => !window.opener?.closed && window.opener?.gBrowser
    ? window.opener : lazy.BrowserWindowTracker.getTopWindow(),
});

window.gZenSettingsWindow = new nsZenSettingsWindow();
