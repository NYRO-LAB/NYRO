// SPDX-License-Identifier: MPL-2.0
gZenStartup.promiseInitialized.then(async () => {
  const profile = PathUtils.profileDir;
  if (profile !== Services.env.get("NYRO_SESSION_TEST_PROFILE") ||
      !/\\check-[0-9a-f]{32}\\profile$/i.test(profile)) {
    return;
  }
  const file = PathUtils.join(profile, "report.json");
  const report = await IOUtils.exists(file)
    ? await IOUtils.readJSON(file) : { profile, runs: [], failures: [] };
  try {
    // Seed once so a restart cannot mask lost cookies.
    const expected = [];
    for (const site of ["nyro-account.invalid", "nyro-video.invalid"]) {
      for (const host of ["." + site, "www." + site]) {
        for (const sameSite of [Ci.nsICookie.SAMESITE_LAX, Ci.nsICookie.SAMESITE_STRICT, Ci.nsICookie.SAMESITE_NONE]) {
          for (const httpOnly of [true, false]) {
            const name = (httpOnly ? "__Secure-" : "") + "nyro-test-" + expected.length;
            expected.push({ site, host, name, sameSite, httpOnly });
          }
        }
      }
    }
    if (!report.runs.length) {
      report.userAgent = window.navigator.userAgent;
      for (const { host, name, sameSite, httpOnly } of expected) {
        const result = Services.cookies.add(
          host, "/", name, "example", true, httpOnly, false,
          Date.now() + 86400000, {}, sameSite, Ci.nsICookie.SCHEME_HTTPS, false
        );
        if (result.result !== Ci.nsICookieValidation.eOK) {
          throw new Error("Cannot seed test cookie " + name);
        }
      }
    }
    const missing = expected.filter(({ site, host, name, sameSite, httpOnly }) =>
      !Services.cookies.getCookiesFromHost("www." + site, {}, true).some(cookie =>
        cookie.host === host && cookie.name === name && !cookie.isSession &&
        cookie.isSecure && cookie.isHttpOnly === httpOnly && cookie.sameSite === sameSite &&
        cookie.expiry > Date.now()));
    const port = Number(Services.env.get("NYRO_SESSION_TEST_PORT"));
    if (!Number.isInteger(port) || port < 1 || port > 65535) throw new Error("Invalid test port");
    const tab = gBrowser.selectedTab;
    const context = tab.userContextId;
    const origin = "http://127.0.0.1:" + port;
    gBrowser.loadURI(Services.io.newURI(origin + "/watch?v=1"), {
      triggeringPrincipal: Services.scriptSecurityManager.getSystemPrincipal(),
    });
    for (let i = 0; i < 150 && !["lost", "retained"].includes(gBrowser.selectedBrowser.contentTitle); i++) {
      await new Promise(resolve => window.setTimeout(resolve, 50));
    }
    const sameTab = gBrowser.selectedTab === tab && tab.userContextId === context &&
      gBrowser.selectedBrowser.currentURI.spec === origin + "/watch?v=2" &&
      gBrowser.selectedBrowser.contentTitle === "retained";
    if (!sameTab) report.failures.push("Same-tab session failed");
    if (Services.env.get("NYRO_TEST_FAKE_CAMERA") === profile) {
      // Consent is limited to loopback and synthetic devices.
      Services.prefs.setBoolPref("media.navigator.streams.fake", true);
      Services.prefs.setStringPref("media.getusermedia.fake-camera-name", "NYRO synthetic camera");
      if (!Services.prefs.getBoolPref("media.navigator.streams.fake")) {
        throw new Error("Synthetic capture unavailable");
      }
      const local = tab.linkedBrowser.contentPrincipal;
      if (local.origin !== origin || !sameTab) throw new Error("Unexpected test origin");
      gBrowser.loadURI(Services.io.newURI(origin + "/capture"), {
        triggeringPrincipal: Services.scriptSecurityManager.getSystemPrincipal(),
      });
      for (let i = 0; i < 180 && !/^capture-|^no-frame/.test(gBrowser.selectedBrowser.contentTitle); i++) {
        await new Promise(resolve => window.setTimeout(resolve, 50));
        const notice = window.PopupNotifications.getNotification("webRTC-shareDevices", tab.linkedBrowser);
        if (notice) {
          if (i % 40 === 4) {
            window.focus();
            tab.linkedBrowser.focus();
            notice.reshow();
          }
          const prompt = document.getElementById("webRTC-shareDevices-notification");
          const items = [...prompt.querySelectorAll('menupopup menuitem')].map(node => node.label);
          const synthetic = items.includes("NYRO synthetic camera") &&
            items.every(text => ["NYRO synthetic camera", "Default Audio Device"].includes(text));
          report.prompt = {items: items.length, synthetic, hidden: prompt.hidden, button: !!prompt.button,
            dismissed: notice.dismissed, active: document.hasFocus(), panel: window.PopupNotifications.panel.state};
          if (synthetic && !prompt.hidden && tab.linkedBrowser.contentPrincipal.origin === origin &&
              Services.prefs.getBoolPref("media.navigator.streams.fake") && i % 20 === 0) {
            prompt.button.click();
          }
        }
      }
      report.capture = gBrowser.selectedBrowser.contentTitle;
      if (report.capture !== "capture-ok") report.failures.push("Fake camera test: " + report.capture);
    }
    const build = Services.appinfo.appBuildID;
    report.runs.push({
      build, sameTab,
      launch: !report.runs.length ? "initial" : report.runs.at(-1).build === build ? "restart" : "update",
      retained: expected.length - missing.length, expected: expected.length,
      sameUA: window.navigator.userAgent === report.userAgent,
      cookieBehavior: Services.prefs.getIntPref("network.cookie.cookieBehavior", -1),
      sanitize: Services.prefs.getBoolPref("privacy.sanitize.sanitizeOnShutdown", false),
      private: Services.prefs.getBoolPref("browser.privatebrowsing.autostart", false),
    });
    if (missing.length) {
      report.failures.push("Missing or altered test cookies at run " +
        report.runs.length + ": " + missing.map(cookie => cookie.name).join(", "));
    }
  } catch (error) {
    report.failures.push(String(error));
  } finally {
    await IOUtils.writeJSON(file, report);
    Services.startup.quit(Ci.nsIAppStartup.eForceQuit);
  }
});
