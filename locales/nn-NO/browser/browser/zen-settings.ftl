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

zen-settings-window-language = Språk i { -brand-short-name }
zen-settings-window-language-note = Om du endrar språket, kan det verta lettare for nettstadar å spora deg.
zen-settings-window-language-more =
    .label = Fleire språk…
zen-settings-window-website-languages = Føretrekte språk for nettstadar
zen-settings-window-website-languages-button = Vel…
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
nyro-dislikes = Vis talet på misliker på YouTube
nyro-dislikes-description = Overslag frå Return YouTube Dislike. Sender ID-en til kvar video du opnar, til returnyoutubedislikeapi.com. Av i private vindauge.
nyro-preview = Førehandsversjon · Manuelle oppdateringar
nyro-import = Importer frå Zen
nyro-preload = Førehandslast sider
nyro-preload-description = Lat nettstadar laste inn lenkja innhald før du klikkar.
nyro-protection = Vis skjoldet i adressefeltet
nyro-protection-description = Sjå blokkerte sporarar og unntak for denne nettstaden.
nyro-profiles = Profilar og import
nyro-local = Profilane dine
nyro-new-profile = Ny profil
nyro-current = Aktiv
nyro-switch = Bruk som standard
nyro-profile-details =
    .aria-label = Detaljar for «{ $name }»
    .title = Profildetaljar
nyro-rename = Endra namn
nyro-launch = Opna i eit nytt vindauge
nyro-remove = Slett…
nyro-folder-profile = Profilmappe
nyro-folder-cache = Lokal mappe
nyro-folder-open = Opna
nyro-profile-in-use = Denne profilen er alt open.
nyro-profile-protected = Du treng framleis denne profilen og kan ikkje sletta han.
nyro-profile-error = Klarte ikkje å fullføra profilhandlinga.
nyro-profile-conflict = Profillista er endra. Start NYRO på nytt for å oppdatera henne.
nyro-restart-group = Start på nytt
nyro-restart-nyro = Gjeld alle opne vindauge
nyro-restart-safe = Utan utvidingar…
nyro-restart = Start på nytt
nyro-switched = Avslutt NYRO heilt og start det på nytt for å bruke «{ $name }».
nyro-source-label = Zen-profil
nyro-standard = Standard
nyro-target = Importer til standardprofilen din i NYRO
nyro-target-description = Legg til data. Infokapslar og innloggingar vert haldne frå kvarandre.
nyro-data = Vel data…
nyro-instructions = Lat att Zen og vel kva du vil henta frå «{ $name }».
nyro-no-source = Fann ingen Zen-profil. Vel ei mappe manuelt.
nyro-choose = Bla gjennom…
nyro-bookmarks = Bokmerke og mapper
nyro-history = Nettlesarhistorikk
nyro-spaces = Arbeidsområde, festa faner og opne nettsider
nyro-spaces-description = Tilgjengelege etter omstart. Nettadresser kan innehalda personopplysningar og verta opna ved oppstart.
nyro-appearance = Fargar, korn, verktøylinjer og plassering av faner
nyro-excluded = Du er framleis innlogga i NYRO. Importen tek aldri med infokapslar, passord, skjemadata eller nettstadslager frå Zen.
nyro-passwords = Lagra passord
nyro-passwords-note = Importer separat frå ei fil. CSV-filer inneheld passord i klartekst.
nyro-password-manager = Passordhandsamar
nyro-cancel = Avbryt
nyro-start = Importer
nyro-confirm = Stadfest valet
nyro-summary = Importera dette til standardprofilen «{ $target }»? Oppføringane du har frå før, vert verande. Valde innstillingar erstattar tilsvarande verdiar i NYRO.
nyro-working = Importerer data…
nyro-done = Importen er ferdig. Nokre innstillingar trer i kraft etter omstart.
nyro-done-spaces = Importen er klar. Avslutt NYRO og opna på nytt for å sjå arbeidsområda og fanene dine.
nyro-nothing = Fann ingen nye oppføringar eller samsvarande innstillingar.
nyro-close = Lat att
nyro-invalid = Vel ei lokal mappe for ein Zen-profil.
nyro-busy = Lat att Zen og andre profilvindauge og prøv på nytt.
nyro-wrong-profile = Opna standardprofilen i NYRO først. Start NYRO på nytt om du nett har valt han.
nyro-pending = Ein import av arbeidsområde ventar. Start NYRO på nytt først.
nyro-missing = Profilen manglar nokre av dei valde dataa. Endra valet.
nyro-failed = Klarte ikkje å fullføra importen. Oppføringar som er lagde til, vert verande. Kontroller mappeløyve og ledig plass.
nyro-nav-appearance = Utsjånad
nyro-nav-advanced = Betening og yting
nyro-nav-links = Lenkjer og førehandsvisingar
nyro-nav-home = Heim og nye faner
nyro-nav-files = Nedlastingar og filer
nyro-nav-privacy = Personvern og tryggleik
nyro-nav-passwords = Passord og automatisk utfylling
nyro-nav-permissions = Løyve og nettstadsdata
nyro-nav-accessibility = Tilgjenge
nyro-nav-sync = Konto og synkronisering
nyro-tabs-browsing = Førehandsvising av faner, grupper og nettlesing
nyro-search-details = Adresseframlegg og søkjesnarvegar
nyro-language-details = Språk i nettlesaren, omsetjingar og ordbøker
nyro-hardware-note = Slå av tilrådde ytingsinnstillingar for å endra dette.
nyro-memory = Frigjer ubrukt minne
nyro-memory-description = Frigjer minne i NYRO og dei opne fanene. Det kan føre til ein kort pause.
nyro-memory-release = Frigjer minne
nyro-memory-running = Frigjer minne…
nyro-memory-done = Ferdig. Alle faner er framleis opne.
nyro-memory-error = Klarte ikkje å frigjera minne.
nyro-audio-label = Lydindikator på faner
nyro-audio-note = Trykk på høgtalaren for å slå av lyden i fana.
nyro-audio-wave =
    .label = Diskré bølgje
