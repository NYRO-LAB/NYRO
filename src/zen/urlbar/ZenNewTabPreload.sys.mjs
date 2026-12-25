// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/.

const replace = "zen.urlbar.replace-newtab";

function syncPreloadDefault() {
  Services.prefs.getDefaultBranch("").setBoolPref(
    "browser.newtab.preload", !Services.prefs.getBoolPref(replace, false)
  );
}

export const ZenNewTabPreload = {
  init() {
    Services.prefs.addObserver(replace, syncPreloadDefault);
    syncPreloadDefault();
  },
};
