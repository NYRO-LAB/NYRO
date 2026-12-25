/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

const lazy = {};

ChromeUtils.defineESModuleGetters(lazy, {
  BrowserWindowTracker: "resource:///modules/BrowserWindowTracker.sys.mjs",
  gZenSpaceRoutingManager:
    "resource:///modules/zen/spacerouting/ZenSpaceRoutingManager.sys.mjs",
});

const kTriggerOff = "none";
const kTriggers = [
  {
    id: "zen-settings-glance-trigger",
    l10nId: "zen-settings-window-glance-trigger",
    pref: "zen.glance.activation-modifiers",
    fallback: "shift",
  },
];
const kIsMac = Services.appinfo.OS == "Darwin";
const kAccel = kIsMac ? "meta" : "ctrl";
const kModifierNames = kIsMac
  ? { ctrl: "⌃", alt: "⌥", shift: "⇧", meta: "⌘" }
  : { ctrl: "Ctrl", alt: "Alt", shift: "Shift", meta: "Meta" };

export class ZenSettingsLinks {
  constructor(settings) {
    this.settings = settings;
    this.#initLinks();
  }

  #initLinks() {
    const external = document.getElementById("nyro-external");
    external.addEventListener("change", () => {
      const manager = lazy.gZenSpaceRoutingManager;
      manager.setDefaultExternalRoute(external.value);
      manager.saveRoutes();
    });
    document.getElementById("nyro-add-route").addEventListener("click", () => {
      this.#addRow().focus();
    });
    for (const trigger of kTriggers) {
      this.#initTrigger(trigger);
    }
  }

  static triggerDisplay(value) {
    const keys = value
      .split("+")
      .map(key => key.trim().toLowerCase())
      .map(key => (key == "accel" ? kAccel : key));
    if (keys.some(key => !(key in kModifierNames))) {
      return null;
    }
    if (keys.length == 1 && keys[0] == "shift") {
      return "Shift";
    }
    return Object.keys(kModifierNames)
      .filter(key => keys.includes(key))
      .map(key => kModifierNames[key])
      .join(kIsMac ? "" : "+");
  }

  #initTrigger({ id, l10nId, pref, fallback }) {
    const toggle = document.getElementById(id);
    const label = document.getElementById(`${id}-label`);
    this.settings.watchPrefs([pref], () => {
      const shortcut = ZenSettingsLinks.triggerDisplay(
        Services.prefs.getStringPref(pref, kTriggerOff)
      );
      toggle.pressed = !!shortcut;
      toggle.disabled = Services.prefs.prefIsLocked(pref);
      document.l10n.setAttributes(label, l10nId, {
        shortcut: shortcut ?? ZenSettingsLinks.triggerDisplay(fallback),
      });
    });
    toggle.addEventListener("toggle", () => {
      Services.prefs.setStringPref(
        pref,
        toggle.pressed ? fallback : kTriggerOff
      );
    });
  }

  async onPaneShown(pane) {
    if (pane !== "links") {
      return;
    }
    const manager = lazy.gZenSpaceRoutingManager;
    await manager.ready;
    if (window.closed) {
      return;
    }
    const external = document.getElementById("nyro-external");
    this.#destinations(external, manager.getDefaultExternalRoute());
    external.disabled = false;
    document.getElementById("nyro-add-route").disabled = false;
    for (const row of document.querySelectorAll(".nyro-route")) {
      row.remove();
    }
    for (const route of manager.getAllRoutes()) {
      this.#addRow(route);
    }
  }

  #destinations(select, selected) {
    const recent = new window.Option("", "most-recent-space");
    document.l10n.setAttributes(recent, "nyro-routes-recent");
    select.replaceChildren(recent);
    const win = lazy.BrowserWindowTracker.getTopWindow();
    for (const space of win?.gZenWorkspaces?.getWorkspaces() ?? []) {
      select.add(new window.Option(space.name, space.uuid));
    }
    select.value = selected;
    if (select.selectedIndex < 0) {
      select.selectedIndex = 0;
    }
  }

  #addRow(route) {
    const manager = lazy.gZenSpaceRoutingManager;
    const template = document.getElementById("nyro-route-template");
    const row = document.importNode(template.content.firstElementChild, true);
    const match = row.querySelector(".nyro-match");
    const reference = row.querySelector("input");
    const target = row.querySelector(".nyro-target");
    const save = row.querySelector(".nyro-save");
    const remove = row.querySelector(".nyro-remove");
    const error = row.querySelector('[role="alert"]');
    match.value = route?.matchType ?? "contains";
    reference.value = route?.reference ?? "";
    this.#destinations(target, route?.openIn ?? "most-recent-space");
    let id = route?.id;
    const validate = () => {
      let valid = true;
      if (match.value === "regex") {
        try {
          new RegExp(reference.value.trim(), "i");
        } catch {
          valid = false;
        }
      }
      error.hidden = valid;
      reference.setAttribute("aria-invalid", String(!valid));
      save.disabled = !valid || !reference.value.trim();
    };
    row.addEventListener("input", validate);
    row.addEventListener("change", validate);
    save.addEventListener("click", () => {
      id ??= manager.createNewRoute().id;
      manager.updateRoute({
        ...route, id, matchType: match.value,
        reference: reference.value.trim(), openIn: target.value,
      });
      manager.saveRoutes();
      save.disabled = true;
    });
    remove.addEventListener("click", () => {
      if (id) {
        manager.removeRoute(id);
        manager.saveRoutes();
      }
      row.remove();
    });
    document.getElementById("nyro-routes").lastElementChild.before(row);
    return reference;
  }
}
