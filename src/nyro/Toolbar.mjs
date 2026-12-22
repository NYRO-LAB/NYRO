// SPDX-License-Identifier: MPL-2.0
const meterPref = "nyro.toolbar.traffic";

export function rates(before, after) {
  const ms = after.time - before.time;
  if (ms <= 0 || after.received < before.received || after.sent < before.sent) {
    return null;
  }
  return ["received", "sent"].map(key => (after[key] - before[key]) * 8 / (1000 * ms));
}

// Socket totals include closed connections. Retain only byte counts.
function attachMeter(win, meter) {
  const label = meter.firstElementChild;
  const format = new Intl.NumberFormat(Services.locale.appLocaleAsBCP47, {
    minimumFractionDigits: 1, maximumFractionDigits: 1,
  });
  const display = (down, up) => {
    label.value = "↓ " + format.format(down) + "  ↑ " + format.format(up);
    label.setAttribute("aria-label", label.value + " Mbit/s");
  };
  let timer, previous, generation = 0;
  const refresh = () => {
    const current = ++generation;
    win.clearTimeout(timer);
    previous = null;
    meter.hidden = !Services.prefs.getBoolPref(meterPref, false);
    if (meter.hidden) return;
    display(0, 0);
    if (win.document.hidden) return;
    const dashboard = Cc["@mozilla.org/network/dashboard;1"].getService(Ci.nsIDashboard);
    const sample = () => {
      dashboard.requestSockets(({ received, sent }) => {
        if (generation !== current || win.closed) {
          return;
        }
        const now = { received, sent, time: win.performance.now() };
        const pair = previous && rates(previous, now);
        previous = now;
        if (pair) display(...pair);
        timer = win.setTimeout(sample, 1000);
      });
    };
    sample();
  };
  Services.prefs.addObserver(meterPref, refresh);
  win.document.addEventListener("visibilitychange", refresh);
  win.addEventListener("unload", () => {
    ++generation;
    win.clearTimeout(timer);
    Services.prefs.removeObserver(meterPref, refresh);
  }, { once: true });
  refresh();
}

export function arrangeToolbar(win, { single, controls }) {
  const doc = win.document;
  const get = id => doc.getElementById(id);
  const navbar = get("nav-bar");
  const target = single ? get("zen-sidebar-top-buttons") : navbar;
  if (single) {
    navbar.before(target);
  }
  let actions = get("nyro-actions");
  if (!actions) {
    actions = doc.createXULElement("hbox");
    actions.id = "nyro-actions";
    actions.setAttribute("align", "center");
    actions.setAttribute("skipintoolbarset", "true");
    const bookmarks = doc.createXULElement("toolbarbutton");
    bookmarks.id = "nyro-bookmarks";
    bookmarks.className = "toolbarbutton-1";
    bookmarks.setAttribute("data-l10n-id", "library-bookmarks-menu");
    bookmarks.setAttribute("aria-haspopup", "true");
    bookmarks.addEventListener("command", () => win.BookmarkingUI.showSubView(bookmarks));
    const traffic = doc.createXULElement("hbox");
    traffic.append(doc.createXULElement("label"));
    traffic.id = "nyro-traffic";
    traffic.setAttribute("data-l10n-id", "nyro-traffic-tooltip");
    actions.append(traffic, bookmarks);
    attachMeter(win, traffic);
  }
  const footer = single && get("zen-sidebar-foot-buttons");
  (footer || navbar).append(actions);
  const bookmarks = get("nyro-bookmarks");
  const extensions = get("unified-extensions-button");
  if (extensions) {
    bookmarks.before(extensions);
    extensions.hidden = false;
  }
  actions.append(get("PanelUI-button"));
  const dots = Services.prefs.getBoolPref("nyro.appearance.dots", true);
  if (dots) {
    target.prepend(controls);
  } else {
    target.append(controls);
  }
}

// Use native overflow without changing saved toolbar placements.
export function installExtensionMenu(win) {
  const { CustomizableUI } = ChromeUtils.importESModule(
    "moz-src:///browser/components/customizableui/CustomizableUI.sys.mjs"
  );
  const pref = "nyro.toolbar.extensionsMenuOnly";
  const areas = [CustomizableUI.AREA_NAVBAR, "zen-sidebar-top-buttons"];
  const doc = win.document;
  const panel = win.gUnifiedExtensions;
  let queued = false;
  const sync = () => {
    queued = false;
    if (win.closed) {
      return;
    }
    const hide = Services.prefs.getBoolPref(pref, true) &&
      !doc.documentElement.hasAttribute("customizing");
    for (const area of areas) {
      const widgets = CustomizableUI.getWidgetIdsInArea(area)
        .filter(id => CustomizableUI.isWebExtensionWidget(id))
        .map(id => CustomizableUI.getWidget(id)?.forWindow(win)?.node)
        .filter(Boolean);
      if (!widgets.length) {
        continue;
      }
      if (!hide) {
        for (const node of widgets) {
          if (node.hasAttribute("nyro-overflow")) {
            node.removeAttribute("nyro-overflow");
            panel._maybeMoveWidgetNodeBack(node.id);
          }
        }
      } else if (widgets.some(node => !node.closest("#overflowed-extensions-list"))) {
        panel.onToolbarVisibilityChange(area, false);
        for (const node of widgets) {
          node.setAttribute("nyro-overflow", "true");
        }
      }
    }
  };
  const schedule = () => {
    if (!queued) {
      queued = true;
      win.queueMicrotask(sync);
    }
  };
  const listener = {
    onWidgetAfterDOMChange(node) {
      if (node?.ownerDocument === doc && CustomizableUI.isWebExtensionWidget(node.id)) {
        schedule();
      }
    },
    onWidgetUnderflow(node) {
      if (node?.ownerDocument === doc && CustomizableUI.isWebExtensionWidget(node.id)) {
        schedule();
      }
    },
  };
  CustomizableUI.addListener(listener);
  Services.prefs.addObserver(pref, schedule);
  win.addEventListener("aftercustomization", schedule);
  win.addEventListener("customizationstarting", schedule);
  win.addEventListener("ZenCompactMode:LayoutUpdate", schedule);
  win.addEventListener("unload", () => {
    Services.prefs.removeObserver(pref, schedule);
    CustomizableUI.removeListener(listener);
  }, { once: true });
  schedule();
}
