# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

zen-settings-window-title = 
    .title = Nustatymai
zen-settings-window-restart-note = Įsigalioja po „{ -brand-short-name }“ paleidimo iš naujo

## Sidebar

zen-settings-window-pane-general = Bendrieji
zen-settings-window-pane-appearance = Išvaizda
zen-settings-window-pane-tabs = Kortelės
zen-settings-window-pane-integrations = Integracijos
zen-settings-window-pane-containers = Konteineriai
zen-settings-window-pane-links = Nuorodos
zen-settings-window-pane-search = Paieška
zen-settings-window-pane-language = Kalba
zen-settings-window-pane-shortcuts = Spartieji klavišai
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
zen-settings-window-tabs-ctrl-tab-ignore-pending = Praleisti neįkeltas korteles
zen-settings-window-tabs-ctrl-tab-ignore-essentials = Praleisti būtiniausius
zen-settings-window-pinned-header = Prisegtos kortelės
zen-settings-window-pinned-restore = Atkurti prisegtas korteles į jų prisegtą puslapį paleidimo metu
zen-settings-window-pinned-separate-essentials = Laikyti atskirus būtiniausius kiekvienam konteineriui
zen-settings-window-integrations-description = Užveskite pelės žymeklį ant prisegtos kortelės arba būtiniausio, kad pamatytumėte, kas joje naujo, ir skaitykite tos kortelės seansu. Niekas niekur kitur nesiunčiama.
zen-settings-window-integrations-enabled = Rodyti tiesioginius peržiūras, užvedus ant prisegtų kortelių ir būtiniausių
zen-settings-window-integrations-services-header = Paslaugos
zen-settings-window-integrations-calendar = Šiandienos įvykiai „Google“ kalendorių kortelėse
zen-settings-window-integrations-gmail = Neskaityti laiškai „Gmail“ kortelėse
zen-settings-window-integrations-notion = Naujausi puslapiai „Notion“ kortelėse
zen-settings-window-integrations-figma = Naujausi failai „Figma“ kortelėse
zen-settings-window-spaces-header = Sritys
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

zen-settings-window-language = „{ -brand-short-name }“ kalba
zen-settings-window-language-note = Pakeitus kalbą svetainėms gali būti lengviau jus sekti.
zen-settings-window-language-more =
    .label = Daugiau kalbų…
zen-settings-window-website-languages = Pageidaujamos svetainių kalbos
zen-settings-window-website-languages-button = Pasirinkti…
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
nyro-dislikes = Rodyti „Nepatinka“ skaičių „YouTube“
nyro-dislikes-description = „Return YouTube Dislike“ įvertis. Kiekvieno atverto vaizdo įrašo ID siunčiamas į returnyoutubedislikeapi.com. Privačiuosiuose languose išjungta.
nyro-preview = Bandomoji versija · Rankiniai naujinimai
nyro-import = Importuoti iš „Zen“
nyro-preload = Įkelti tinklalapius iš anksto
nyro-preload-description = Leisti svetainėms įkelti susietą turinį dar prieš spustelint saitą.
nyro-protection = Rodyti skydą adreso juostoje
nyro-protection-description = Peržiūrėkite užblokuotus stebėjimo elementus ir šiai svetainei taikomas išimtis.
nyro-profiles = Profiliai ir importas
nyro-local = Jūsų profiliai
nyro-new-profile = Naujas profilis
nyro-current = Aktyvus
nyro-switch = Nustatyti kaip numatytąjį
nyro-profile-details =
    .aria-label = Profilio „{ $name }“ informacija
    .title = Profilio informacija
