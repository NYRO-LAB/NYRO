/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this file,
 * You can obtain one at http://mozilla.org/MPL/2.0/. */

/* eslint-disable consistent-return */

const lazy = {};

XPCOMUtils.defineLazyPreferenceGetter(
  lazy,
  "COMPACT_MODE_FLASH_DURATION",
  "zen.view.compact.toolbar-flash-popup.duration",
  800
);

XPCOMUtils.defineLazyPreferenceGetter(
  lazy,
  "COMPACT_MODE_FLASH_ENABLED",
  "zen.view.compact.toolbar-flash-popup",
  true
);

XPCOMUtils.defineLazyPreferenceGetter(
  lazy,
  "COMPACT_MODE_SHOW_SIDEBAR_AND_TOOLBAR_ON_HOVER",
  "zen.view.compact.show-sidebar-and-toolbar-on-hover",
  true
);

// Distance (in CSS pixels) the mouse can travel past the window bounds after
// leaving the window before the hovered element is collapsed
XPCOMUtils.defineLazyPreferenceGetter(
  lazy,
  "COMPACT_MODE_OUTSIDE_WINDOW_HORIZONTAL_OFFSET",
  "zen.view.compact.outside-window-edge-offset.horizontal",
  250
);

XPCOMUtils.defineLazyPreferenceGetter(
  lazy,
  "COMPACT_MODE_OUTSIDE_WINDOW_VERTICAL_OFFSET",
  "zen.view.compact.outside-window-edge-offset.vertical",
  150
);

XPCOMUtils.defineLazyServiceGetter(
  lazy,
  "zenMouseTracker",
  "@mozilla.org/zen/mouse-tracker;1",
  Ci.nsIZenMouseTracker
);

ChromeUtils.defineLazyGetter(lazy, "mainAppWrapper", () =>
  document.getElementById("zen-main-app-wrapper")
);

