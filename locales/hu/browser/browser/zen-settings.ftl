# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

zen-settings-window-title = 
    .title = Settings
zen-settings-window-restart-note = Takes effect after restarting { -brand-short-name }

## Sidebar

zen-settings-window-pane-general = General
zen-settings-window-pane-appearance = Appearance
zen-settings-window-pane-tabs = Tabs
zen-settings-window-pane-integrations = Integrations
zen-settings-window-pane-containers = Containers
zen-settings-window-pane-links = Links
zen-settings-window-pane-search = Search
zen-settings-window-pane-language = Language
zen-settings-window-pane-shortcuts = Shortcuts
zen-settings-window-pane-advanced = Advanced
zen-settings-window-filter = 
    .placeholder = Search
zen-settings-window-filter-results = Search Results
zen-settings-window-filter-no-results = No settings match your search.
zen-settings-window-filter-more = Search in More Settings
zen-settings-window-link-privacy = Privacy & Security
zen-settings-window-link-passwords = Passwords & Autofill
zen-settings-window-link-permissions = Permissions
zen-settings-window-link-accessibility = Accessibility
zen-settings-window-link-mods = Mods
zen-settings-window-link-more = More Settings
zen-settings-window-link-donate = Donate
zen-settings-window-link-about = About { -brand-short-name }

## General

zen-settings-window-default-browser = { -brand-short-name } works best as your default browser
zen-settings-window-default-browser-button = Set { -brand-short-name } as Default
zen-settings-window-startup-header = Startup
zen-settings-window-launch-on-login = Open { -brand-short-name } automatically when your computer starts up
zen-settings-window-restore-session = Open previous windows and tabs
zen-settings-window-continue-where-left-off = Continue where you left off
zen-settings-window-check-default-browser = Always check if { -brand-short-name } is your default browser
zen-settings-window-downloads-header = Downloads
zen-settings-window-download-location = Download location
zen-settings-window-download-location-other = 
    .label = Other…
zen-settings-window-download-location-ask = 
    .label = Ask every time
zen-settings-window-download-location-picker = Choose Download Folder
zen-settings-window-updates-header = Updates
zen-settings-window-update-version = Version { $version }
zen-settings-window-update-check = Check for Updates…
zen-settings-window-update-history = Update history
zen-settings-window-update-history-button = Show…

## Appearance

zen-settings-window-layout-header = Layout
zen-settings-window-layout = Toolbar layout
zen-settings-window-layout-single = Single toolbar
zen-settings-window-layout-multiple = Multiple toolbars
zen-settings-window-layout-collapsed = Collapsed sidebar
zen-settings-window-tabs-right = Show tabs on the right
zen-settings-window-newtab-button = Show the new tab button in the tab list
zen-settings-window-newtab-button-top = Keep the new tab button above the tabs
zen-settings-window-toolbar-tint = Tint pane toolbars with the page color
zen-settings-window-toolbar-tint-description = In split view, each pane’s toolbar takes the color of its page.
zen-settings-window-backdrop-header = Window
zen-settings-window-backdrop = Window backdrop
zen-settings-window-backdrop-description = The material Windows draws behind { -brand-short-name }’s windows
zen-settings-window-backdrop-mica = 
    .label = Mica
zen-settings-window-backdrop-mica-alt = 
    .label = Mica Alt
zen-settings-window-backdrop-acrylic = 
    .label = Acrylic

## Tabs

zen-settings-window-tabs-header = Behavior
zen-settings-window-tabs-links-in-tabs = Open links in tabs instead of new windows
zen-settings-window-tabs-switch-to-new = When opening links or media in a new tab, switch to it immediately
zen-settings-window-tabs-app-links-next-to-active = Open links from apps next to your active tab
zen-settings-window-tabs-recently-used-on-close = Go to the most recently used tab when closing a tab
zen-settings-window-tabs-close-on-back = Close a tab when going back with no history
zen-settings-window-tabs-warn-on-close = Ask before closing multiple tabs
zen-settings-window-tabs-warn-on-quit =
    { PLATFORM() ->
        [macos] Warn before quitting with ⌘Q
        [windows] Warn before quitting with Ctrl+Shift+Q
       *[other] Warn before quitting with Ctrl+Q
    }
