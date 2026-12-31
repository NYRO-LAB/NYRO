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

zen-settings-window-language = Sprog i { -brand-short-name }
zen-settings-window-language-note = Hvis du ændrer sproget, kan det blive lettere for websteder at spore dig.
zen-settings-window-language-more =
    .label = Flere sprog…
zen-settings-window-website-languages = Foretrukne sprog til websteder
zen-settings-window-website-languages-button = Vælg…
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
nyro-dislikes = Vis antal “Synes ikke godt om” på YouTube
nyro-dislikes-description = Skøn fra Return YouTube Dislike. Sender id’et for hver video, du åbner, til returnyoutubedislikeapi.com. Er slået fra i private vinduer.
nyro-preview = Testversion · Manuelle opdateringer
nyro-import = Importér fra Zen
nyro-preload = Forudindlæs sider
nyro-preload-description = Tillad websteder at indlæse linket indhold, før du klikker.
nyro-protection = Vis skjoldet i adressefeltet
nyro-protection-description = Se blokerede sporingsmekanismer og undtagelser for dette websted.
nyro-profiles = Profiler og import
nyro-local = Dine profiler
nyro-new-profile = Ny profil
nyro-current = Aktiv
nyro-switch = Sæt som standard
nyro-profile-details =
    .aria-label = Detaljer for "{ $name }"
    .title = Profil detaljer
nyro-rename = Omdøb
nyro-launch = Åbn i et nyt vindue
nyro-remove = Slet…
nyro-folder-profile = Profilmappe
nyro-folder-cache = Lokal mappe
nyro-folder-open = Åbn
nyro-profile-in-use = Denne profil er allerede åben.
nyro-profile-protected = Denne profil er stadig nødvendig og kan ikke slettes.
nyro-profile-error = Profil handlingen kunne ikke afsluttes.
nyro-profile-conflict = Profil listen er ændret. Genstart NYRO for at opdatere den.
nyro-restart-group = Genstart
nyro-restart-nyro = Gælder for alle åbne vinduer
nyro-restart-safe = Uden udvidelser…
nyro-restart = Genstart
nyro-switched = Afslut NYRO helt og åbn det igen for at bruge "{ $name }".
nyro-source-label = Zen profil
nyro-standard = Standard
nyro-target = Importér til din standardprofil i NYRO
nyro-target-description = Tilføj data uden at erstatte dine. Cookies og logninger forbliver adskilte.
nyro-data = Vælg data…
nyro-instructions = Luk Zen og vælg, hvad du skal overføre fra "{ $name }".
nyro-no-source = Ingen Zen profil fundet. Vælg en mappe manuelt.
nyro-choose = Bladre…
nyro-bookmarks = Bogmærker og mapper
nyro-history = Browserhistorik
nyro-spaces = Arbejdsområder, fastgjorte og åbne faneblade
nyro-spaces-description = Tilgængeligt efter genstart. Webadresser kan indeholde personlige data. Browseren kan indlæse disse sider ved start.
nyro-appearance = Farver, korn, værktøjslinjer og fanebladsposition
nyro-excluded = Du forbliver logget ind på dine konti i NYRO. Cookies, adgangskoder, formulardata og websitetilgængelighed fra Zen importeres aldrig.
nyro-passwords = Gemte adgangskoder
nyro-passwords-note = Importér adgangskoder separat fra en fil. Adgangskoder i CSV-filer er læsbar som ren tekst.
nyro-password-manager = Adgangskodestyrer
nyro-cancel = Annuller
nyro-start = Importér
nyro-confirm = Bekræft valg
nyro-summary = Importér de valgte data til din standardprofil "{ $target }"? Eksisterende indgange vil blive bevaret. Valgte indstillinger erstatter de tilsvarende indstillinger i NYRO.
nyro-working = Importering af data…
nyro-done = Importering afsluttet. Nogle indstillinger træder i kraft efter genstart.
nyro-done-spaces = Importen er klar. Luk NYRO, og åbn det igen for at se dine arbejdsområder og faneblade.
nyro-nothing = Ingen nye indgange eller matchende indstillinger fundet.
nyro-close = Luk
nyro-invalid = Vælg en lokal Zen-profilmappe.
nyro-busy = Luk Zen og andre profilvinduer og prøv igen.
nyro-wrong-profile = Åbn din standard NYRO-profil først. Hvis du netop har valgt den, genstart NYRO.
nyro-pending = En import af arbejdsområder venter. Genstart NYRO først.
nyro-missing = Profil mangler nogle af de valgte data. Ændr dit valg.
nyro-failed = Import kunne ikke afsluttes. Indgange, der allerede er tilføjet, bevares. Tjek mappebeskyttelser og tilgængeligt plads.
nyro-nav-appearance = Udseende
nyro-nav-advanced = Betjening og ydeevne
nyro-nav-links = Links og forhåndsvisninger
nyro-nav-home = Hjem og nye faneblade
nyro-nav-files = Hentninger og filer
nyro-nav-privacy = Privatliv og sikkerhed
nyro-nav-passwords = Adgangskoder og automatisk udfyldning
nyro-nav-permissions = Tilladelser og webstedsdata
nyro-nav-accessibility = Tilgængelighed
nyro-nav-sync = Konto og synkronisering
nyro-tabs-browsing = Forhåndsvisning af faneblade, grupper og browsing
nyro-search-details = Adresseforslag og søgeforkortelser
nyro-language-details = Browser sprog, oversættelser og ordbøger
nyro-hardware-note = Sluk anbefalede ydeevneindstillinger for at ændre dette.
nyro-memory = Frigør ubrugt hukommelse
nyro-memory-description = Frigør hukommelse i NYRO og de åbne faneblade. Det kan give en kort pause.
nyro-memory-release = Frigør hukommelse
nyro-memory-running = Frigør hukommelse…
nyro-memory-done = Færdig. Alle faneblade forbliver åbne.
nyro-memory-error = Kunne ikke frigøre hukommelse.
nyro-audio-label = Lydindikator på faneblade
nyro-audio-note = Klik på højttaleren for at slå lyden fra på fanebladet.
nyro-audio-wave =
    .label = Diskret bølge
