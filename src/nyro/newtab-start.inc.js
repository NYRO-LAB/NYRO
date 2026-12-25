      // Only the bundled wallpaper has a trusted URL before Activity Stream starts.
      const doc = this.contentWindow.document;
      const prefs = Services.prefs.getBranch("browser.newtabpage.activity-stream.newtabWallpapers.");
      if (Services.prefs.getBoolPref("browser.newtabpage.enabled", true) &&
          prefs.getBoolPref("enabled", true) && prefs.getBoolPref("user.enabled", false) &&
          prefs.getStringPref("wallpaper", "") === "blue-purple" &&
          !PrivateBrowsingUtils.isContentWindowPrivate(this.contentWindow)) {
        doc.documentElement.setAttribute("nyro-start-art", "");
        const wallpaper = new this.contentWindow.Image();
        wallpaper.src = "chrome://branding/content/blue-purple.avif";
        wallpaper.decode().catch(() => {});
      }