zen-settings-window-ctrl-tab-header = Ctrl+Tab
zen-settings-window-tabs-ctrl-tab-recent = Cycle through tabs in recently used order
zen-settings-window-tabs-ctrl-tab-ignore-pending = Skip tabs that aren’t loaded
zen-settings-window-tabs-ctrl-tab-ignore-essentials = Skip Essentials
zen-settings-window-pinned-header = Pinned Tabs
zen-settings-window-pinned-restore = Restore pinned tabs to their pinned page on startup
zen-settings-window-pinned-separate-essentials = Keep separate Essentials for each container
zen-settings-window-integrations-description = Hover a pinned tab or an Essential to see what is new on it, read with that tab’s own session. Nothing is sent anywhere else.
zen-settings-window-integrations-enabled = Show live previews when hovering pinned tabs and Essentials
zen-settings-window-integrations-services-header = Services
zen-settings-window-integrations-calendar = Today’s events on Google Calendar tabs
zen-settings-window-integrations-gmail = Unread mail on Gmail tabs
zen-settings-window-integrations-notion = Recent pages on Notion tabs
zen-settings-window-integrations-figma = Recent files on Figma tabs
zen-settings-window-spaces-header = Spaces
zen-settings-window-spaces-sync-pinned-only = Only sync pinned tabs between windows
zen-settings-window-spaces-force-container = Switch to the space where a container is set as default when opening container tabs
zen-settings-window-spaces-hide-default-container = Hide the container indicator for a space’s default container

## Containers

zen-settings-window-containers-description = Containers keep cookies and logins separate. Drag to reorder them.
zen-settings-window-containers-add = Add Container…
zen-settings-window-containers-edit = 
    .title = Edit
zen-settings-window-containers-remove = 
    .title = Remove
zen-settings-window-containers-remove-title = Remove this container?
# Variables:
#   $count (Number): number of tabs that will be closed
zen-settings-window-containers-remove-body =
    { $count ->
        [one] Removing this container closes { $count } container tab.
       *[other] Removing this container closes { $count } container tabs.
    }
zen-settings-window-containers-remove-confirm = Remove
zen-settings-window-containers-remove-cancel = Cancel

## Links

zen-settings-window-little-header = Little { -brand-short-name }
zen-settings-window-little-description = Little { -brand-short-name } is a smaller, simpler { -brand-short-name } window, perfect for links from other apps or temporary links you don’t want in the main { -brand-short-name } window.
zen-settings-window-little-global-shortcut = Open Little { -brand-short-name } with its shortcut from any app
# Variables:
#   $shortcut (String): the keyboard shortcut, e.g. ⌥⌘N
zen-settings-window-little-global-shortcut-key = Open Little { -brand-short-name } when I press { $shortcut } in any app
zen-settings-window-little-external-links = Links from other apps open in Little { -brand-short-name }
zen-settings-window-glance-header = Glance
zen-settings-window-glance-description = Glance opens a link in a preview on top of the current tab. It’s perfect for quick lookups.
zen-settings-window-glance-trigger = Open Glance when clicking on links with { $shortcut } held
zen-settings-window-glance-external-links = Open Glance when clicking on links to other sites
zen-settings-window-glance-external-links-note = This only affects Essentials and pinned tabs
zen-settings-window-space-routing = Choose where links open inside { -brand-short-name }.
zen-settings-window-space-routing-button = Space Routing…

## Search

