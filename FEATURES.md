# NYRO for Windows

## Tabs and Spaces

- Keep the sidebar open, let it float over the page, or have it push the page aside. A small arrow marks the collapsed edge. The top toolbar stays in place.
- Choose which side holds the tabs. Move the address bar into the sidebar to put extensions, bookmarks and the main menu at the bottom. The Spaces button switches to an icon.
- Click Spaces to switch workspaces. Right-click it to edit or move a space, or to clean up tabs. Keyboard shortcuts still work. The divider appears when the first Essential is visible.
- Group tabs in folders, pin them, or place two pages side by side. **Links & previews** has rules for sending links to specific spaces.
- Essential icons are 20 px. Click the audio indicator to mute a tab. The optional wave animates during playback without sampling audio.

## Appearance

**Settings → Appearance** controls colors, gradients, grain, transparency, page spacing, corner radius, shadows and the window buttons. The settings window follows the active workspace. Use the search field to find a setting or open a matching category.

F11 keeps the page frame and rounded corners. When a website enters fullscreen, NYRO shows the domain and an exit button near the bottom of the screen.

New tabs use a bundled [wallpaper by Martin Martz](https://unsplash.com/photos/a-blue-and-purple-background-with-wavy-shapes-1hg6NpO0kIk). Use the pencil button to change or remove it. NYRO prepares the next built-in tab in advance.

## Toolbar and extensions

Firefox extensions use the standard add-on system and signature checks. Pinned extensions appear in the extensions menu by default. Change this in **Appearance** to restore their saved positions. The NYRO icon opens the main menu, including browser tools. Print, save, find and zoom shortcuts still work.

The optional network meter shows download and upload rates across NYRO windows. Hover for units. It reads aggregate socket counters and starts at zero.

## Profiles and import

Open **Profiles & Import** to choose a default profile, open a profile folder or manage existing profiles. The active profile appears first.

1. Close Zen and open your default NYRO profile.
2. Select your Zen profile. If it is missing, choose its folder manually.
3. Click **Choose data…** and select bookmarks, history, Spaces or appearance. All choices start unchecked.
4. Confirm the import. Restart NYRO to load imported Spaces, pins and tabs. Restoring tabs may load websites.

NYRO adds data to the existing profile. It preserves local bookmarks and Spaces when you import again. Appearance settings you select can replace local values. The importer skips missing and duplicate profile folders and limits page spacing to 16 px.

Zen cookies, sign-ins, website storage, form data, container tabs and extension data stay out of the import. Existing NYRO cookies remain in place. The password manager has a separate file import. Password CSV files contain readable passwords.

## Language

The Windows preview offers 41 interface languages under **Settings → Language** and defaults to German. Each language includes NYRO’s settings, toolbar labels and About dialog. The new translations are preliminary and may need language review. Some Windows launcher errors are still in German.

Local page and selection translation remains available. NYRO omits the AI menus, Mods, Integrations, Mini windows and container controls.

## Privacy and memory

[Privacy preferences](prefs/nyro-privacy.yaml) lock telemetry, daily usage reports, studies and automatic crash submissions off. NYRO also blocks requests to the Mozilla telemetry and crash submission hosts. Settings search excludes the data collection controls.

Typing in the address bar does not send partial searches to a search provider. The new tab shortcut reads the clipboard only on Ctrl+click. Captive portal detection starts disabled. Site protection lists, add-on updates, media components, push services, websites and extensions may still use the network.

Content processes start on demand. The 384 MiB budget per process applies to decoded images. Unused image surfaces can expire after 20 seconds. NYRO has no fixed per-tab RAM limit. **Controls & performance → Free memory** requests a one-time cleanup. An empty startup window can also request one after 15 seconds of idle time. See [measurements and limitations](docs/windows-preview.md#memory-measurements).

## Windows installation and updates

The per-user installer registers NYRO for HTTP, HTTPS, HTM and HTML. Choose **Settings → General → Make NYRO default** to open Windows default apps. Setup leaves your current default in place.

Installed builds check GitHub Releases once at startup and when you select **About NYRO → Check for updates**. An available update opens a notification. You control the download and can follow its progress in About NYRO. NYRO checks the signature before offering **Restart** and again before running Setup silently. Windows may show an unknown publisher warning because the preview lacks an Authenticode certificate.

## Known issues and longer-term work

- YouTube occasionally shows a sign-in prompt. Local session tests have not reproduced it. Compare CPU and RAM using the same codec, resolution, profile and extensions.
- Test OmeTV with real camera hardware. Synthetic devices cover selection and video output only.
- Protected playback on Netflix requires a working Widevine integration on Windows.
- Review translations and remaining upstream strings. Test clean installations, interrupted updates and reinstalls on additional machines.
- Evaluate broader settings and extension import, an independent Gecko build and a future Android version based on GeckoView.