nyro-audio-strong =
    .label = Tydeleg bølgje
nyro-audio-badge =
    .label = Rundt ikon
nyro-audio-standard =
    .label = Standard
nyro-audio-animate = Animer lydbølgja
nyro-audio-animate-note = Bølgja rører seg sjølv om Windows brukar mindre rørsle.
nyro-window-style = Fargar, vindauge og avstandar
nyro-scheme = Fargeval for nettlesaren
nyro-system =
    .label = System
nyro-light =
    .label = Lys
nyro-dark =
    .label = Mørk
nyro-auto =
    .label = Automatisk
nyro-raised = Skuggar under sida og den aktive fana
nyro-dots = Tre farga vindaugsknappar
nyro-space-background = Bakgrunn for det aktive arbeidsområdet
nyro-pattern = Tekstur
nyro-pattern-none =
    .label = Ingen
nyro-pattern-grain =
    .label = Korn
nyro-texture = Styrke på teksturen
nyro-opacity = Dekkevne for bakgrunnsfargen
nyro-gap = Avstand rundt sida
nyro-radius = Hjørneradius
nyro-web-style = Nettstadfargar
nyro-layout-type-header = Sidepanel og faner
nyro-layout-type = Adressefelt og faner
nyro-layout-type-single = I sidepanelet
nyro-layout-type-multiple = Adressefelt øvst
nyro-layout-type-collapsed = Berre ikon
nyro-newtab-top = Plasser knappen for ny fane øvst når han er synleg
nyro-clear-tabs = Vis knappen for å rydda faner
nyro-tab-scroll = Vis knappen for å rulla til den valde fana
nyro-pin-bg = Vis bakgrunn bak favorittikon
nyro-address = Adressefelt og delt vising
nyro-domain = Vis berre domenet i sidepanelet
nyro-pane-bars = Gje kvar del ei eiga verktøylinje
nyro-full-url = Vis heile nettadressa i desse verktøylinjene
nyro-tint = Fargelegg verktøylinjer i delt vising
nyro-tint-description = Kvar verktøylinje brukar fargen på sida si.
nyro-autohide = Gøym verktøylinjer automatisk
nyro-autohide-bar = Gøym den øvste verktøylinja
nyro-autohide-both = Vis begge linjene samstundes ved vindaugskanten
nyro-autohide-move = Animer sidepanelet
nyro-autohide-motion-note = Gjeld sidepanelet sjølv om Windows brukar mindre rørsle.
nyro-autohide-flash = Vis sidepanelet ei kort stund når du byter fane
nyro-autohide-toast = Varsla om nye faner i bakgrunnen
nyro-backdrop-note = Tilgjengeleg når Windows støttar gjennomsikt i dette vindauget.
nyro-native-error = Klarte ikkje å lasta inn delen. Vel han på nytt for å prøva igjen.
nyro-back = Tilbake
nyro-all-results = Søk òg i innstillingar for nettstadar, tryggleik og konto
nyro-extensions-menu-only = Vis utvidingsikon berre i utvidingsmenyen
nyro-traffic = Vis nettfart
nyro-traffic-note = Fart på nedlasting ↓ og opplasting ↑ i alle NYRO-vindauge (Mbit/s). Vert berre målt når funksjonen er på.
nyro-sidebar = Åtferd for sidepanelet
nyro-fixed =
    .label = Alltid synleg