zen-settings-window-search-engine = Default search engine
zen-settings-window-search-suggestions = Show search suggestions
zen-settings-window-search-suggestions-private = Show search suggestions in private windows
zen-settings-window-site-search-key = Key that starts searching a site
zen-settings-window-site-search-key-description = Press it after typing a site or its keyword in the address bar.
zen-settings-window-site-search-key-tab = 
    .label = Tab
zen-settings-window-site-search-key-tab-or-space = 
    .label = Tab or Space
zen-settings-window-search-engines-header = Search Engines
zen-settings-window-search-engines-description = Type an engine’s keyword in the address bar to search with it. Turn an engine off to hide it from search.
zen-settings-window-search-keyword = 
    .placeholder = Keyword
    .aria-label = Keyword
zen-settings-window-search-engine-remove = 
    .title = Remove
zen-settings-window-search-add = Add Search Engine…
zen-settings-window-search-restore = Restore Defaults

## Language

zen-settings-window-language = A { -brand-short-name } nyelve
zen-settings-window-language-note = A nyelv módosítása megkönnyítheti a webhelyek számára a követését.
zen-settings-window-language-more =
    .label = További nyelvek…
zen-settings-window-website-languages = A webhelyek előnyben részesített nyelvei
zen-settings-window-website-languages-button = Kiválasztás…
zen-settings-window-translations-header = Translations
zen-settings-window-translations-enabled = Translate web pages
zen-settings-window-translations-offer = Offer to translate pages in other languages
zen-settings-window-translations-languages = Languages to always or never translate
zen-settings-window-translations-button = Translation Settings…
zen-settings-window-spelling-header = Spell check
zen-settings-window-spellcheck = Check your spelling as you type
zen-settings-window-dictionaries = Dictionaries
zen-settings-window-dictionaries-download = Download Dictionaries…

## Shortcuts

zen-settings-window-shortcuts-search = 
    .placeholder = Type a feature name or shortcut
zen-settings-window-shortcuts-header = Keyboard Shortcuts
zen-settings-window-shortcuts-description = Select a shortcut, then click its keys to record new ones. Press Delete to remove it or Escape to cancel.
zen-settings-window-shortcuts-customized = Your Shortcuts
zen-settings-window-shortcuts-conflict = 
    .aria-label = When a website uses the same shortcut
zen-settings-window-shortcuts-conflict-both = 
    .label = Use Both
zen-settings-window-shortcuts-conflict-zen = 
    .label = Prefer { -brand-short-name }
zen-settings-window-shortcuts-conflict-website = 
    .label = Prefer Website
zen-settings-window-shortcuts-conflict-both-description = Press a shortcut once to use the website’s shortcut. Press it twice to use { -brand-short-name }’s shortcut.
zen-settings-window-shortcuts-conflict-zen-description = When a website uses the same shortcut, { -brand-short-name }’s shortcut always runs.
zen-settings-window-shortcuts-conflict-website-description = When a website uses the same shortcut, the website’s shortcut always runs.
zen-settings-window-shortcuts-conflict-reserved-description = { -brand-short-name } always runs this shortcut, so websites can’t take it over.
zen-settings-window-shortcuts-reset-one = Reset Shortcut to Default
zen-settings-window-shortcuts-more = •••
    .title = More
zen-settings-window-shortcuts-menu-remove = 
    .label = Remove Shortcut
zen-settings-window-shortcuts-menu-reset-all = 
    .label = Reset All Shortcuts
zen-settings-window-shortcuts-menu-extensions = 
    .label = Extension Shortcuts…
zen-settings-window-shortcuts-unassigned = ---
zen-settings-window-shortcuts-recording = Press keys…
zen-settings-window-shortcuts-no-window = Open a { -brand-short-name } window to see and change its shortcuts.
zen-settings-window-shortcuts-no-results = No shortcuts match your search.

## Sync

