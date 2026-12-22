    // SPDX-License-Identifier: MPL-2.0
    // Route browser UI and typed preferences URLs, never web-originated loads.
    if (typeof url === "string" && params?.triggeringPrincipal?.isSystemPrincipal &&
        /^(about:preferences|about:settings)(?:[?#]|$)/i.test(url) &&
        ["current", "tab", "tabshifted", "window"].includes(where)) {
      const { ZenSettings } = ChromeUtils.importESModule("resource:///modules/zen/settings/ZenSettings.sys.mjs");
      const address = new URL(url);
      const name = address.hash.slice(1);
      const pane = name && "pane" + name[0].toUpperCase() + name.slice(1);
      ZenSettings.handleOpenPreferences(pane, {
        urlParams: address.search ? Object.fromEntries(address.searchParams) : undefined,
      });
      return;
    }
