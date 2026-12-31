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

zen-settings-window-language = Jezik preglednika { -brand-short-name }
zen-settings-window-language-note = Promjena jezika može olakšati web stranicama da prate tvoju aktivnost.
zen-settings-window-language-more =
    .label = Više jezika…
zen-settings-window-website-languages = Željeni jezici za web stranice
zen-settings-window-website-languages-button = Odaberi…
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
nyro-dislikes = Prikaži broj nesviđanja na YouTubeu
nyro-dislikes-description = Procjena usluge Return YouTube Dislike. Šalje ID svakog otvorenog videa na returnyoutubedislikeapi.com. Ne radi u privatnim prozorima.
nyro-preview = Probna verzija · Ručna ažuriranja
nyro-import = Uvezi iz preglednika Zen
nyro-preload = Unaprijed učitaj stranice
nyro-preload-description = Dozvoli stranicama da učitaju povezani sadržaj prije nego što klikneš.
nyro-protection = Prikaži štit u adresnoj traci
nyro-protection-description = Prikaži blokirane elemente za praćenje i izuzetke za ovu stranicu.
nyro-profiles = Profili i uvoz
nyro-local = Tvoji profili
nyro-new-profile = Novi profil
nyro-current = Aktivan
nyro-switch = Postavi kao zadani
nyro-profile-details =
    .aria-label = Detalji profila „{ $name }“
    .title = Detalji profila
nyro-rename = Preimenuj
nyro-launch = Otvori u novom prozoru
nyro-remove = Izbriši…
nyro-folder-profile = Direktorij profila
nyro-folder-cache = Lokalni direktorij
nyro-folder-open = Otvori
nyro-profile-in-use = Ovaj profil je već otvoren.
nyro-profile-protected = Ovaj profil je još potreban i ne može se izbrisati.
nyro-profile-error = Radnju s profilom nije moguće dovršiti.
nyro-profile-conflict = Lista profila je promijenjena. Ponovo pokreni NYRO da je osvježiš.
nyro-restart-group = Ponovo pokreni
nyro-restart-nyro = Odnosi se na sve otvorene prozore
nyro-restart-safe = Bez proširenja…
nyro-restart = Ponovo pokreni
nyro-switched = Napusti NYRO potpuno i ponovno ga otvori da bi se koristio "{ $name }".
nyro-source-label = Zen profil
nyro-standard = Zadano
nyro-target = Uvezi u zadani NYRO profil
nyro-target-description = Dodaje podatke postojećim. Kolačići i prijave ostaju odvojeni.
nyro-data = Odaberi podatke…
nyro-instructions = Zatvori Zen i odaberi šta želiš prenijeti iz profila „{ $name }“.
nyro-no-source = Zen profil nije pronađen. Odaberi direktorij ručno.
nyro-choose = Pregledaj…
nyro-bookmarks = Zabilješke i direktoriji
nyro-history = Historija pregledavanja
nyro-spaces = Radni prostori, zakačene i otvorene kartice
nyro-spaces-description = Dostupno nakon ponovnog pokretanja. Web adrese mogu sadržavati lične podatke i učitati se pri pokretanju.
nyro-appearance = Boje, zrnatost, alatne trake i položaj kartica
nyro-excluded = Prijave u NYRO ostaju sačuvane. Ovaj uvoz nikada ne uključuje kolačiće, lozinke, podatke obrazaca ni pohranjene podatke stranica iz preglednika Zen.
nyro-passwords = Sačuvane lozinke
nyro-passwords-note = Uvezi odvojeno iz datoteke. CSV datoteke sadrže lozinke u čitljivom obliku.
nyro-password-manager = Upravitelj lozinki
nyro-cancel = Odustani
nyro-start = Uvezi
nyro-confirm = Potvrdi odabir
nyro-summary = Uvesti odabrane podatke u zadani profil „{ $target }“? Postojeći unosi se zadržavaju. Odabrane postavke zamjenjuju odgovarajuće vrijednosti u pregledniku NYRO.
nyro-working = Uvoz podataka…
nyro-done = Uvoz je završen. Neke postavke stupaju na snagu nakon ponovnog pokretanja.
nyro-done-spaces = Uvoz je pripremljen. Zatvori NYRO i ponovo ga otvori da vidiš radne prostore i kartice.
nyro-nothing = Nisu pronađeni novi unosi ni odgovarajuće postavke.
nyro-close = Zatvori
nyro-invalid = Odaberi direktorij lokalnog profila preglednika Zen.
nyro-busy = Zatvori Zen i prozore drugih profila pa pokušaj ponovo.
nyro-wrong-profile = Prvo otvori zadani profil u pregledniku NYRO. Ako je upravo odabran, ponovo pokreni NYRO.
nyro-pending = Uvoz radnih prostora je na čekanju. Prvo ponovo pokreni NYRO.
nyro-missing = U profilu nedostaju neki od odabranih podataka. Promijeni odabir.
nyro-failed = Uvoz nije dovršen. Dodani unosi su sačuvani. Provjeri dozvole direktorija i slobodan prostor.
nyro-nav-appearance = Izgled
nyro-nav-advanced = Kontrole i performanse
nyro-nav-links = Linkovi i pregledi
nyro-nav-home = Početna stranica i nove kartice
nyro-nav-files = Preuzimanja i datoteke
nyro-nav-privacy = Privatnost i sigurnost
nyro-nav-passwords = Lozinke i automatsko popunjavanje
nyro-nav-permissions = Dozvole i podaci stranica
nyro-nav-accessibility = Pristupačnost
nyro-nav-sync = Račun i sinhronizacija
nyro-tabs-browsing = Pregledi kartica, grupe i pregledavanje
nyro-search-details = Prijedlozi adresa i prečice za pretragu
nyro-language-details = Jezik preglednika, prijevodi i rječnici
nyro-hardware-note = Za promjenu ove opcije isključi preporučene postavke performansi.
nyro-memory = Oslobodi neiskorištenu memoriju
nyro-memory-description = Oslobađa memoriju koju koriste NYRO i otvorene kartice. Može doći do kratke pauze.
nyro-memory-release = Oslobodi memoriju
nyro-memory-running = Oslobađanje memorije…
nyro-memory-done = Gotovo. Sve kartice ostaju otvorene.
nyro-memory-error = Oslobađanje memorije nije uspjelo.
nyro-audio-label = Indikator zvuka na kartici
nyro-audio-note = Klikni na zvučnik da utišaš karticu.
nyro-audio-wave =
    .label = Blagi val