nyro-rename = Pervadinti
nyro-launch = Atverti naujame lange
nyro-remove = Pašalinti…
nyro-folder-profile = Profilio aplankas
nyro-folder-cache = Vietinis aplankas
nyro-folder-open = Atverti
nyro-profile-in-use = Šis profilis jau atvertas.
nyro-profile-protected = Šis profilis vis dar reikalingas, todėl jo pašalinti negalima.
nyro-profile-error = Nepavyko atlikti veiksmo su profiliu.
nyro-profile-conflict = Profilių sąrašas pasikeitė. Kad jį atnaujintumėte, paleiskite „NYRO“ iš naujo.
nyro-restart-group = Paleisti iš naujo
nyro-restart-nyro = Taikoma visiems atvertiems langams
nyro-restart-safe = Be plėtinių…
nyro-restart = Paleisti iš naujo
nyro-switched = Uždarykite NYRO visiškai ir atidarykite jį vėl, kad naudotumėte „{ $name }".
nyro-source-label = „Zen“ profilis
nyro-standard = Numatytasis
nyro-target = Importuoti į numatytąjį „NYRO“ profilį
nyro-target-description = Esami duomenys papildomi. Slapukai ir prisijungimai lieka atskiri.
nyro-data = Pasirinkti duomenis…
nyro-instructions = Užverkite „Zen“ ir pasirinkite, ką perkelti iš profilio „{ $name }“.
nyro-no-source = „Zen“ profilio nerasta. Pasirinkite aplanką rankiniu būdu.
nyro-choose = Parinkti…
nyro-bookmarks = Adresynas ir aplankai
nyro-history = Naršymo žurnalas
nyro-spaces = Darbo sritys, įsegtos ir atvertos kortelės
nyro-spaces-description = Pasiekiama paleidus iš naujo. Interneto adresuose gali būti asmens duomenų. Paleidus naršyklę šie adresai gali būti atverti.
nyro-appearance = Spalvos, grūdėtumas, priemonių juostos ir kortelių vieta
nyro-excluded = „NYRO“ prisijungimai išliks. „Zen“ slapukai, slaptažodžiai, formų ir svetainių saugyklų duomenys niekada neimportuojami.
nyro-passwords = Įrašyti slaptažodžiai
nyro-passwords-note = Importuokite atskirai iš failo. CSV failuose slaptažodžiai įrašyti atviru tekstu.
nyro-password-manager = Slaptažodžių tvarkytuvė
nyro-cancel = Atsisakyti
nyro-start = Importuoti
nyro-confirm = Patvirtinti pasirinkimą
nyro-summary = Importuoti pasirinktus duomenis į numatytąjį profilį „{ $target }“? Esami įrašai išliks. Pasirinktos nuostatos pakeis atitinkamas „NYRO“ nuostatas.
nyro-working = Importuojami duomenys…
nyro-done = Importas baigtas. Kai kurios nuostatos įsigalios paleidus iš naujo.
nyro-done-spaces = Pasiruošta importuoti. Kad pamatytumėte darbo sritis ir korteles, užverkite „NYRO“ ir vėl atverkite.
nyro-nothing = Naujų įrašų ar atitinkamų nuostatų nerasta.
nyro-close = Užverti
nyro-invalid = Pasirinkite vietinį „Zen“ profilio aplanką.
nyro-busy = Užverkite „Zen“ ir kitų profilių langus ir bandykite dar kartą.
nyro-wrong-profile = Pirmiausia atverkite numatytąjį „NYRO“ profilį. Jei ką tik jį pasirinkote, paleiskite „NYRO“ iš naujo.
nyro-pending = Laukiama darbo sričių importo. Pirmiausia paleiskite „NYRO“ iš naujo.
nyro-missing = Profilyje nėra dalies pasirinktų duomenų. Pakeiskite pasirinkimą.
nyro-failed = Nepavyko baigti importo. Pridėti įrašai išliks. Patikrinkite aplanko prieigos teises ir laisvą vietą.
nyro-nav-appearance = Išvaizda
nyro-nav-advanced = Valdymas ir našumas
nyro-nav-links = Saitai ir peržiūros
nyro-nav-home = Pradžios tinklalapis ir naujos kortelės
nyro-nav-files = Atsiuntimai ir failai
nyro-nav-privacy = Privatumas ir saugumas
nyro-nav-passwords = Slaptažodžiai ir automatinis pildymas
nyro-nav-permissions = Leidimai ir svetainių duomenys
nyro-nav-accessibility = Prieinamumas
nyro-nav-sync = Paskyra ir sinchronizavimas
nyro-tabs-browsing = Kortelių peržiūros, grupės ir naršymas
nyro-search-details = Adresų pasiūlymai ir paieškos trumpiniai
nyro-language-details = Naršyklės kalba, vertimai ir žodynai
nyro-hardware-note = Norėdami tai pakeisti, išjunkite rekomenduojamas našumo nuostatas.
nyro-memory = Atlaisvinti nenaudojamą atmintį
nyro-memory-description = Atlaisvinama „NYRO“ ir atvertų kortelių atmintis. Naršyklė gali trumpam pristabdyti darbą.
nyro-memory-release = Atlaisvinti atmintį
nyro-memory-running = Atlaisvinama atmintis…
nyro-memory-done = Atlikta. Visos kortelės lieka atvertos.
nyro-memory-error = Atminties atlaisvinti nepavyko.
nyro-audio-label = Kortelės garso indikatorius
nyro-audio-note = Spustelėkite garsiakalbį, kad nutildytumėte kortelę.
nyro-audio-wave =
    .label = Subtili banga
