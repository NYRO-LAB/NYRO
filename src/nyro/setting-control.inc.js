    if (this.ownerDocument.documentElement.hasAttribute("nyro-embedded") &&
        (this.parentElement?.matches("setting-group > moz-fieldset") ||
         (this.slot === "nested" && this.parentElement?.localName === "moz-toggle"))) {
      if (control === "moz-checkbox") {
        control = "moz-toggle";
      }
      if (control === "moz-toggle" || control === "moz-select") {
        controlProps[".inputLayout"] = "inline-end";
      }
    }