zen-settings-window-sync-signed-out = Take { -brand-short-name } with you
zen-settings-window-sync-signed-out-description = Sign in to sync your spaces, bookmarks, passwords and more across devices.
zen-settings-window-sync-sign-in = Sign In…
zen-settings-window-sync-account-header = Account
zen-settings-window-sync-manage-account = Manage Account
zen-settings-window-sync-not-verified = This account needs to be verified
zen-settings-window-sync-login-failed = Sign in again to keep syncing
zen-settings-window-sync-sign-in-again = Sign In Again…
zen-settings-window-sync-header = Sync
zen-settings-window-sync-settings = Sync Settings…
zen-settings-window-dialog-done = Done
zen-settings-window-dialog-close = 
    .title = Close
    .aria-label = Close
zen-settings-window-sync-off = Sync is turned off
zen-settings-window-sync-turn-on = Turn On Sync…
zen-settings-window-sync-status = Status
zen-settings-window-sync-status-syncing = Syncing…
zen-settings-window-sync-status-never = Not synced yet
zen-settings-window-sync-status-just-now = Updated just now
# Variables:
#   $date (Date): when the last sync finished
zen-settings-window-sync-status-date = Updated { DATETIME($date, dateStyle: "medium", timeStyle: "short") }
zen-settings-window-sync-now = Sync Now
zen-settings-window-sync-engine-spaces = Spaces
zen-settings-window-sync-spaces-unpinned = Include unpinned tabs
zen-settings-window-sync-spaces-unpinned-description = Also sync the regular tabs of each space, not just your pinned tabs and folders.
zen-settings-window-sync-engine-bookmarks = Bookmarks
zen-settings-window-sync-engine-history = History
zen-settings-window-sync-engine-tabs = Open tabs
zen-settings-window-sync-engine-passwords = Passwords
zen-settings-window-sync-engine-addons = Add-ons
zen-settings-window-sync-engine-prefs = Settings
zen-settings-window-sync-note = Synced data is end-to-end encrypted.
zen-settings-window-sync-connect-device = Connect Another Device…
zen-settings-window-sync-sign-out = Sign Out…
zen-settings-window-sync-more = More Sync Settings…

## Advanced

zen-settings-window-browsing-header = Browsing
zen-settings-window-smooth-scroll = Use smooth scrolling
zen-settings-window-autoscroll = Use autoscrolling
zen-settings-window-caret-browsing = Always use the cursor keys to navigate within pages
zen-settings-window-find-as-you-type = Search for text when you start typing
zen-settings-window-media-header = Media
zen-settings-window-drm = Play DRM-controlled content
zen-settings-window-pip-toggle = Show picture-in-picture video controls
zen-settings-window-pip-auto = Enable picture-in-picture when you leave a video tab
zen-settings-window-window-header = Window
zen-settings-window-haptic-feedback = Haptic feedback when reordering tabs
zen-settings-window-drag-from-content = Drag the window from the top of the page
zen-settings-window-compact-flash-popup = Briefly show the toolbar when switching tabs in compact mode
zen-settings-window-performance-header = Performance
zen-settings-window-more-settings = More Settings…

## NYRO
nyro-dislikes = Nemtetszések megjelenítése a YouTube-on
nyro-dislikes-description = A Return YouTube Dislike becslése. Minden megnyitott videó azonosítóját elküldi ide: returnyoutubedislikeapi.com. Privát ablakokban ki van kapcsolva.
nyro-preview = Előzetes verzió · Kézi frissítések
nyro-import = Importálás a Zenből
nyro-preload = Oldalak előbetöltése
nyro-preload-description = Engedélyezze a weboldalaknak, hogy a hivatkozott tartalmat betöltse kattintás előtt.
nyro-protection = Pajzs megjelenítése a címsorban
nyro-protection-description = Lássa, mely követőket blokkolták és a kivételeket ehhez a weboldalhoz.
nyro-profiles = Profilok és importálás
nyro-local = Saját profilok
nyro-new-profile = Új profil
nyro-current = Aktív
nyro-switch = Beállítás alapértelmezettként
nyro-profile-details =
    .aria-label = A „{ $name }" részletei
    .title = Profilrészletek