nyro-audio-strong =
    .label = Izraženi val
nyro-audio-badge =
    .label = Okrugla ikona
nyro-audio-standard =
    .label = Zadano
nyro-audio-animate = Animiraj zvučni val
nyro-audio-animate-note = Val se pomjera čak i kad su animacije u sistemu Windows smanjene.
nyro-window-style = Boje, prozori i razmaci
nyro-scheme = Shema boja preglednika
nyro-system =
    .label = Sistem
nyro-light =
    .label = Svijetla
nyro-dark =
    .label = Tamna
nyro-auto =
    .label = Automatski
nyro-raised = Sjene ispod stranice i aktivne kartice
nyro-dots = Tri dugmeta u boji za upravljanje prozorom
nyro-space-background = Pozadina aktivnog radnog prostora
nyro-pattern = Tekstura
nyro-pattern-none =
    .label = Bez teksture
nyro-pattern-grain =
    .label = Zrnatost
nyro-texture = Jačina teksture
nyro-opacity = Neprozirnost boje pozadine
nyro-gap = Razmak oko stranice
nyro-radius = Poluprečnik uglova
nyro-web-style = Boje web stranica
nyro-layout-type-header = Bočna traka i kartice
nyro-layout-type = Adresna traka i kartice
nyro-layout-type-single = U bočnoj traci
nyro-layout-type-multiple = Adresa na vrhu
nyro-layout-type-collapsed = Samo ikone
nyro-newtab-top = Postavi dugme za novu karticu na vrh kad je vidljivo
nyro-clear-tabs = Prikaži dugme za čišćenje kartica
nyro-tab-scroll = Prikaži dugme za pomjeranje do odabrane kartice
nyro-pin-bg = Prikaži pozadinu iza ikona omiljenih stranica
nyro-address = Adresna traka i podijeljeni prikaz
nyro-domain = U bočnoj traci prikaži samo domenu
nyro-pane-bars = Svaki dio podijeljenog prikaza ima svoju alatnu traku
nyro-full-url = Prikaži pune adrese na tim alatnim trakama
nyro-tint = Oboji alatne trake podijeljenog prikaza
nyro-tint-description = Svaka alatna traka koristi boju svoje stranice.
nyro-autohide = Automatski sakrij alatne trake
nyro-autohide-bar = Sakrij gornju alatnu traku
nyro-autohide-both = Prikaži obje trake zajedno na rubu prozora
nyro-autohide-move = Animiraj bočnu traku
nyro-autohide-motion-note = Za ovu traku vrijedi i kad su animacije u sistemu Windows smanjene.
nyro-autohide-flash = Nakratko prikaži bočnu traku pri promjeni kartice
nyro-autohide-toast = Obavijesti o novim karticama u pozadini
nyro-backdrop-note = Dostupno kada Windows podržava prozirnost ovog prozora.
nyro-native-error = Nije moguće učitati ovaj odjeljak. Odaberi ga ponovo.
nyro-back = Nazad
nyro-all-results = Pretraži i postavke stranica, sigurnosti i računa
nyro-extensions-menu-only = Ikone proširenja prikaži samo u meniju proširenja
nyro-traffic = Prikaži brzinu mreže
nyro-traffic-note = Brzina preuzimanja ↓ i slanja ↑ u svim prozorima preglednika NYRO (Mbit/s). Mjeri se samo dok je opcija uključena.
nyro-sidebar = Ponašanje bočne trake
nyro-fixed =
    .label = Uvijek vidljiva