nyro-audio-strong =
    .label = Ryški banga
nyro-audio-badge =
    .label = Apvali piktograma
nyro-audio-standard =
    .label = Numatytasis
nyro-audio-animate = Animuoti garso bangą
nyro-audio-animate-note = Banga juda net apribojus „Windows“ animacijas.
nyro-window-style = Spalvos, langai ir tarpai
nyro-scheme = Naršyklės spalvų schema
nyro-system =
    .label = Sistemos
nyro-light =
    .label = Šviesi
nyro-dark =
    .label = Tamsi
nyro-auto =
    .label = Automatiškai
nyro-raised = Šešėliai po tinklalapiu ir aktyvia kortele
nyro-dots = Trys spalvoti lango mygtukai
nyro-space-background = Aktyvios darbo srities fonas
nyro-pattern = Tekstūra
nyro-pattern-none =
    .label = Nėra
nyro-pattern-grain =
    .label = Grūdėtumas
nyro-texture = Tekstūros ryškumas
nyro-opacity = Fono spalvos nepermatomumas
nyro-gap = Tarpas aplink tinklalapį
nyro-radius = Kampų spindulys
nyro-web-style = Svetainių spalvos
nyro-layout-type-header = Šoninė juosta ir kortelės
nyro-layout-type = Adreso juosta ir kortelės
nyro-layout-type-single = Šoninėje juostoje
nyro-layout-type-multiple = Adresas viršuje
nyro-layout-type-collapsed = Tik piktogramos
nyro-newtab-top = Naujos kortelės mygtuką rodyti viršuje, kai jis matomas
nyro-clear-tabs = Rodyti kortelių išvalymo mygtuką
nyro-tab-scroll = Rodyti slinkimo iki pasirinktos kortelės mygtuką
nyro-pin-bg = Rodyti parankinių piktogramų foną
nyro-address = Adreso juosta ir padalytas rodinys
nyro-domain = Šoninėje juostoje rodyti tik domeną
nyro-pane-bars = Kiekvienai sričiai skirti atskirą priemonių juostą
nyro-full-url = Šiose juostose rodyti visus URL adresus
nyro-tint = Nuspalvinti padalyto rodinio priemonių juostas
nyro-tint-description = Kiekviena juosta naudoja savo tinklalapio spalvą.
nyro-autohide = Automatiškai slėpti priemonių juostas
nyro-autohide-bar = Slėpti viršutinę priemonių juostą
nyro-autohide-both = Ties lango kraštu kartu parodyti abi juostas
nyro-autohide-move = Animuoti šoninę juostą
nyro-autohide-motion-note = Taikoma šiai juostai net apribojus „Windows“ animacijas.
nyro-autohide-flash = Keičiant korteles trumpam parodyti šoninę juostą
nyro-autohide-toast = Pranešti apie naujas korteles fone
nyro-backdrop-note = Pasiekiama, kai „Windows“ palaiko šio lango skaidrumą.
nyro-native-error = Nepavyko įkelti šios dalies. Pasirinkite ją dar kartą.
nyro-back = Atgal
nyro-all-results = Taip pat ieškoti svetainių, saugumo ir paskyros nuostatose
nyro-extensions-menu-only = Plėtinių piktogramas rodyti tik plėtinių meniu
nyro-traffic = Rodyti tinklo spartą
nyro-traffic-note = Atsiuntimo ↓ ir išsiuntimo ↑ sparta visuose „NYRO“ languose (Mbit/s). Matuojama tik įjungus šią parinktį.
nyro-sidebar = Šoninės juostos veiksena
nyro-fixed =
    .label = Visada matoma