nyro-overlay =
    .label = Vis over sida
nyro-push =
    .label = Skub sida til sides
nyro-fixed-note = Fanene vert ståande ved sida av nettsida.
nyro-overlay-note = Ved kanten opnar fanene seg over nettsida.
nyro-push-note = Fanene skubbar sida til sides. Den øvste verktøylinja står i ro.
nyro-fonts = Skrifter, tekststorleik og skalering
nyro-glass = Bruk gjennomsikt frå Windows i vindauget
nyro-autohide-bar-note = Tilgjengeleg med adressefeltet øvst.

nyro-routes = Opna lenkjer i arbeidsområde
nyro-routes-external = Lenkjer frå andre appar
nyro-routes-recent = Sist brukte arbeidsområde
nyro-routes-add = Legg til regel
nyro-routes-contains = Nettadressa inneheld
nyro-routes-equal = Nettadressa er lik
nyro-routes-regex = Regulært uttrykk
nyro-routes-match =
    .aria-label = Vilkår
nyro-routes-reference =
    .aria-label = Adresse eller mønster
nyro-routes-target =
    .aria-label = Målarbeidsområde
nyro-routes-save = Lagra
nyro-routes-remove = Fjern
nyro-routes-invalid = Det regulære uttrykket er ugyldig.

nyro-backup = Overfør innstillingar
nyro-backup-local = Lagre eller last inn innstillingane for profilen som ei lokal JSON-fil.
nyro-backup-excludes = Utan infokapslar, passord, historikk og bokmerke.
nyro-backup-export = Eksporter
nyro-backup-all = Vel alle grupper
nyro-backup-home = Startsider
nyro-backup-width = Breidd på sidepanelet
nyro-backup-review = Sjå gjennom endringane. Importer berre filer du stolar på.
nyro-backup-saved = Innstillingane er lagra.
nyro-backup-error = Overføringa mislukkast. Sjekk fila og valet ditt.
nyro-backup-skipped = Utelatne oppføringar ({ $count })
nyro-backup-undo = Angre
nyro-backup-undone = Importen er angra.
nyro-backup-optional = Vel enkeltvis
nyro-backup-delete = Kan slette lagra data når du avsluttar.
nyro-backup-on = På
nyro-backup-off = Av
nyro-backup-import-title = Importer innstillingar
nyro-backup-export-title = Eksporter innstillingar
nyro-backup-incomplete = Nokre endringar kunne ikkje angrast. Sjekk innstillingane.
nyro-show-tab-memory = Vis minnebruk når peikaren er over ei fane
