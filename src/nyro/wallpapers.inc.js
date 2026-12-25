    const selected = Services.prefs.getStringPref(PREF_SELECTED_WALLPAPER, "");
    if (selected.startsWith("firefox-") || selected === "Wrexham" ||
        records.some(r => r.category === "firefox" && r.title === selected)) {
      this.store.dispatch(ac.SetPref("newtabWallpapers.wallpaper", "blue-purple"));
    }
    records = records.filter(r => r.category !== "firefox" && r.title !== "blue-purple");
    records.unshift({
      id: "b33cf5ec-52c4-4220-be05-1a3d4c998443",
      title: "blue-purple",
      theme: "dark",
      category: "abstracts",
      fluent_id: "newtab-wallpaper-abstract-blue-purple",
      wallpaperUrl: "chrome://branding/content/blue-purple.avif",
      attribution: {
        name: { string: "Martin Martz", url: "https://unsplash.com/@martz90" },
        webpage: { string: "Unsplash", url: "https://unsplash.com/photos/a-blue-and-purple-background-with-wavy-shapes-1hg6NpO0kIk" },
      },
    });
