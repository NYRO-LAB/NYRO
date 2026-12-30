// SPDX-License-Identifier: MPL-2.0
import { applySettings, collectSettings, readBackup, writeBackup } from "./SettingsBackup.mjs";

const labelIds = new Map([
  ["accessibility.tabfocus", "browsing-use-full-keyboard-navigation"],
  ["browser.contentblocking.category", "preferences-etp-level-radio-group"],
  ["browser.display.document_color_use", "preferences-contrast-control-radio-group"],
  ["browser.download.always_ask_before_handling_new_types", "applications-setting-new-file-types"],
  ["browser.download.deletePrivate", "download-private-browsing-delete2"],
  ["browser.formfill.enable", "history-remember-search-option"],
  ["browser.newtabpage.activity-stream.newtabWallpapers.wallpaper", "nyro-nav-home"],
  ["browser.newtabpage.enabled", "home-homepage-new-tabs"],
  ["browser.privatebrowsing.autostart", "history-private-browsing-permanent"],
  ["browser.search.suggest.enabled", "zen-settings-window-search-suggestions"],
  ["browser.search.suggest.enabled.private", "search-show-suggestions-private-windows-2"],
  ["browser.sessionstore.newTabOnRestore", "windows-launch-on-login-open-new-tab"],
  ["browser.tabs.dragDrop.createGroup.enabled", "settings-tabs-drag-to-create-tab-groups"],
  ["browser.tabs.hoverPreview.showThumbnails", "settings-tabs-show-image-in-preview"],
  ["browser.tabs.warnOnOpen", "warn-on-open-many-tabs"],
  ["browser.taskbar.previews.enable", "show-tabs-in-taskbar"],
  ["browser.urlbar.showSearchSuggestionsFirst", "search-show-suggestions-above-history-option-2"],
  ["browser.urlbar.showSearchTerms.enabled", "search-show-search-term-option-2"],
  ["browser.urlbar.suggest.bookmark", "addressbar-locbar-bookmarks-option"],
  ["browser.urlbar.suggest.clipboard", "addressbar-locbar-clipboard-option"],
  ["browser.urlbar.suggest.engines", "addressbar-locbar-engines-option-1"],
  ["browser.urlbar.suggest.history", "addressbar-locbar-history-option"],
  ["browser.urlbar.suggest.openpage", "addressbar-locbar-openpage-option"],
  ["browser.urlbar.suggest.quickactions", "addressbar-locbar-quickactions-option"],
  ["browser.urlbar.suggest.recentsearches", "addressbar-locbar-showrecentsearches-option-2"],
  ["browser.urlbar.suggest.searches", "search-show-suggestions-url-bar-option"],
  ["browser.urlbar.suggest.topsites", "addressbar-locbar-shortcuts-option"],
  ["browser.urlbar.suggest.trending", "addressbar-locbar-showtrendingsuggestions-option-2"],
  ["dom.disable_open_during_load", "permissions-block-popups2"],
  ["dom.security.https_only_mode", "httpsonly-radio-enabled"],
  ["dom.security.https_only_mode_pbm", "httpsonly-radio-enabled-pbm"],
  ["extensions.formautofill.addresses.enabled", "autofill-addresses-checkbox-message"],
  ["extensions.formautofill.creditCards.enabled", "autofill-payment-methods-checkbox-message-2"],
  ["layout.css.always_underline_links", "browsing-always-underline-links"],
  ["media.autoplay.default", "permissions-autoplay2"],
  ["media.hardwaremediakeys.enabled", "browsing-media-control"],
  ["network.cookie.cookieBehavior", "preferences-etp-custom-cookie-behavior"],
  ["permissions.default.camera", "permissions-camera2"],
  ["permissions.default.desktop-notification", "permissions-notification2"],
  ["permissions.default.geo", "permissions-location2"],
  ["permissions.default.microphone", "permissions-microphone2"],
  ["permissions.default.xr", "permissions-xr2"],
  ["places.history.enabled", "history-remember-browser-option"],
  ["privacy.globalprivacycontrol.enabled", "global-privacy-control-description"],
  ["privacy.sanitize.sanitizeOnShutdown", "history-clear-on-close-option"],
  ["privacy.trackingprotection.allow_list.baseline.enabled", "content-blocking-baseline-exceptions-3"],
  ["privacy.trackingprotection.allow_list.convenience.enabled", "content-blocking-convenience-exceptions-3"],
  ["privacy.trackingprotection.cryptomining.enabled", "preferences-etp-custom-crypto-mining-protection-enabled"],
  ["privacy.trackingprotection.enabled", "preferences-etp-custom-tracking-protection-enabled"],
  ["privacy.trackingprotection.fingerprinting.enabled", "preferences-etp-custom-known-fingerprinting-protection-enabled"],
  ["signon.autofillForms", "forms-fill-usernames-and-passwords-2"],
  ["signon.generation.enabled", "forms-suggest-passwords"],
  ["signon.management.page.breach-alerts.enabled", "forms-breach-alerts"],
  ["signon.rememberSignons", "forms-ask-to-save-passwords"],
]);