window.gZenCompactModeManager = {
  _flashTimeouts: {},
  _removeHoverFrames: {},

  // Delay to avoid flickering when hovering over the sidebar
  HOVER_HACK_DELAY: Services.prefs.getIntPref(
    "zen.view.compact.hover-hack-delay",
    0
  ),

  preInit() {
    const prefs = Services.prefs;
    if (!prefs.getBoolPref("nyro.sidebar.migrated", false)) {
      const enabled = prefs.getBoolPref("zen.view.compact.enable-at-startup", false);
      const single = prefs.getBoolPref("zen.view.use-single-toolbar", true);
      const hide = enabled && (single || prefs.getBoolPref("zen.view.compact.hide-tabbar", true));
      const legacy = ["zen.view.compact.enable-at-startup", "zen.view.compact.hide-tabbar",
        "nyro.sidebar.push"].some(name => prefs.prefHasUserValue(name));
      if (legacy && !prefs.prefHasUserValue("nyro.sidebar.behavior")) {
        const auto = prefs.getBoolPref("nyro.sidebar.push", false) ? "push" : "overlay";
        prefs.setStringPref("nyro.sidebar.behavior", hide ? auto : "fixed");
      }
      if (legacy && !enabled) {
        prefs.setBoolPref("zen.view.compact.hide-toolbar", false);
      }
      prefs.setBoolPref("nyro.sidebar.migrated", true);
      prefs.clearUserPref("nyro.sidebar.push");
      prefs.clearUserPref("zen.view.compact.enable-at-startup");
    }
    this._canDebugLog = Services.prefs.getBoolPref(
      "zen.view.compact.debug",
      false
    );
  },

  init() {
    this.addMouseActions();
    this._trackSidebarResize();

    const tabIsRightObserver = this._updateSidebarIsOnRight.bind(this);
    Services.prefs.addObserver(
      "zen.tabs.vertical.right-side",
      tabIsRightObserver
    );

    const outsideMouseTrackerExitObserver =
      this._onOutsideMouseTrackerExit.bind(this);
    Services.obs.addObserver(
      outsideMouseTrackerExitObserver,
      "zen-mouse-tracker:exited"
    );

    window.addEventListener(
      "unload",
      () => {
        this._stopTrackingMouseOutsideWindow();
        Services.obs.removeObserver(
          outsideMouseTrackerExitObserver,
          "zen-mouse-tracker:exited"
        );
        Services.prefs.removeObserver(
          "zen.tabs.vertical.right-side",
          tabIsRightObserver
        );
      },
      { once: true }
    );

    gZenUIManager.addPopupTrackingAttribute(this.sidebar);
    gZenUIManager.addPopupTrackingAttribute(
      document.getElementById("zen-appcontent-navbar-wrapper")
    );

    this.addHasPolyfillObserver();

    // Clear hover states when window state changes (minimize, maximize, etc.)
    window.addEventListener("sizemodechange", () =>
      this._clearAllHoverStates()
    );

    // Hide any element kept open by the outside mouse tracking as soon as the
    // window loses focus
    window.addEventListener("deactivate", () => this._collapseTrackedElement());

    SessionStore.promiseAllWindowsRestored.then(() => {
      if (window.closed) {
        return;
      }
      const update = () => this.updateLayout();
      for (const name of ["nyro.sidebar.behavior", "zen.view.compact.hide-toolbar",
        "zen.view.use-single-toolbar", "zen.view.sidebar-expanded"]) {
        Services.prefs.addObserver(name, update);
        window.addEventListener("unload", () => Services.prefs.removeObserver(name, update), { once: true });
      }
      update();
    });
  },

  log(...args) {
    if (this._canDebugLog) {
      // eslint-disable-next-line no-console
      console.debug("[Zen Compact Mode]", ...args);
    }
  },

  get preference() {
    return document.documentElement.getAttribute("zen-compact-mode") === "true";
  },

  get sidebarBehavior() {
    return Services.prefs.getStringPref("nyro.sidebar.behavior", "fixed");
  },

  get canHideSidebar() {
    return ["push", "overlay"].includes(this.sidebarBehavior);
  },

  _trackSidebarResize() {
    let browser;
    let paintAhead;
    let settle;
    const stopPaintingAhead = () => {
      paintAhead?.cancel();
      paintAhead = null;
      browser?.parentElement?.removeAttribute("nyro-paint-ahead");
    };
    const reset = () => {
      clearTimeout(settle);
      stopPaintingAhead();
      browser?.removeAttribute("nyro-viewport");
      browser = null;
    };
    const transition = event => {
      if (event.target !== this.sidebar || event.pseudoElement ||
          !["margin-left", "margin-right"].includes(event.propertyName)) {
        return;
      }
      if (event.type === "transitionrun") {
        reset();
        if (!document.documentElement.hasAttribute("nyro-push") ||
            !gBrowser.selectedBrowser?.isRemoteBrowser) {
          return;
        }
        browser = gBrowser.selectedBrowser;
        browser.setAttribute("nyro-viewport", "");
        const slide = this.sidebar.getAnimations().find(a => a.transitionProperty === event.propertyName);
        if (slide) {
          paintAhead = this._prepareViewport(browser, slide);
        }
      } else if (browser) {
        stopPaintingAhead();
        // The last content paint can arrive after the chrome transition.
        clearTimeout(settle);
        settle = setTimeout(reset, 150);
      }
    };
    for (const type of ["transitionrun", "transitionend", "transitioncancel"]) {
      this.sidebar.addEventListener(type, transition);
    }
    gBrowser.tabContainer.addEventListener("TabSelect", reset);
    for (const type of ["ZenCompactMode:LayoutUpdate", "sizemodechange", "fullscreen", "unload"]) {
      window.addEventListener(type, reset);
    }
  },

  _prepareViewport(browser, slide) {
    const stack = browser.parentElement;
    if (!stack?.classList.contains("browserStack") || slide.startTime === null) {
      return null;
    }
    const margin = slide.transitionProperty === "margin-left" ? "marginLeft" : "marginRight";
    const keys = slide.effect.getKeyframes();
    const start = parseFloat(keys[0][margin]);
    const end = parseFloat(keys.at(-1)[margin]);
    if (!Number.isFinite(start) || !Number.isFinite(end) || start === end) {
      return null;
    }
    // Let the page reflow ahead of the clip without moving either visible edge early.
    const current = parseFloat(getComputedStyle(this.sidebar)[margin]);
    const target = stack.getBoundingClientRect().width + current - end;
    const {duration, easing, delay} = slide.effect.getTiming();
    if (!(duration > 0) || !(delay > 0) || !Number.isFinite(target)) {
      return null;
    }
    stack.setAttribute("nyro-paint-ahead", "");
    const resize = browser.animate(
      {width: [target - (start - end) + "px", target + "px"]},
      {duration, easing, delay: delay - Math.min(delay, duration / 5), fill: "both"}
    );
    resize.startTime = slide.startTime;
    return resize;
  },

  get canHideToolbar() {
    return Services.prefs.getBoolPref("zen.view.compact.hide-toolbar", false) &&
      !(Services.prefs.getBoolPref("zen.view.use-single-toolbar") &&
        Services.prefs.getBoolPref("zen.view.sidebar-expanded"));
  },

  updateLayout() {
    // Upstream hover handlers still read these attributes.
    const active = !gZenVerticalTabsManager.hidesTabsToolbar &&
      (this.canHideSidebar || this.canHideToolbar);
    const changed = this.preference !== active;
    this._stopTrackingMouseOutsideWindow();
    this.sidebar.removeAttribute("zen-user-show");
    this.sidebar.removeAttribute("nyro-paired");
    document.getElementById("zen-appcontent-navbar-wrapper").removeAttribute("nyro-paired");
    Services.prefs.setBoolPref("zen.view.compact.hide-tabbar", this.canHideSidebar);
    lazy.mainAppWrapper.setAttribute("zen-compact-mode", active);
    document.documentElement.setAttribute("zen-compact-mode", active);
    window.dispatchEvent(new CustomEvent("ZenCompactMode:LayoutUpdate"));
    if (changed) {
      if (active) {
        ZenHasPolyfill.connectObserver(this.sidebarObserverId);
      } else {
        ZenHasPolyfill.disconnectObserver(this.sidebarObserverId);
      }
      window.dispatchEvent(new CustomEvent("ZenCompactMode:Toggled", { detail: active }));
    }
  },

  get sidebarIsOnRight() {
    if (typeof this._sidebarIsOnRight !== "undefined") {
      return this._sidebarIsOnRight;
    }
    this._sidebarIsOnRight = Services.prefs.getBoolPref(
      "zen.tabs.vertical.right-side"
    );
    return this._sidebarIsOnRight;
  },

  get sidebar() {
    return gNavToolbox;
  },

  addHasPolyfillObserver() {
    const attributes = [
      "panelopen",
      "open",
      "breakout-extend",
      "zen-floating-urlbar",
    ];
    this.sidebarObserverId = ZenHasPolyfill.observeSelectorExistence(
      this.sidebar,
      [
        {
          selector:
            ":where([panelopen], [open], [breakout-extend])" +
            ":not(#urlbar[zen-floating-urlbar='true']):not(tab):not(.zen-compact-mode-ignore)",
        },
      ],
      "zen-compact-mode-active",
      attributes
    );
    this.toolbarObserverId = ZenHasPolyfill.observeSelectorExistence(
      document.getElementById("zen-appcontent-navbar-wrapper"),
      [
        {
          selector:
            ":where([panelopen], [open], #urlbar:focus-within, [breakout-extend])" +
            ":not(.zen-compact-mode-ignore)",
        },
      ],
      "zen-compact-mode-active",
      attributes
    );
    // Always connect this observer, we need it even if compact mode is disabled
    ZenHasPolyfill.connectObserver(this.toolbarObserverId);
  },

  flashSidebarIfNecessary(aInstant = false) {
    // This function is called after exiting DOM fullscreen mode,
    // so we do a bit of a hack to re-calculate the URL height
    if (aInstant) {
      gZenVerticalTabsManager.recalculateURLBarHeight();
    }
    if (
      !aInstant &&
      this.preference &&
      lazy.COMPACT_MODE_FLASH_ENABLED &&
      !gZenGlanceManager._animating
    ) {
      this.flashSidebar();
    }
  },

  _updateSidebarIsOnRight() {
    this._sidebarIsOnRight = Services.prefs.getBoolPref(
      "zen.tabs.vertical.right-side"
    );
  },

  toggleSidebar() {
    if (this.canHideSidebar) {
      this.sidebar.toggleAttribute("zen-user-show");
    }
  },

  get hideAfterHoverDuration() {
    if (this._hideAfterHoverDuration) {
      return this._hideAfterHoverDuration;
    }
    return Services.prefs.getIntPref(
      "zen.view.compact.toolbar-hide-after-hover.duration"
    );
  },

  get hoverableElements() {
    return [
      {
        element: this.sidebar,
        screenEdge: this.sidebarIsOnRight ? "right" : "left",
        keepHoverDuration: Services.prefs.getIntPref(
          "zen.view.compact.sidebar-keep-hover.duration"
        ),
      },
      {
        element: document.getElementById("zen-appcontent-navbar-wrapper"),
        screenEdge: "top",
      },
      {
        element: gZenVerticalTabsManager.actualWindowButtons,
      },
    ];
  },

  flashSidebar(duration = lazy.COMPACT_MODE_FLASH_DURATION) {
    let tabPanels = document.getElementById("tabbrowser-tabpanels");
    if (!tabPanels.matches("[zen-split-view='true']")) {
      this.flashElement(this.sidebar, duration, this.sidebar.id);
    }
  },

  flashElement(element, duration, id, attrName = "flash-popup") {
    if (this._flashTimeouts[id]) {
      clearTimeout(this._flashTimeouts[id]);
    } else {
      requestAnimationFrame(() =>
        this._setElementExpandAttribute(element, true, attrName)
      );
    }
    const timer = this._flashTimeouts[id] = setTimeout(() => {
      window.requestAnimationFrame(() => {
        if (this._flashTimeouts[id] !== timer) {
          return;
        }
        this._setElementExpandAttribute(element, false, attrName);
        this._flashTimeouts[id] = null;
      });
    }, duration);
  },

  clearFlashTimeout(id) {
    clearTimeout(this._flashTimeouts[id]);
    this._flashTimeouts[id] = null;
  },

  _setElementExpandAttribute(element, value, attr = "zen-has-hover") {
    const kVerifiedAttributes = [
      "zen-has-hover",
      "has-popup-menu",
      "zen-compact-mode-active",
    ];
    const isToolbar = element.id === "zen-appcontent-navbar-wrapper";
    if (attr === "zen-has-hover" && (isToolbar || element === this.sidebar)) {
      const other = isToolbar ? this.sidebar : document.getElementById("zen-appcontent-navbar-wrapper");
      other.toggleAttribute("nyro-paired", value && this.canHideSidebar && this.canHideToolbar &&
        lazy.COMPACT_MODE_SHOW_SIDEBAR_AND_TOOLBAR_ON_HOVER);
    }
    this.log("Setting", attr, "to", value, "on element", element?.id);
    if (value) {
      if (attr === "zen-has-hover") {
        if (element === gZenVerticalTabsManager.actualWindowButtons) {
          window.addEventListener(
            "mouseover",
            event => {
              if (
                event.target.closest(".titlebar-buttonbox-container") ===
                gZenVerticalTabsManager.actualWindowButtons
              ) {
                return;
              }
              this._setElementExpandAttribute(
                gZenVerticalTabsManager.actualWindowButtons,
                false
              );
            },
            { once: true }
          );
        } else {
          element.setAttribute("zen-has-implicit-hover", "true");
        }
      }
      element.setAttribute(attr, "true");
      if (
        isToolbar &&
        ((gZenVerticalTabsManager._hasSetSingleToolbar &&
          (element.hasAttribute("should-hide") ||
            document.documentElement.hasAttribute("zen-has-bookmarks"))) ||
          (this.preference &&
            Services.prefs.getBoolPref("zen.view.compact.hide-toolbar") &&
            !gZenVerticalTabsManager._hasSetSingleToolbar))
      ) {
        gBrowser.tabpanels.setAttribute("has-toolbar-hovered", "true");
      }
    } else {
      if (attr === "zen-has-hover") {
        if (element === this._outsideTrackedElement) {
          this._stopTrackingMouseOutsideWindow();
        }
        element.removeAttribute("zen-has-implicit-hover");
        gURLBar.updateTextOverflow();
      }
      element.removeAttribute(attr);
      // Only remove if none of the verified attributes are present
      if (
        isToolbar &&
        !kVerifiedAttributes.some(verifiedAttr =>
          element.hasAttribute(verifiedAttr)
        )
      ) {
        gBrowser.tabpanels.removeAttribute("has-toolbar-hovered");
      }
    }
  },

  addMouseActions() {
    gURLBar.addEventListener("mouseenter", event => {
      this.log("Mouse entered URL bar:", event.target);
      if (event.target.closest("#urlbar[zen-floating-urlbar]")) {
        this._hasHoveredUrlbar = true;
      }
    });

    for (let i = 0; i < this.hoverableElements.length; i++) {
      let target = this.hoverableElements[i].element;
      let pendingEnter = null;
      let isHovering = false;

      // Add the attribute on startup if the mouse is already over the element
      if (target.matches(":hover")) {
        this._setElementExpandAttribute(target, true);
      }

      const onEnter = event => {
        isHovering = true;
        // A re-entry can land between the leave timeout and its next paint.
        window.cancelAnimationFrame(this._removeHoverFrames[target.id]);
        this.clearFlashTimeout("has-hover" + target.id);
        if (target.hasAttribute("zen-has-hover")) {
          return;
        }
        if (pendingEnter) {
          clearTimeout(pendingEnter);
        }
        pendingEnter = setTimeout(() => {
          pendingEnter = null;
          if (!isHovering) {
            return;
          }
          if (event.target.closest("panel")) {
            return;
          }
          if (
            document.documentElement.getAttribute(
              "supress-primary-adjustment"
            ) === "true" ||
            this._hasHoveredUrlbar ||
            target.hasAttribute("zen-has-hover")
          ) {
            return;
          }
          this._setElementExpandAttribute(target, true);
        }, this.HOVER_HACK_DELAY);
      };

      const onLeave = event => {
        isHovering = false;
        if (AppConstants.platform == "macosx") {
          const buttonRect = window.windowUtils.getBoundsWithoutFlushing(
            gZenVerticalTabsManager.actualWindowButtons
          );
          const MAC_WINDOW_BUTTONS_X_BORDER = buttonRect.width + buttonRect.x;
          const MAC_WINDOW_BUTTONS_Y_BORDER = buttonRect.height + buttonRect.y;
          if (
            event.clientX < MAC_WINDOW_BUTTONS_X_BORDER &&
            event.clientY < MAC_WINDOW_BUTTONS_Y_BORDER &&
            event.clientX > buttonRect.x &&
            event.clientY > buttonRect.y
          ) {
            return;
          }
        }

        // See bug https://bugzilla.mozilla.org/show_bug.cgi?id=1979340 and issue https://github.com/zen-browser/desktop/issues/7746.
        // If we want the toolbars to be draggable, we need to make sure to check the hover state after a short delay.
        // This is because the mouse is left to be handled natively so firefox thinks the mouse left the window for a split second.
        setTimeout(() => {
          if (isHovering || target.matches(":hover")) {
            return;
          }
          if (pendingEnter) {
            clearTimeout(pendingEnter);
            pendingEnter = null;
            return;
          }

          if (
            event.explicitOriginalTarget?.closest?.(
              "#urlbar[zen-floating-urlbar]"
            ) ||
            (document.documentElement.getAttribute(
              "supress-primary-adjustment"
            ) === "true" &&
              gZenVerticalTabsManager._hasSetSingleToolbar) ||
            (event.type === "dragleave" &&
              event.explicitOriginalTarget !== target &&
              target.contains?.(event.explicitOriginalTarget))
          ) {
            return;
          }

          if (this._isTabBeingDragged) {
            return;
          }

          if (
            !target.hasAttribute("zen-has-implicit-hover") &&
            !target.hasAttribute("zen-has-hover")
          ) {
            return;
          }

          if (
            this.hoverableElements[i].keepHoverDuration &&
            !this._hasHoveredUrlbar &&
            target.hasAttribute("zen-has-hover")
          ) {
            this.flashElement(
              target,
              this.hoverableElements[i].keepHoverDuration,
              "has-hover" + target.id,
              "zen-has-hover"
            );
          } else {
            this._removeHoverFrames[target.id] = window.requestAnimationFrame(
              () => {
                if (!isHovering && !target.matches(":hover")) {
                  this._setElementExpandAttribute(target, false);
                }
              }
            );
          }
        }, this.HOVER_HACK_DELAY);
      };

      target.addEventListener("mouseover", onEnter);
      target.addEventListener("dragover", onEnter);

      target.addEventListener("mouseleave", onLeave);
      target.addEventListener("dragleave", onLeave);
    }

    document.documentElement.addEventListener("mouseleave", event => {
      setTimeout(() => {
        const screenEdgeCrossed = this._getCrossedEdge(
          event.pageX,
          event.pageY
        );
        if (!screenEdgeCrossed) {
          return;
        }
        for (let entry of this.hoverableElements) {
          if (screenEdgeCrossed !== entry.screenEdge) {
            continue;
          }
          const target = entry.element;
          const boundAxis =
            entry.screenEdge === "right" || entry.screenEdge === "left"
              ? "y"
              : "x";
          if (
            !this._positionInBounds(
              boundAxis,
              target,
              event.pageX,
              event.pageY,
              7
            )
          ) {
            continue;
          }
          window.cancelAnimationFrame(this._removeHoverFrames[target.id]);

          if (!this._trackMouseOutsideWindow(entry.screenEdge, target)) {
            // We can't track the mouse position outside of the window on
            // this platform, fall back to hiding after a fixed duration
            this.flashElement(
              target,
              this.hideAfterHoverDuration,
              "has-hover" + target.id,
              "zen-has-hover"
            );
          }
          document.addEventListener(
            "mousemove",
            () => {
              if (target.matches(":hover")) {
                return;
              }
              // Closing the element also stops the outside mouse tracking
              this._setElementExpandAttribute(target, false);
              this.clearFlashTimeout("has-hover" + target.id);
            },
            { once: true }
          );
        }
      }, this.HOVER_HACK_DELAY);
    });

    gURLBar.addEventListener("mouseleave", () => {
      setTimeout(() => {
        setTimeout(() => {
          requestAnimationFrame(() => {
            delete this._hasHoveredUrlbar;
          });
        }, 10);
      }, 0);
    });
  },

  _getCrossedEdge(
    posX,
    posY,
    element = document.documentElement,
    maxDistance = 10
  ) {
    const targetBox = element.getBoundingClientRect();
    posX = Math.max(targetBox.left, Math.min(posX, targetBox.right));
    posY = Math.max(targetBox.top, Math.min(posY, targetBox.bottom));
    return ["top", "bottom", "left", "right"].find((edge, i) => {
      const distance = Math.abs((i < 2 ? posY : posX) - targetBox[edge]);
      return distance <= maxDistance;
    });
  },

  _positionInBounds(axis = "x", element, x, y, error = 0) {
    const bBox = element.getBoundingClientRect();
    if (axis === "y") {
      return bBox.top - error < y && y < bBox.bottom + error;
    }
    return bBox.left - error < x && x < bBox.right + error;
  },

  _trackMouseOutsideWindow(screenEdge, target) {
    this._stopTrackingMouseOutsideWindow();
    const maxEdgeOffset =
      screenEdge === "left" || screenEdge === "right"
        ? lazy.COMPACT_MODE_OUTSIDE_WINDOW_HORIZONTAL_OFFSET
        : lazy.COMPACT_MODE_OUTSIDE_WINDOW_VERTICAL_OFFSET;
    try {
      lazy.zenMouseTracker.registerWindow(window, screenEdge, maxEdgeOffset);
    } catch (e) {
      // The platform can't track the global mouse position (e.g. Linux)
      return false;
    }
    this._outsideTrackedElement = target;
    this.clearFlashTimeout("has-hover" + target.id);
    window.requestAnimationFrame(() => {
      if (this._outsideTrackedElement === target) {
        this._setElementExpandAttribute(target, true);
      }
    });
    return true;
  },

  _stopTrackingMouseOutsideWindow() {
    const target = this._outsideTrackedElement;
    if (!target) {
      return;
    }
    this._outsideTrackedElement = null;
    lazy.zenMouseTracker.unregisterWindow(window);
  },

  _collapseTrackedElement() {
    const target = this._outsideTrackedElement;
    if (!target) {
      return;
    }
    // Closing the element also unregisters us from the mouse tracker
    this._setElementExpandAttribute(target, false);
    this.clearFlashTimeout("has-hover" + target.id);
  },

  _onOutsideMouseTrackerExit(subject) {
    if (subject === window) {
      this._collapseTrackedElement();
    }
  },

  _clearAllHoverStates() {
    this._stopTrackingMouseOutsideWindow();
    // Clear hover attributes from all hoverable elements
    for (let entry of this.hoverableElements) {
      const target = entry.element;
      if (
        target &&
        !target.matches(":hover") &&
        target.hasAttribute("zen-has-hover")
      ) {
        this._setElementExpandAttribute(target, false);
        this.clearFlashTimeout("has-hover" + target.id);
      }
    }
  },

  isSidebarPotentiallyOpen() {
    return (
      this.sidebar.hasAttribute("zen-user-show") ||
      this.sidebar.hasAttribute("zen-has-hover") ||
      this.sidebar.hasAttribute("zen-has-empty-tab")
    );
  },

  async _onTabOpen(tab, inBackground, beforeRouteResult = {}) {
    const isSidebarHidden = this.canHideSidebar && !this.isSidebarPotentiallyOpen();

    if (
      inBackground &&
      (isSidebarHidden || beforeRouteResult.isRouteFound) &&
      Services.prefs.getBoolPref("zen.view.compact.show-background-tab-toast", true) &&
      !gZenGlanceManager._animating &&
      !this._nextTimeWillBeActive
    ) {
      const isTabRoutedToCurrentSpace =
        beforeRouteResult.targetRoute === gZenWorkspaces.activeWorkspace;
      // Do not show the toast if the sidebar is not hidden and
      // the tab is being routed to the current space
      if (!isSidebarHidden && isTabRoutedToCurrentSpace) {
        return;
      }

      let messageId = "zen-background-tab-opened-toast";
      let toastOptions = {
        button: {
          id: "zen-open-background-tab-button",
          command: () => {
            const targetWindow = window.parent || window;
            targetWindow.gBrowser.selectedTab = tab;
            gZenUIManager.hideToast(messageId);
          },
        },
      };

      if (beforeRouteResult.isRouteFound && !isTabRoutedToCurrentSpace) {
        messageId = "zen-space-routing-tab-routed-toast";
        toastOptions = {
          l10nArgs: { targetWorkspace: beforeRouteResult.targetWorkspaceName },
        };
      }

      gZenUIManager.showToast(messageId, toastOptions);
    }
    delete this._nextTimeWillBeActive;
  },
};

document.addEventListener(
  "MozBeforeInitialXULLayout",
  () => {
    gZenCompactModeManager.preInit();
  },
  { once: true }
);
