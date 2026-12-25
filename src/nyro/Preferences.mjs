// SPDX-License-Identifier: MPL-2.0
const parent = {
  paneGeneral: "general", paneSearch: "search", paneAppearance: "appearance",
  paneTabsBrowsing: "tabs", paneLanguages: "language", paneTranslations: "language",
  paneCustomHomepage: "paneHome", paneHistory: "panePrivacy", paneEtp: "panePrivacy",
  paneEtpCustomize: "panePrivacy", paneConnectionSecurity: "panePrivacy", paneDnsOverHttps: "panePrivacy",
  paneNotifications: "panePermissionsData", paneVpnSiteRules: "panePrivacy",
  paneManageAddresses: "panePasswordsAutofill", paneManagePayments: "panePasswordsAutofill",
  paneManagePersonalInfo: "panePasswordsAutofill",
  paneProfiles: "nyro", profiles: "nyro", paneExperimental: "advanced",
};

export class Preferences {
  #window;
  #host;
  #browser;
  #loading;
  #request = 0;
  #address;

  constructor(win) {
    this.#window = win;
    this.#host = win.document.getElementById("nyro-native");
  }

  syncAppearance() {
    const doc = this.#browser?.contentDocument;
    if (!doc?.nodePrincipal.isSystemPrincipal || !doc.documentElement) {
      return;
    }
    const root = this.#window.document.documentElement;
    doc.documentElement.style.colorScheme = root.style.colorScheme;
    const style = this.#window.getComputedStyle(root);
    for (const token of ["card-background", "separator-color", "text-color", "muted-color",
      "button-background", "button-background-hover", "font-size-body", "font-size-small"]) {
      doc.documentElement.style.setProperty("--nyro-" + token, style.getPropertyValue("--zen-settings-" + token));
    }
  }

  category(target) {
    const direct = [...this.#window.document.querySelectorAll(".zen-settings-category[data-native]")];
    const pane = target.split("-")[0];
    return direct.find(item => item.dataset.native === pane)?.dataset.pane ??
      parent[pane] ?? "general";
  }

  hide() {
    this.#request++;
    this.#host.hidden = true;
    this.#window.document.documentElement.removeAttribute("data-native-page");
    this.#window.document.getElementById("zen-settings-panes").hidden = false;
  }

  async show(target, { query, urlParams } = {}) {
    const doc = this.#window.document;
    const request = ++this.#request;
    doc.getElementById("zen-settings-panes").hidden = true;
    this.#host.hidden = false;
    const direct = doc.documentElement.dataset.pane === target.split("-")[0] && !query;
    doc.documentElement.toggleAttribute("data-native-page", direct);
    doc.getElementById("nyro-back").hidden = direct;
    const error = doc.getElementById("nyro-native-error");
    error.hidden = true;
    // Never use a caller-provided string as a URL for this privileged browser.
    const address = "about:preferences";
    const params = new this.#window.URLSearchParams();
    for (const [name, value] of Object.entries(urlParams ?? {})) {
      if (value !== undefined) {
        params.set(name, value);
      }
    }
    const url = address + (params.size ? "?" + params : "");
    try {
      if (url !== this.#address || !this.#browser?.isConnected) {
        this.#browser?.remove();
        this.#address = url;
        this.#loading = this.#load(url);
      }
      const win = await this.#loading;
      if (request !== this.#request) {
        return;
      }
      if (!win.document.nodePrincipal.isSystemPrincipal ||
          win.document.documentURI.split(/[?#]/)[0] !== address) {
        throw new Error("Unexpected preferences document");
      }
      win.document.documentElement.toggleAttribute("nyro-direct", direct);
      if (query) {
        const search = win.gSearchResultsPane;
        search.searchInput.value = query;
        await search.searchFunction({ target: search.searchInput });
      } else {
        await win.gotoPref(target);
      }
    } catch (reason) {
      if (request === this.#request) {
        this.#browser?.remove();
        error.hidden = false;
        doc.getElementById("nyro-back").hidden = false;
        doc.documentElement.removeAttribute("data-native-page");
      }
      throw reason;
    }
  }

  #load(url) {
    const win = this.#window;
    const browser = win.document.createXULElement("browser");
    this.#browser = browser;

    browser.setAttribute("flex", "1");
    browser.setAttribute("disablehistory", "true");

    this.#host.append(browser);
    return new Promise((resolve, reject) => {
      const event = "Initialized";
      const timer = win.setTimeout(() => reject(new Error("Settings failed to initialize")), 12000);
      const ready = () => {
        if (browser.currentURI?.spec.split(/[?#]/)[0] !== url.split("?")[0]) {
          return;
        }
        win.clearTimeout(timer);
        browser.removeEventListener(event, ready, true);
        const child = browser.contentWindow;
        try {
          if (!child.document.nodePrincipal.isSystemPrincipal ||
              child.document.documentURI.split(/[?#]/)[0] !== "about:preferences") {
            throw new Error("Unexpected preferences document");
          }
          child.document.documentElement.setAttribute("nyro-embedded", "");
          child.windowUtils.loadSheetUsingURIString(
            "chrome://browser/content/nyro/embedded.css", Ci.nsIDOMWindowUtils.AUTHOR_SHEET
          );
          this.syncAppearance();
          resolve(child);
        } catch (error) {
          reject(error);
        }
      };
      browser.addEventListener(event, ready, true);
      browser.setAttribute("src", url);
    });
  }
}
