/* Any copyright is dedicated to the Public Domain.
   https://creativecommons.org/publicdomain/zero/1.0/ */

"use strict";

const kAboutURL =
  "chrome://browser/content/zen-components/windows/zen-about.xhtml";

function countAboutWindows() {
  let count = 0;
  for (const win of Services.wm.getEnumerator("Browser:About")) {
    if (!win.closed) {
      count++;
    }
  }
  return count;
}

async function closeAboutWindows() {
  for (const win of Services.wm.getEnumerator("Browser:About")) {
    if (!win.closed) {
      await BrowserTestUtils.closeWindow(win);
    }
  }
}

async function openZenAboutDialog() {
  // A task that failed midway may have left its window behind, and
  // openAboutDialog() would focus that one instead of opening a new one.
  await closeAboutWindows();
  const opened = BrowserTestUtils.domWindowOpenedAndLoaded(
    null,
    win => win.location.href == kAboutURL
  );
  openAboutDialog();
  const win = await opened;
  await win.document.l10n.ready;
  await TestUtils.waitForCondition(() => win.zenAboutDialog);
  return win;
}

registerCleanupFunction(closeAboutWindows);

add_task(async function test_about_window_opens_once() {
  const win = await openZenAboutDialog();
  const root = win.document.documentElement;
  is(
    root.getAttribute("windowtype"),
    "Browser:About",
    "NYRO owns the about window"
  );

  const version = win.document.getElementById("zen-about-version-text");
  ok(
    version.textContent.includes("0.1.0"),
    `Version label "${version.textContent}" names the display version`
  );
  const firefoxVersion = win.document.getElementById(
    "zen-about-firefox-version"
  );
  ok(
    firefoxVersion.textContent.includes(Services.appinfo.platformVersion),
    `Firefox label "${firefoxVersion.textContent}" names the engine version`
  );

  openAboutDialog();
  is(countAboutWindows(), 1, "Opening again reuses the existing window");

  await BrowserTestUtils.closeWindow(win);
  is(countAboutWindows(), 0, "The about window is gone after closing");
});

add_task(async function test_about_links() {
  const win = await openZenAboutDialog();
  const doc = win.document;

  is(
    doc.querySelector("#zen-about-community a").href,
    "https://github.com/zen-browser/desktop",
    "The upstream source link names its actual project"
  );
  ok(doc.querySelector('#zen-about-legal a[href="about:rights"]'), "Rights stay available");
  const tabOpened = BrowserTestUtils.waitForNewTab(
    gBrowser,
    "about:license",
    true
  );
  EventUtils.synthesizeMouseAtCenter(
    doc.querySelector('#zen-about-legal a[href="about:license"]'),
    {},
    win
  );
  const tab = await tabOpened;
  is(
    win.location.href,
    kAboutURL,
    "Clicking a link opens it in the browser instead of navigating the dialog"
  );

  BrowserTestUtils.removeTab(tab);
  await BrowserTestUtils.closeWindow(win);
});

add_task(async function test_about_preview() {
  const win = await openZenAboutDialog();
  const doc = win.document;
  ok(doc.querySelector('[data-l10n-id="nyro-about-manual"]'), "Manual update policy");
  ok(win.zenAboutDialog.buildInfo.includes(Services.appinfo.appBuildID), "Copy includes build ID");
  if (AppConstants.platform === "win") {
    for (const name of ["min", "max"]) {
      const button = doc.querySelector(".titlebar-" + name);
      ok(button.disabled, name + " is disabled in About");
      button.click();
      is(win.windowState, win.STATE_NORMAL, "About stays at its original size");
    }
  }
  await BrowserTestUtils.closeWindow(win);
});

add_task(async function test_about_escape_closes() {
  const win = await openZenAboutDialog();
  const closed = BrowserTestUtils.windowClosed(win);
  EventUtils.synthesizeKey("KEY_Escape", {}, win);
  await closed;
  is(countAboutWindows(), 0, "Escape closes the about window");
});
