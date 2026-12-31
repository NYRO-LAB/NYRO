    if (/^about:(?:newtab|home)(?:[?#]|$)/i.test(document.documentURI)) {
      document.l10n.setAttributes(
        this.#shadowRoot.querySelector(".search-handoff-button"),
        "newtab-search-box-handoff-input-no-engine"
      );
      document.l10n.setAttributes(
        this.#shadowRoot.querySelector(".fake-textbox"),
        "newtab-search-box-handoff-text-no-engine"
      );
      window.addEventListener("ContentSearchService", event => {
        if (event.detail.type === "ShowSearch" || event.detail.type === "DisableSearch") {
          this.handleEvent(event);
        }
      });
      return;
    }