nyro-rename = Nevezetének megváltoztatása
nyro-launch = Megnyitás új ablakban
nyro-remove = Törlés…
nyro-folder-profile = Profil mappa
nyro-folder-cache = Helyi mappa
nyro-folder-open = Megnyitás
nyro-profile-in-use = Ez a profil már nyitva van.
nyro-profile-protected = Ez a profil még szükséges és nem törölhető.
nyro-profile-error = A profilművelet nem sikerült befejezésre.
nyro-profile-conflict = A profillista megváltozott. Indítsa újra a NYRO-t a frissítéshez.
nyro-restart-group = Újraindítás
nyro-restart-nyro = Érvényes minden megnyitott ablakra
nyro-restart-safe = Kiterjesztések nélkül…
nyro-restart = Újraindítás
nyro-switched = A „{ $name }" használatához teljesen le kell zárnia a NYRO-t és újra kell indítania.
nyro-source-label = Zen profil
nyro-standard = Alapértelmezett
nyro-target = Importálás az alapértelmezett NYRO profilba
nyro-target-description = Adatok hozzáadása anélkül, hogy azokat törölne. A sütik és a bejelentkezések külön maradnak.
nyro-data = Adatok kiválasztása…
nyro-instructions = Zárja le a Zen-t és válassza ki, amit át szeretne venni a „{ $name }"-ből.
nyro-no-source = Nem talált Zen profilt. Válasszon kézzel egy mappát.
nyro-choose = Böngészés…
nyro-bookmarks = Könyvjelzők és mappák
nyro-history = Böngészési előzmények
nyro-spaces = Munkaterületek, rögzített lapok és nyitott weblapok
nyro-spaces-description = Elérhető újraindítás után. A webcímek tartalmazhatnak személyes adatokat. A böngésző betöltheti ezeket az oldalakat indítás során.
nyro-appearance = Színek, szemcsézettség, eszköztárak és lap elhelyezkedés
nyro-excluded = Folytatva a bejelentkezés állapotát a NYRO-ban a fiókokban. A Zen cookiei, jelszavai, űrlapadatok és weboldali tárolók soha nem importálódnak.
nyro-passwords = Mentett jelszavak
nyro-passwords-note = Importálás külön fájlból. A CSV fájlokban lévő jelszavak olvashatók szöveges formátumban.
nyro-password-manager = Jelszókezelő
nyro-cancel = Mégse
nyro-start = Importálás
nyro-confirm = Választás megerősítése
nyro-summary = Az importálás a alapértelmezett profilba „{ $target }"? A meglévő bejegyzések megmaradnak. A kiválasztott beállítások helyettesítik a NYRO-ban lévő megfelelő beállításokat.
nyro-working = Adatok importálása…
nyro-done = Importálás kész. Néhány beállítás csak újraindítás után lép hatályba.
nyro-done-spaces = Az importálás kész. Zárja le a NYRO-t, majd nyissa újra, hogy láthassa a munkaterületeit és lapjait.
nyro-nothing = Nem található új bejegyzés vagy egyező beállítás.
nyro-close = Bezárás
nyro-invalid = Válasszon egy helyi Zen profilmappát.
nyro-busy = Zárja le a Zen-t és a többi profilablakot, majd próbálja újra.
nyro-wrong-profile = Nyissa meg először az alapértelmezett NYRO profilját. Ha csak most választotta ki, újraindítsa a NYRO-t.
nyro-pending = A munkaterületek importálása függőben van. Előbb indítsa újra a NYRO böngészőt.
nyro-missing = A profil hiányzik néhány kiválasztott adatból. Változtassa meg a kiválasztást.
nyro-failed = Az importálás nem sikerült. A már hozzáadott bejegyzések megmaradnak. Ellenőrizze a mappa jogosultságait és a rendelkezésre álló helyet.
nyro-nav-appearance = Megjelenés
nyro-nav-advanced = Szabályozás és teljesítmény
nyro-nav-links = Hivatkozások és előnézetek
nyro-nav-home = Kezdőlap és új lapok
nyro-nav-files = Letöltések és fájlok
nyro-nav-privacy = Adatvédelem és biztonság
nyro-nav-passwords = Jelszavak és automatikus kitöltés
nyro-nav-permissions = Engedélyek és oldaladatok
nyro-nav-accessibility = Gyakorlati igények
nyro-nav-sync = Fiók és szinkronizálás
nyro-tabs-browsing = Lap előnézetek, csoportosítás és böngészés
nyro-search-details = Címsor ajánlások és keresési rövidítések
nyro-language-details = Böngésző nyelve, fordítások és szótárak
nyro-hardware-note = A javasolt teljesítménybeállítások kikapcsolása a módosításhoz.
nyro-memory = Használatlan memória felszabadítása
nyro-memory-description = A NYRO-ban és a nyitott lapokon lévő memória tisztítása. Ez rövid szünetet okozhat.
nyro-memory-release = Memória felszabadítása
nyro-memory-running = Memória felszabadítása…
nyro-memory-done = Befejezve. Minden lap nyitva marad.
nyro-memory-error = Nem sikerült felszabadítani a memóriát.
nyro-audio-label = Lap hangjelzője
nyro-audio-note = A lap elnémításához kattintson a hangszóróra.
nyro-audio-wave =
    .label = Finom hullám