const get = id => document.getElementById("nyro-backup" + (id ? "-" + id : ""));
const translate = (node, id, args) => document.l10n.setAttributes(node, id, args);
let lastImport;
let busy = false;

function append(parent, tag, className = "", text = "") {
  const node = document.createElementNS("http://www.w3.org/1999/xhtml", tag);
  if (className) node.className = className;
  if (text) node.textContent = text;
  parent.appendChild(node);
  return node;
}

async function chooseFile(importing) {
  const fp = Ci.nsIFilePicker;
  const picker = Cc["@mozilla.org/filepicker;1"].createInstance(fp);
  picker.init(window.browsingContext, await document.l10n.formatValue("nyro-backup"),
    importing ? fp.modeOpen : fp.modeSave);
  picker.appendFilter("NYRO (*.json)", "*.json");
  if (!importing) {
    picker.defaultExtension = "json";
    picker.defaultString = "NYRO-settings-" + new Date().toISOString().slice(0, 10) + ".json";
  }
  const code = await new Promise(resolve => picker.open(resolve));
  if (code !== fp.returnOK && code !== fp.returnReplace) return null;
  return { file: picker.file, replace: code === fp.returnReplace };
}

function choice(parent, name, checked) {
  const box = append(parent, "input");
  box.type = "checkbox";
  box.checked = checked;
  if (name) box.setAttribute("aria-label", name);
  return box;
}

async function describe(entry) {
  if (entry.label) return entry.label;
  const key = entry.title ?? labelIds.get(entry.id);
  if (key) {
    const [msg] = await document.l10n.formatMessages([{ id: key }]);
    const text = msg?.value ?? msg?.attributes?.find(a => a.name === "label")?.value;
    if (text) return text.replace(/<[^>]+>/g, "").trim();
  }
  const control = document.querySelector('[data-pref="' + CSS.escape(entry.id) + '"]');
  const label = control?.closest(".zen-settings-row")?.querySelector(".zen-settings-row-text");
  return (label?.firstElementChild ?? label)?.textContent.trim() || entry.id;
}

function display(entry, value, strings) {
  if (entry.display) return entry.display(value);
  if (typeof value === "boolean") return value ? strings.on : strings.off;
  if (value === null || value === "") return strings.standard;
  if (entry.id === "workspace.theme") {
    const colors = value.gradientColors.map(({ c }) =>
      Array.isArray(c) ? "#" + c.map(v => Math.round(v).toString(16).padStart(2, "0")).join("") : c
    );
    return [...colors, Math.round(value.opacity * 100) + "%", value.textureType +
      " " + Math.round(value.texture * 100) + "%"].join(" · ");
  }
  if (entry.id === "zoom.default") return Math.round(value * 100) + "%";
  if (entry.id === "sidebar.width") return value + " px";
  if (entry.id.startsWith("shortcut.")) {
    const key = value.key ?? value.keycode;
    if (!key) return strings.off;
    const binding = [...(value.modifiers?.split(/[, ]+/) ?? []), key].join(" + ");
    return [binding, value["zen-website-conflict"]].filter(Boolean).join(" · ");
  }
  if (entry.id.startsWith("search.engine.")) {
    return [value.hidden ? strings.off : strings.on, value.alias].filter(Boolean).join(" · ");
  }
  if (entry.id === "nyro.sidebar.behavior") return strings[value];
  return String(value);
}

