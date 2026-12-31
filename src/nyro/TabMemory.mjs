// SPDX-License-Identifier: MPL-2.0
const preference = "nyro.tabs.showMemory";
const samples = new WeakMap();
const sampleLifetime = 5000;

function activeContext(tab) {
  if (!tab?.linkedPanel || tab.closing || tab.hasAttribute("pending")) return null;
  return tab.linkedBrowser?.browsingContext;
}

function visitFrames(context, visit, weight = 2) {
  if (!context) return;
  const process = context.currentWindowGlobal?.domProcess;
  if (process?.childID && process.canSend) visit(process, weight);
  for (const child of context.children) visitFrames(child, visit, 1);
}

async function readMemory(process) {
  let timer;
  try {
    const reply = process.getActor("NYROTabMemory").sendQuery("NYROTabMemory:Read");
    const timeout = new Promise(resolve => { timer = setTimeout(() => resolve(null), 2000); });
    return await Promise.race([reply, timeout]);
  } catch {
    return null;
  } finally {
    clearTimeout(timer);
  }
}

function sample(process) {
  const now = Date.now();
  const cached = samples.get(process);
  if (cached && now >= cached.time && now - cached.time < sampleLifetime) return cached.value;
  const value = readMemory(process);
  samples.set(process, { time: now, value });
  return value;
}

export async function estimateTabMemory(tab, windows = Services.wm.getEnumerator("navigator:browser")) {
  const context = activeContext(tab);
  if (!context) return null;
  const portions = new Map();
  // Match Firefox's TabUnloader weighting: a top-level document counts twice.
  visitFrames(context, (process, weight) => {
    let part = portions.get(process.childID);
    if (!part) portions.set(process.childID, part = { process, own: 0, others: 0 });
    part.own += weight;
  });
  if (!portions.size) return null;
  const countOther = (process, weight) => {
    const part = portions.get(process.childID);
    if (part) part.others += weight;
  };
  for (const win of windows) {
    if (win.closed || win.gBrowserInit?.delayedStartupFinished === false) continue;
    for (const other of win.gZenWorkspaces?.allStoredTabs ?? win.gBrowser?.tabs ?? []) {
      if (other !== tab) visitFrames(activeContext(other), countOther);
    }
  }
  const parts = await Promise.all(Array.from(portions.values(), async ({ process, own, others }) => {
    const bytes = await sample(process);
    if (!Number.isSafeInteger(bytes) || bytes <= 0) return null;
    return bytes * own / (own + others);
  }));
  if (parts.includes(null)) return null;
  return Math.round(parts.reduce((total, bytes) => total + bytes, 0));
}

export function formatTabMemory(bytes, locale) {
  if (!Number.isFinite(bytes) || bytes <= 0) return "—";
  const mb = bytes / 1048576;
  const gb = mb >= 1024;
  const number = new Intl.NumberFormat(locale, {
    style: "unit", unit: gb ? "gigabyte" : "megabyte", maximumFractionDigits: gb ? 2 : 0,
  });
  return mb < 1 ? "< " + number.format(1) : "≈ " + number.format(gb ? mb / 1024 : mb);
}

export function installTabMemory(win) {
  const doc = win.document;
  const tooltip = doc.getElementById("tabbrowser-tab-tooltip");
  const preview = doc.getElementById("tab-preview-panel");
  const create = tag => doc.createElementNS("http://www.w3.org/1999/xhtml", tag);
  for (const popup of [tooltip, preview]) {
    if (!popup) continue;
    let row, value, domain, active, timer;
    function clear() {
      win.clearTimeout(timer);
      active = null;
      popup.removeAttribute("nyro-memory");
      if (domain) domain.textContent = "";
      if (value) value.textContent = "";
    }
    function prepare() {
      const container = popup === tooltip ? popup : popup.querySelector(".tab-preview-content-main");
      if (popup === tooltip) {
        domain = create("div");
        domain.className = "nyro-tab-domain";
        container.append(domain);
      }
      row = create("div");
      row.className = "nyro-memory-row";
      const label = create("span");
      label.setAttribute("data-l10n-id", "nyro-tab-memory-usage");
      value = create("span");
      value.className = "nyro-memory-value";
      row.append(label, " ", value);
      container.append(row);
    }
    function update(event) {
      const node = popup === tooltip ? popup.triggerNode : popup.anchorNode;
      const tab = node?.closest?.("tab") ?? node?.getRootNode()?.host?.closest("tab");
      if (event?.defaultPrevented || !tab || tab.closing ||
          tab._overPlayingIcon || tab._overAudioButton || tab._overCloseButton ||
          !Services.prefs.getBoolPref(preference, true) ||
          (popup === tooltip && Services.prefs.getBoolPref("browser.tabs.hoverPreview.enabled", false))) {
        clear();
        return;
      }
      const context = activeContext(tab);
      const global = context?.currentWindowGlobal;
      if (active?.tab !== tab || active.global !== global) {
        clear();
        if (!row) prepare();
        popup.setAttribute("nyro-memory", "true");
        active = { tab, global };
        if (domain && context) {
          const uri = tab.linkedBrowser.currentURI;
          if (uri?.scheme === "https" || uri?.scheme === "http") domain.textContent = uri.displayHost;
        }
        if (!context) {
          doc.l10n.setAttributes(value, "nyro-tab-memory-inactive");
        } else {
          value.removeAttribute("data-l10n-id");
          value.textContent = "…";
        }
      }
      if (!context || active.started || popup.state !== "open") return;
      const request = active;
      request.started = true;
      timer = win.setTimeout(async () => {
        if (active !== request || popup.state !== "open" || win.closed) return;
        const bytes = await estimateTabMemory(tab).catch(() => null);
        if (active !== request || win.closed || popup.state !== "open") return;
        if (activeContext(tab)?.currentWindowGlobal !== global) {
          update();
          return;
        }
        value.textContent = formatTabMemory(bytes, Services.locale.appLocaleAsBCP47);
      }, 100);
    }
    popup.addEventListener("popupshowing", update);
    popup.addEventListener("popupshown", update);
    popup.addEventListener("popuphiding", clear);
    if (popup === preview) {
      popup.addEventListener("TabPreviewUpdated", () => {
        if (popup.state === "open") update();
      });
    }
  }
}