nyro-audio-strong =
    .label = Erőteljes hullám
nyro-audio-badge =
    .label = Kerek ikon
nyro-audio-standard =
    .label = Alapértelmezett
nyro-audio-animate = Hanghullám animáció
nyro-audio-animate-note = A hullám mozog, még akkor is, ha a Windows animációit csökkentették.
nyro-window-style = Színek, ablakok és elosztás
nyro-scheme = A böngésző színsémája
nyro-system =
    .label = Rendszer
nyro-light =
    .label = Világos
nyro-dark =
    .label = Sötét
nyro-auto =
    .label = Automatikus
nyro-raised = A lapon és a kiválasztott lapon lévő árnyékok
nyro-dots = Három színes ablakvezérlő gomb
nyro-space-background = Jelenlegi munkaterület háttér
nyro-pattern = Textúra
nyro-pattern-none =
    .label = Nincs
nyro-pattern-grain =
    .label = Szemcsézettség
nyro-texture = Textúra intenzitás
nyro-opacity = Háttérszín átlátszósága
nyro-gap = A lapon lévő margó
nyro-radius = Sarkok körülménye
nyro-web-style = Weboldal színei
nyro-layout-type-header = Oldalsáv és lapok
nyro-layout-type = Címsor és lapok
nyro-layout-type-single = Az oldalsávon
nyro-layout-type-multiple = A címsor tetején
nyro-layout-type-collapsed = Csak ikonok
nyro-newtab-top = A új lap gomb megjelenítése a tetején, ha látható
nyro-clear-tabs = A lapok törlése gomb megjelenítése
nyro-tab-scroll = A kiválasztott lapra való görgetés gomb megjelenítése
nyro-pin-bg = Háttér megjelenítése az ikonok mögött a kedvenc oldalaknál
nyro-address = Címsor és felosztott nézet
nyro-domain = Csak a domain megjelenítése az oldalsávon
nyro-pane-bars = Egy külön eszköztár használata minden felosztott nézet ablakhoz
nyro-full-url = Teljes URL-k megjelenítése ezekben az eszköztárakban
nyro-tint = Színezés a felosztott nézet eszköztáraiban
nyro-tint-description = Minden eszköztár a saját oldalának színét veszi át
nyro-autohide = Eszköztárak automatikus elrejtése
nyro-autohide-bar = Feddje el a felső eszköztárat
nyro-autohide-both = Mutassa meg egyszerre mindkét sávot a ablak szélén
nyro-autohide-move = Animálja az oldalsávot
nyro-autohide-motion-note = Ez a beállítás érvényes az oldalsávon, még akkor is, ha a Windows animációit csökkentette.
nyro-autohide-flash = Röviden mutassa meg az oldalsávot a lapok váltásakor
nyro-autohide-toast = Értesítse a háttérben nyitott lapokról
nyro-backdrop-note = Elérhető, ha a Windows támogatja a translucensséget ebben az ablakban.
nyro-native-error = Ez a rész nem tölthető be. Válassza ki újra, hogy ismételje meg a próbát.
nyro-back = Vissza
nyro-all-results = Keresse a weboldalt, a biztonsági és fiókképzési beállításokat is
nyro-extensions-menu-only = Mutassa meg a kiterjesztés ikonjait csak a kiterjesztések menüben
nyro-traffic = Mutassa meg a hálózati sebességet
nyro-traffic-note = ↓ Letöltés és ↑ feltöltés sebessége mind az összes NYRO ablakban (Mbit/s). Csak akkor mérhető, ha engedélyezve van.
nyro-sidebar = Oldalsáv viselkedés
nyro-fixed =
    .label = Mindig látható
