// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/.
// Utility to register JSWindowActors

import { ActorManagerParent } from "resource://gre/modules/ActorManagerParent.sys.mjs";

/**
 * Fission-compatible JSProcess implementations.
 * Each actor options object takes the form of a ProcessActorOptions dictionary.
 * Detailed documentation of these options is in dom/docs/ipc/jsactors.rst,
 * available at https://firefox-source-docs.mozilla.org/dom/ipc/jsactors.html
 */
let JSPROCESSACTORS = {
  NYROTabMemory: {
    child: { esModuleURI: "resource:///actors/NYROTabMemoryChild.sys.mjs" },
    safeForUntrustedWebProcess: true,
  },
};

/**
 * Fission-compatible JSWindowActor implementations.
 * Detailed documentation of these options is in dom/docs/ipc/jsactors.rst,
 * available at https://firefox-source-docs.mozilla.org/dom/ipc/jsactors.html
 */
let JSWINDOWACTORS = {
  ZenContentHandler: {
    parent: {
      esModuleURI: "resource:///actors/ZenContentHandlerParent.sys.mjs",
    },
    child: {
      esModuleURI: "resource:///actors/ZenContentHandlerChild.sys.mjs",
      events: {
        mousedown: {
          capture: true,
        },
        keydown: {
          capture: true,
        },
        click: {
          capture: true,
        },
      },
    },
    remoteTypes: ["web", "file"],
    safeForUntrustedWebProcess: true,
  },
  ZenBrowserToolbar: {
    parent: {
      esModuleURI: "resource:///actors/ZenBrowserToolbarParent.sys.mjs",
    },
    child: {
      esModuleURI: "resource:///actors/ZenBrowserToolbarChild.sys.mjs",
      events: {
        DOMContentLoaded: {},
      },
    },
    messageManagerGroups: ["browsers"],
    safeForUntrustedWebProcess: true,
  },
  ZenWindowDrag: {
    parent: {
      esModuleURI: "resource:///actors/ZenWindowDragParent.sys.mjs",
    },
    child: {
      esModuleURI: "resource:///actors/ZenWindowDragChild.sys.mjs",
      events: {
        mousedown: {
          mozSystemGroup: true,
        },
      },
    },
    messageManagerGroups: ["browsers"],
    remoteTypes: ["web", "file"],
    safeForUntrustedWebProcess: true,
    enablePreference: "zen.view.drag-window-from-content",
  },
  NYRODislikes: {
    parent: {
      esModuleURI: "resource:///actors/NYRODislikesParent.sys.mjs",
    },
    child: {
      esModuleURI: "resource:///actors/NYRODislikesChild.sys.mjs",
      events: {
        DOMContentLoaded: {},
        pagehide: { capture: true, createActor: false },
        pageshow: { capture: true },
        visibilitychange: { capture: true },
        // Dispatched by YouTube itself, so these events are untrusted.
        "yt-navigate-start": {
          capture: true,
          createActor: false,
          wantUntrusted: true,
        },
        "yt-navigate-finish": {
          capture: true,
          wantUntrusted: true,
        },
      },
    },
    matches: ["https://www.youtube.com/*"],
    messageManagerGroups: ["browsers"],
    remoteTypes: ["web"],
    safeForUntrustedWebProcess: true,
    enablePreference: "nyro.youtube.dislikes",
    onPreferenceChanged(enabled) {
      if (!enabled && Cu.isESModuleLoaded(this.parent.esModuleURI)) {
        ChromeUtils.importESModule(this.parent.esModuleURI).clearDislikes();
      }
    },
  },
};

if (!Services.appinfo.inSafeMode) {
  JSWINDOWACTORS.ZenBoosts = {
    parent: {
      esModuleURI: "resource:///actors/ZenBoostsParent.sys.mjs",
    },
    child: {
      esModuleURI: "resource:///actors/ZenBoostsChild.sys.mjs",
    },
    safeForUntrustedWebProcess: true,
    remoteTypes: ["web", "file"],
    enablePreference: "zen.boosts.enabled",
  };
}

export let gZenActorsManager = {
  init() {
    ActorManagerParent.addJSProcessActors(JSPROCESSACTORS);
    ActorManagerParent.addJSWindowActors(JSWINDOWACTORS);
  },
};