function individual(entry, importing) {
  if (entry.personal) return true;
  if (!importing || !entry.value) return false;
  return entry.id === "nyro.youtube.dislikes" || entry.id === "privacy.sanitize.sanitizeOnShutdown" ||
    entry.id.startsWith("privacy.clearOnShutdown_v2.");
}

async function preview({ entries, skipped }, importing, pick) {
  const dialog = get();
  const all = get("all");
  const groups = get("groups");
  const extra = get("extra");
  const apply = get("apply");
  const cancel = get("cancel");
  const error = get("error");
  const lifetime = new AbortController();
  const { signal } = lifetime;
  const map = new Map();
  const personal = [];
  const selected = new Set();
  const rows = new Map();
  const headers = [];
  const strings = {};
  const labels = {
    on: "nyro-backup-on", off: "nyro-backup-off", standard: "nyro-standard",
    fixed: "nyro-fixed", overlay: "nyro-overlay", push: "nyro-push",
  };
  const names = await document.l10n.formatMessages(Object.values(labels).map(id => ({ id })));
  Object.keys(labels).forEach((key, i) => {
    strings[key] = names[i]?.value ?? names[i]?.attributes?.find(a => a.name === "label")?.value ?? key;
  });
  const action = importing ? "nyro-start" : "nyro-backup-export";
  translate(get("heading"), importing ? "nyro-backup-import-title" : "nyro-backup-export-title");
  translate(get("hint"), importing ? "nyro-backup-review" : "nyro-backup-excludes");
  translate(apply, action);
  error.hidden = true;
  get("skipped").hidden = !skipped;
  if (skipped) translate(get("skipped"), "nyro-backup-skipped", { count: skipped });
  groups.replaceChildren();
  extra.replaceChildren();
  for (const entry of entries) {
    if (individual(entry, importing)) {
      personal.push(entry);
      continue;
    }
    if (!map.has(entry.pane)) map.set(entry.pane, []);
    map.get(entry.pane).push(entry);
    if (!importing || !["panePrivacy", "panePermissionsData", "panePasswordsAutofill",
      "shortcuts"].includes(entry.pane)) selected.add(entry);
  }

  const common = [...map.values()].flat();
  const total = options => options.reduce((n, e) => n + Number(selected.has(e)), 0);
  function refresh() {
    for (const { options, checkbox, counter } of headers) {
      const n = total(options);
      checkbox.checked = n === options.length;
      checkbox.indeterminate = n > 0 && n < options.length;
      if (counter) counter.textContent = n + " / " + options.length;
    }
    for (const [entry, box] of rows) box.checked = selected.has(entry);
    get("count").textContent = selected.size + " / " + entries.length;
    apply.disabled = !selected.size || busy;
  }
  function bind(box, options) {
    box.addEventListener("change", () => {
      for (const entry of options) {
        if (box.checked) selected.add(entry);
        else selected.delete(entry);
      }
      refresh();
    }, { signal });
  }
  function row(parent, entry, name) {
    const label = append(parent, "label", "nyro-transfer-option");
    const box = choice(label, "", selected.has(entry));
    box.dataset.setting = entry.id;
    bind(box, [entry]);
    rows.set(entry, box);
    const info = append(label, "span", "zen-settings-row-text");
    append(info, "span", "", name).title = entry.id;
    const values = append(info, "span", "zen-settings-row-description");
    if (importing) {
      append(values, "bdi", "", display(entry, entry.before, strings));
      append(values, "span", "nyro-transfer-arrow", " → ");
    }
    append(values, "bdi", "", display(entry, entry.value, strings));
    if (importing && entry.id === "nyro.youtube.dislikes" && entry.value) {
      translate(append(info, "small"), "nyro-dislikes-description");
    }
    if (importing && entry.id.startsWith("privacy.") && entry.value && individual(entry, true)) {
      translate(append(info, "small"), "nyro-backup-delete");
    }
  }

  all.parentElement.hidden = !common.length;
  headers.push({ checkbox: all, options: common });
  bind(all, common);
  for (const category of document.querySelectorAll(".zen-settings-category[data-pane]")) {
    const pane = category.dataset.pane;
    const options = map.get(pane);
    if (!options) continue;
    const title = category.querySelector("span[data-l10n-id]").textContent;
    const section = append(groups, "section");
    const header = append(section, "div", "nyro-transfer-header");
    const checkbox = choice(header, title, false);
    checkbox.dataset.group = pane;
    bind(checkbox, options);
    const button = append(header, "button");
    button.type = "button";
    append(button, "span", "", title);
    const counter = append(button, "span", "zen-settings-note");
    headers.push({ checkbox, options, counter });
    const details = append(section, "div", "nyro-transfer-detail");
    details.id = "nyro-transfer-" + pane;
    details.hidden = true;
    button.setAttribute("aria-expanded", "false");
    button.setAttribute("aria-controls", details.id);
    button.addEventListener("click", async () => {
      details.hidden = !details.hidden;
      button.setAttribute("aria-expanded", String(!details.hidden));
      if (details.hidden || details.childElementCount) return;
      const titles = await Promise.all(options.map(describe));
      if (!signal.aborted && !details.childElementCount) {
        options.forEach((entry, i) => row(details, entry, titles[i]));
      }
    }, { signal });
  }
  groups.hidden = !common.length;
  extra.hidden = !personal.length;
  if (personal.length) {
    translate(append(extra, "h2"), "nyro-backup-optional");
    for (const entry of personal) row(extra, entry, await describe(entry));
  }
  dialog.addEventListener("close", () => {
    lifetime.abort();
    groups.replaceChildren();
    extra.replaceChildren();
  }, { once: true });
  dialog.addEventListener("cancel", event => {
    if (busy) event.preventDefault();
  }, { signal });
  cancel.addEventListener("click", () => {
    if (!busy) dialog.close();
  }, { signal });
  apply.addEventListener("click", async event => {
    if (busy || !selected.size || !event.isTrusted) return;
    busy = true;
    apply.disabled = cancel.disabled = true;
    get("options").inert = true;
    error.hidden = true;
    try {
      const chosen = entries.filter(entry => selected.has(entry));
      if (importing) {
        await applySettings(chosen);
        lastImport = chosen;
        get("undo").hidden = false;
      } else {
        const to = await pick(false);
        if (!to || window.closed) return;
        await writeBackup(to.file, chosen, to.replace);
      }
      translate(get("status"), importing ? "nyro-done" : "nyro-backup-saved");
      dialog.close();
    } catch (reason) {
      translate(error, reason instanceof AggregateError ? "nyro-backup-incomplete" : "nyro-backup-error");
      error.hidden = false;
    } finally {
      busy = false;
      get("options").inert = false;
      apply.disabled = cancel.disabled = false;
    }
  }, { signal });
  await document.l10n.translateFragment(dialog);
  if (!window.closed) {
    busy = false;
    refresh();
    dialog.showModal();
    get("options").scrollTop = 0;
  }
}

export async function transferSettings(action, pick = chooseFile) {
  if (busy || get().open) return;
  busy = true;
  try {
    if (action === "backup-undo") {
      if (!lastImport) return;
      await applySettings(lastImport, true);
      lastImport = null;
      get("undo").hidden = true;
      translate(get("status"), "nyro-backup-undone");
      return;
    }
    const importing = action === "import-settings";
    const selected = importing ? await pick(true) : null;
    if (importing && (!selected || window.closed)) return;
    const input = importing ? await readBackup(selected.file) : null;
    const result = await collectSettings(window.nyroBrowserWindow, input);
    if (!result.entries.length) {
      const { skipped } = result;
      if (skipped) translate(get("status"), "nyro-backup-skipped", { count: skipped });
      else translate(get("status"), "nyro-nothing");
      return;
    }
    await preview(result, importing, pick);
  } finally {
    busy = false;
  }
}