nyro-overlay =
    .label = Rodyti virš tinklalapio
nyro-push =
    .label = Pastumti tinklalapį
nyro-fixed-note = Kortelės lieka šalia tinklalapio.
nyro-overlay-note = Ties kraštu kortelės atsiveria virš tinklalapio.
nyro-push-note = Kortelės pastumia tinklalapį į šoną. Viršutinė priemonių juosta lieka vietoje.
nyro-fonts = Šriftai, teksto dydis ir mastelis
nyro-glass = Naudoti „Windows“ skaidrumo efektą lange
nyro-autohide-bar-note = Pasiekiama, kai adreso juosta yra viršuje.

nyro-routes = Atverti saitus darbo srityse
nyro-routes-external = Saitai iš kitų programų
nyro-routes-recent = Paskutinė naudota darbo sritis
nyro-routes-add = Pridėti taisyklę
nyro-routes-contains = URL adrese yra
nyro-routes-equal = URL adresas sutampa su
nyro-routes-regex = Reguliarusis reiškinys
nyro-routes-match =
    .aria-label = Sąlyga
nyro-routes-reference =
    .aria-label = Adresas arba šablonas
nyro-routes-target =
    .aria-label = Paskirties darbo sritis
nyro-routes-save = Įrašyti
nyro-routes-remove = Pašalinti
nyro-routes-invalid = Netinkamas reguliarusis reiškinys.

nyro-backup = Nuostatų perkėlimas
nyro-backup-local = Įrašykite arba įkelkite šio profilio nuostatas vietiniame JSON faile.
nyro-backup-excludes = Be slapukų, slaptažodžių, žurnalo ir adresyno.
nyro-backup-export = Eksportuoti
nyro-backup-all = Pasirinkti visas grupes
nyro-backup-home = Pradžios tinklalapiai
nyro-backup-width = Šoninio skydelio plotis
nyro-backup-review = Peržiūrėkite pakeitimus. Importuokite tik patikimus failus.
nyro-backup-saved = Nuostatos įrašytos.
nyro-backup-error = Perkelti nepavyko. Patikrinkite failą ir pasirinkimą.
nyro-backup-skipped = Praleisti įrašai ({ $count })
nyro-backup-undo = Atšaukti
nyro-backup-undone = Importas atšauktas.
nyro-backup-optional = Pasirinkti atskirai
nyro-backup-delete = Užveriant gali būti pašalinti įrašyti duomenys.
nyro-backup-on = Įjungta
nyro-backup-off = Išjungta
nyro-backup-import-title = Importuoti nuostatas
nyro-backup-export-title = Eksportuoti nuostatas
nyro-backup-incomplete = Kai kurių pakeitimų atšaukti nepavyko. Patikrinkite nuostatas.
nyro-show-tab-memory = Rodyti atminties naudojimą užvedus žymeklį ant kortelės