nyro-overlay =
    .label = Az oldal fölött
nyro-push =
    .label = Oldal eltolása
nyro-fixed-note = A lapok maradnak a oldal mellett.
nyro-overlay-note = Az ablak szélén a lapok megjelennek a oldal felett.
nyro-push-note = A lapok eltolják az oldalt. A felső eszköztár rögzített marad.
nyro-fonts = Betűtípusok, szövegméret és nagyítás
nyro-glass = Használja a Windows translucensségét az ablakban
nyro-autohide-bar-note = Elérhető a felső címsorral.

nyro-routes = Nyissa meg a linkeket Munkaterületekben
nyro-routes-external = Linkek más alkalmazásokból
nyro-routes-recent = Legutóbbi Munkaterület
nyro-routes-add = Szabály hozzáadása
nyro-routes-contains = Az URL tartalmazza
nyro-routes-equal = Az URL egyenlő
nyro-routes-regex = Reguláris kifejezés
nyro-routes-match =
    .aria-label = Feltétel
nyro-routes-reference =
    .aria-label = Cím vagy minta
nyro-routes-target =
    .aria-label = Cél munkaterület
nyro-routes-save = Mentés
nyro-routes-remove = Eltávolítás
nyro-routes-invalid = Érvénytelen reguláris kifejezés.

nyro-backup = Beállítások átvitele
nyro-backup-local = Mentse vagy töltse be a profil beállításait helyi JSON-fájlként.
nyro-backup-excludes = Sütik, jelszavak, előzmények és könyvjelzők nélkül.
nyro-backup-export = Exportálás
nyro-backup-all = Összes csoport kijelölése
nyro-backup-home = Kezdőlapok
nyro-backup-width = Oldalsáv szélessége
nyro-backup-review = Ellenőrizze a módosításokat. Csak megbízható fájlokat importáljon.
nyro-backup-saved = Beállítások mentve.
nyro-backup-error = Sikertelen átvitel. Ellenőrizze a fájlt és a kijelölést.
nyro-backup-skipped = Kihagyott elemek ({ $count })
nyro-backup-undo = Visszavonás
nyro-backup-undone = Importálás visszavonva.
nyro-backup-optional = Kiválasztás egyenként
nyro-backup-delete = Kilépéskor törölheti a mentett adatokat.
nyro-backup-on = Be
nyro-backup-off = Ki
nyro-backup-import-title = Beállítások importálása
nyro-backup-export-title = Beállítások exportálása
nyro-backup-incomplete = Egyes módosításokat nem sikerült visszavonni. Ellenőrizze a beállításokat.
nyro-show-tab-memory = Memóriahasználat megjelenítése, amikor a mutató egy lap fölé kerül