nyro-audio-strong =
    .label = Tydelig bølge
nyro-audio-badge =
    .label = Rundt ikon
nyro-audio-standard =
    .label = Standard
nyro-audio-animate = Animér lydbølgen
nyro-audio-animate-note = Bølgen bevæger sig selv når Windows-animationer er reduceret.
nyro-window-style = Farver, vinduer og afstand
nyro-scheme = Browserens farveskema
nyro-system =
    .label = System
nyro-light =
    .label = Lys
nyro-dark =
    .label = Mørk
nyro-auto =
    .label = Automatisk
nyro-raised = Skygger under siden og det aktive faneblad
nyro-dots = Tre farvede vinduesknapper
nyro-space-background = Aktuelt arbejdsområdes baggrund
nyro-pattern = Tekstur
nyro-pattern-none =
    .label = Ingen
nyro-pattern-grain =
    .label = Korn
nyro-texture = Teksturintensitet
nyro-opacity = Baggrundsfarves gennemsigtighed
nyro-gap = Marginal omkring siden
nyro-radius = Hjørneradius
nyro-web-style = Website-farver
nyro-layout-type-header = Sidepanel og faneblade
nyro-layout-type = Adressefelt og faneblade
nyro-layout-type-single = I sidepanel
nyro-layout-type-multiple = Adresse øverst
nyro-layout-type-collapsed = Kun ikoner
nyro-newtab-top = Placer knappen til nyt faneblad øverst, når den vises
nyro-clear-tabs = Vis knappen til at rydde faneblade
nyro-tab-scroll = Vis knappen til at rulle op til det valgte faneblad
nyro-pin-bg = Vis en baggrund bag ikonerne for foretrukne sider
nyro-address = Adressefelt og delt visning
nyro-domain = Vis kun domænet i sidepanel
nyro-pane-bars = Brug en separat værktøjslinje for hvert panel i delt visning
nyro-full-url = Vis fulde URL'er i disse værktøjsliner
nyro-tint = Færgestil delt visningsværktøjsliner
nyro-tint-description = Hver værktøjslinje tager farven fra sin side.
nyro-autohide = Skjul værktøjslinjer automatisk
nyro-autohide-bar = Skjul øverste værktøjslinje
nyro-autohide-both = Vis begge linjer sammen ved vindueskanten
nyro-autohide-move = Animér sidepanel
nyro-autohide-motion-note = Gælder for dette sidepanel selv når Windows-animationer er reduceret.
nyro-autohide-flash = Vis kort sidepanelet ved skift af faneblad
nyro-autohide-toast = Giv besked om nye faneblade i baggrunden
nyro-backdrop-note = Tilgængeligt når Windows understøtter gennemsigtighed for dette vindue.
nyro-native-error = Dette afsnit kunne ikke indlæses. Vælg det igen for at genforsøge.
nyro-back = Tilbage
nyro-all-results = Søg på hjemmeside, sikkerheds- og kontingstillinger også
nyro-extensions-menu-only = Vis kun udvidelsesikoner i udvidelsesmenuen
nyro-traffic = Vis netværks hastighed
nyro-traffic-note = Hastighed for download ↓ og upload ↑ i alle NYRO-vinduer (Mbit/s). Måles kun, når funktionen er slået til.
nyro-sidebar = Sidepaneladfærd
nyro-fixed =
    .label = Altid synligt