nyro-overlay =
    .label = Prekrij stranicu
nyro-push =
    .label = Pomjeri stranicu
nyro-fixed-note = Kartice ostaju pored stranice.
nyro-overlay-note = Na rubu prozora kartice se otvaraju preko stranice.
nyro-push-note = Kartice pomjeraju stranicu ustranu. Gornja alatna traka ostaje na mjestu.
nyro-fonts = Fontovi, veličina teksta i zumiranje
nyro-glass = Koristi prozirnost sistema Windows u prozoru
nyro-autohide-bar-note = Dostupno kad je adresna traka na vrhu.

nyro-routes = Otvori linkove u radnim prostorima
nyro-routes-external = Linkovi iz drugih aplikacija
nyro-routes-recent = Posljednji korišteni radni prostor
nyro-routes-add = Dodaj pravilo
nyro-routes-contains = URL sadrži
nyro-routes-equal = URL je jednak
nyro-routes-regex = Regularni izraz
nyro-routes-match =
    .aria-label = Uslov
nyro-routes-reference =
    .aria-label = Adresa ili obrazac
nyro-routes-target =
    .aria-label = Odredišni radni prostor
nyro-routes-save = Sačuvaj
nyro-routes-remove = Ukloni
nyro-routes-invalid = Regularni izraz nije ispravan.

nyro-backup = Prijenos postavki
nyro-backup-local = Sačuvajte ili učitajte postavke profila kao lokalnu JSON datoteku.
nyro-backup-excludes = Bez kolačića, lozinki, historije i zabilješki.
nyro-backup-export = Izvezi
nyro-backup-all = Odaberi sve grupe
nyro-backup-home = Početne stranice
nyro-backup-width = Širina bočne trake
nyro-backup-review = Pregledajte promjene. Uvozite samo pouzdane datoteke.
nyro-backup-saved = Postavke sačuvane.
nyro-backup-error = Prijenos nije uspio. Provjerite datoteku i odabir.
nyro-backup-skipped = Preskočene stavke ({ $count })
nyro-backup-undo = Poništi
nyro-backup-undone = Uvoz je poništen.
nyro-backup-optional = Odaberi pojedinačno
nyro-backup-delete = Može obrisati sačuvane podatke pri izlasku.
nyro-backup-on = Uključeno
nyro-backup-off = Isključeno
nyro-backup-import-title = Uvezi postavke
nyro-backup-export-title = Izvezi postavke
nyro-backup-incomplete = Neke promjene nije bilo moguće poništiti. Provjerite postavke.
nyro-show-tab-memory = Prikaži potrošnju memorije kada je pokazivač iznad taba