nyro-overlay =
    .label = Vis oven på siden
nyro-push =
    .label = Skub siden til side
nyro-fixed-note = Fanebladene bliver ved siden af websiden.
nyro-overlay-note = Ved vinduets kant åbnes fanebladene over websiden.
nyro-push-note = Fanebladene skubber websiden til side. Den øverste værktøjslinje bliver på sin plads.
nyro-fonts = Skrifttyper, tekststørrelse og zoom
nyro-glass = Brug Windows-gennemsigtighed i vinduet
nyro-autohide-bar-note = Tilgængeligt med adressefelt øverst.

nyro-routes = Åbn link i Arbejdsområder
nyro-routes-external = Link fra andre programmer
nyro-routes-recent = Seneste Arbejdsområde
nyro-routes-add = Tilføj regel
nyro-routes-contains = URL indeholder
nyro-routes-equal = URL er lig
nyro-routes-regex = Regulært udtryk
nyro-routes-match =
    .aria-label = Betingelse
nyro-routes-reference =
    .aria-label = Adresse eller mønster
nyro-routes-target =
    .aria-label = Målarbejdsområde
nyro-routes-save = Gem
nyro-routes-remove = Fjern
nyro-routes-invalid = Det regulære udtryk er ugyldigt.

nyro-backup = Overfør indstillinger
nyro-backup-local = Gem eller indlæs profilens indstillinger som en lokal JSON-fil.
nyro-backup-excludes = Uden cookies, adgangskoder, historik og bogmærker.
nyro-backup-export = Eksportér
nyro-backup-all = Vælg alle grupper
nyro-backup-home = Startsider
nyro-backup-width = Sidepanelets bredde
nyro-backup-review = Gennemgå ændringerne. Importér kun filer, du har tillid til.
nyro-backup-saved = Indstillingerne er gemt.
nyro-backup-error = Overførsel mislykkedes. Tjek filen og dit valg.
nyro-backup-skipped = Oversprungne elementer ({ $count })
nyro-backup-undo = Fortryd
nyro-backup-undone = Importen er fortrudt.
nyro-backup-optional = Vælg enkeltvis
nyro-backup-delete = Kan slette gemte data, når du afslutter.
nyro-backup-on = Til
nyro-backup-off = Fra
nyro-backup-import-title = Importér indstillinger
nyro-backup-export-title = Eksportér indstillinger
nyro-backup-incomplete = Nogle ændringer kunne ikke fortrydes. Tjek dine indstillinger.
nyro-show-tab-memory = Vis hukommelsesforbrug, når markøren er over et faneblad
