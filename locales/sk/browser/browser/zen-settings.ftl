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

zen-settings-window-language = Jazyk prehliadača { -brand-short-name }
zen-settings-window-language-note = Zmena jazyka môže webovým stránkam uľahčiť vaše sledovanie.
zen-settings-window-language-more =
    .label = Ďalšie jazyky…
zen-settings-window-website-languages = Preferované jazyky webových stránok
zen-settings-window-website-languages-button = Vybrať…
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
nyro-dislikes = Zobrazovať počet „Nepáči sa mi“ na YouTube
nyro-dislikes-description = Odhad služby Return YouTube Dislike. Odosiela ID každého otvoreného videa na returnyoutubedislikeapi.com. V súkromných oknách je vypnuté.
nyro-preview = Ukážková verzia · Ručné aktualizácie
nyro-import = Import z Zen
nyro-preload = Načítavať stránky vopred
nyro-preload-description = Povoľte stránkam načítať odkázaný obsah pred kliknutím.
nyro-protection = Zobraziť štít v paneli s adresou
nyro-protection-description = Uvidíte, ktoré sledovače boli zablokované a výnimky pre túto webovú stránku.
nyro-profiles = Profil a Import
nyro-local = Vaše profily
nyro-new-profile = Nový profil
nyro-current = Aktívny
nyro-switch = Nastaviť ako predvolený
nyro-profile-details =
    .aria-label = Podrobnosti pre „{ $name }"
    .title = Podrobnosti o profile
nyro-rename = Premenovať
nyro-launch = Otvoriť v novom okne
nyro-remove = Odstrániť…
nyro-folder-profile = Priečinok profilu
nyro-folder-cache = Lokálny priečinok
nyro-folder-open = Otvoriť
nyro-profile-in-use = Tento profil je už otvorený.
nyro-profile-protected = Tento profil je stále potrebný a nemôže byť odstránený.
nyro-profile-error = Akcia profilu sa nedokonalá.
nyro-profile-conflict = Zoznam profilov sa zmenil. Reštartujte NYRO na jeho obnovu.
nyro-restart-group = Reštart
nyro-restart-nyro = Platí pre všetky otvorené okná
nyro-restart-safe = Bez rozšírení…
nyro-restart = Reštart
nyro-switched = Ukončite NYRO úplne a otvorte ho znova na použitie „{ $name }".
nyro-source-label = Profil Zen
nyro-standard = Predvolený
nyro-target = Importovať do vášho predvoleného profilu NYRO
nyro-target-description = Pridá dáta bez nahradenia vašich. Cookies a prihlásenia zostanú oddelené.
nyro-data = Vybrať dáta…
nyro-instructions = Zavrite Zen a vyberte, čo prenesť z „{ $name }".
nyro-no-source = Nájdený žiadny profil Zen. Vyberte priečinok manuálne.
nyro-choose = Prejsť…
nyro-bookmarks = Záložky a priečinky
nyro-history = História prehliadania
nyro-spaces = Pracovné priestory, pripevnené karty a otvorené karty v prehliadači
nyro-spaces-description = Dostupné po reštarte. Webové adresy môžu obsahovať osobné údaje. Prehliadač môže tieto stránky načítať pri štarte.
nyro-appearance = Farby, zrnitosť, panel nástrojov a poloha karty
nyro-excluded = Zostávate prihlásený na svojich účtoch v NYRO. Súbory cookies, heslá, údaje z formulárov a úložisko webových stránok zo Zen sa nikdy neimportujú.
nyro-passwords = Uložené heslá
nyro-passwords-note = Heslá importujte samostatne zo súboru. Súbory CSV obsahujú heslá v čitateľnej podobe.
nyro-password-manager = Správca hesiel
nyro-cancel = Zrušiť
nyro-start = Importovať
nyro-confirm = Potvrďte výber
nyro-summary = Importovať vybrané údaje do vášho predvoleného profilu „{ $target }"? Existujúce položky budú zachované. Vybrané nastavenia nahradia príslušné nastavenia v NYRO.
nyro-working = Importovanie dát…
nyro-done = Import dokončený. Niektoré nastavenia začnú účiniať po reštarte.
nyro-done-spaces = Import pripravený. Ukončite NYRO a otvorte ho znova, aby ste videli svoje pracovné priestory a karty.
nyro-nothing = Nenašli sa žiadne nové položky ani zhodné nastavenia.
nyro-close = Zavrieť
nyro-invalid = Vyberte lokálny priečinok profilu Zen.
nyro-busy = Zavrite Zen a ostatné okná profilu a skúste to znova.
nyro-wrong-profile = Najprv otvorte svoj predvolený profil NYRO. Ak ste ho právo vybrali, reštartujte NYRO.
nyro-pending = Import pracovných priestorov čaká. Najprv reštartujte NYRO.
nyro-missing = Profil chýba časť vybraných dát. Zmeňte svoj výber.
nyro-failed = Import sa nedostal do konca. Už pridané položky budú zachované. Skontrolujte oprávnenia priečinka a dostupné miesto.
nyro-nav-appearance = Vzhľad
nyro-nav-advanced = Ovládanie a výkon
nyro-nav-links = Odkazy a náhľady
nyro-nav-home = Domovská stránka a nové karty
nyro-nav-files = Stiahnutia a súbory
nyro-nav-privacy = Súkromie a bezpečnosť
nyro-nav-passwords = Heslá a automatické vyplňovanie
nyro-nav-permissions = Oprávnenia a dáta stránok
nyro-nav-accessibility = Prístupnosť
nyro-nav-sync = Účet a synchronizácia
nyro-tabs-browsing = Náhľady kariet, skupiny a prehliadanie
nyro-search-details = Predpony adres a skratky pre vyhľadávanie
nyro-language-details = Jazyk prehliadača, preklady a slovníky
nyro-hardware-note = Vypnite odporúčané nastavenia výkonu, aby ste toto zmenili.
nyro-memory = Uvoľniť nepoužívanú pamäť
nyro-memory-description = Uvoľní pamäť v NYRO a na otvorených kartách. Môže dôjsť ku krátkemu pozastaveniu.
nyro-memory-release = Uvoľniť pamäť
nyro-memory-running = Uvoľňovanie pamäte…
nyro-memory-done = Dokončené. Všetky karty zostali otvorené.
nyro-memory-error = Nepodarilo sa uvoľniť pamäť.
nyro-audio-label = Indikátor zvuku karty
nyro-audio-note = Kliknutím na reproduktor stlmíte zvuk na karte.
nyro-audio-wave =
    .label = Jemná vlna
nyro-audio-strong =
    .label = Výrazná vlna
nyro-audio-badge =
    .label = Okrúhla ikona
nyro-audio-standard =
    .label = Predvolený
nyro-audio-animate = Animácia zvukovej vlny
nyro-audio-animate-note = Vlna sa pohybuje aj keď sú animácie Windows znížené.
nyro-window-style = Farby, okná a rozostupy
nyro-scheme = Schéma farieb prehliadača
nyro-system =
    .label = Systém
nyro-light =
    .label = Svetlé
nyro-dark =
    .label = Tmavé
nyro-auto =
    .label = Automaticky
nyro-raised = Tiene pod stránkou a aktívnou kartou
nyro-dots = Tri farebné tlačidlá okna
nyro-space-background = Výchozí pozadie pracovného priestora
nyro-pattern = Textúra
nyro-pattern-none =
    .label = Žiadne
nyro-pattern-grain =
    .label = Zrnitosť
nyro-texture = Intenzita textúry
nyro-opacity = Priehľadnosť pozadia
nyro-gap = Okraj okolo stránky
nyro-radius = Polomer zaoblenia rohov
nyro-web-style = Farby webu
nyro-layout-type-header = Bočný panel a karty
nyro-layout-type = Panel s adresou a karty
nyro-layout-type-single = V bočnom paneli
nyro-layout-type-multiple = Adresa na vrchu
nyro-layout-type-collapsed = Len ikony
nyro-newtab-top = Umistiť tlačidlo novej karty na vrch, keď je zobrazené
nyro-clear-tabs = Zobraziť tlačidlo na vyčistenie kariet
nyro-tab-scroll = Zobraziť tlačidlo na preklánanie na vybranú kartu
nyro-pin-bg = Zobraziť pozadie za ikonami obľúbených stránok
nyro-address = Panel s adresou a rozdelený zobrazenie
nyro-domain = Zobraziť len doménu v bočnom paneli
nyro-pane-bars = Použiť samostatný panel nástrojov pre každý panel v rozdelenom zobrazení
nyro-full-url = Zobraziť plné URL v týchto paneloch nástrojov
nyro-tint = Odfarbiť panely nástrojov v rozdelenom zobrazení
nyro-tint-description = Každý panel nástrojov získa farbu svojej stránky
nyro-autohide = Automaticky skryť panely nástrojov
nyro-autohide-bar = Skryť horný panel nástrojov
nyro-autohide-both = Zobraziť obe panely spoločne na okrajovi okna
nyro-autohide-move = Animovať bočný panel
nyro-autohide-motion-note = Tento nastavenie platí pre tento bočný panel aj keď sú ovládacie animácie Windows znížené.
nyro-autohide-flash = Bočný panel sa krátko zobrazí pri prechádzaní medzi kartami
nyro-autohide-toast = Upozorniť na nové pozadie karty
nyro-backdrop-note = Dostupné, keď Windows podporuje prehlednosť pre toto okno.
nyro-native-error = Tento sekcia sa nenašlo. Vyberte ho znova na skúsenie.
nyro-back = Späť
nyro-all-results = Hľadať na webe, bezpečnosť a nastavenia účtu
nyro-extensions-menu-only = Zobraziť ikony rozšírení len v menu rozšírení
nyro-traffic = Zobraziť rýchlosť siete
nyro-traffic-note = ↓ Stiahnutie a ↑ nahrávanie rýchlosti cez všetky okná NYRO (Mbit/s). Meria sa len keď je povolené.
nyro-sidebar = Správanie bočného panelu
nyro-fixed =
    .label = Vždy viditeľný
nyro-overlay =
    .label = Prekryť stránku
nyro-push =
    .label = Odsunúť stránku
nyro-fixed-note = Karty zostanú vedľa stránky.
nyro-overlay-note = Na okraji okna sa karty objavujú nad stránkou.
nyro-push-note = Karty posúvajú stránku na stranu. Horný panel nástrojov zostáva fixný.
nyro-fonts = Pisomné znaky, veľkosť textu a priblíženie
nyro-glass = Použiť prehlednosť Windows v okne
nyro-autohide-bar-note = Dostupné s panelom s adresou na vrchu.

nyro-routes = Otvárať odkazy v pracovných priestoroch
nyro-routes-external = Odkazy z iných aplikácií
nyro-routes-recent = Najnovší pracovný priestor
nyro-routes-add = Pridať pravidlo
nyro-routes-contains = URL obsahuje
nyro-routes-equal = URL sa rovná
nyro-routes-regex = Regulárny výraz
nyro-routes-match =
    .aria-label = Podmienka
nyro-routes-reference =
    .aria-label = Adresa alebo vzor
nyro-routes-target =
    .aria-label = Cieľový pracovný priestor
nyro-routes-save = Uložiť
nyro-routes-remove = Odstrániť
nyro-routes-invalid = Regulárny výraz je neplatný.

nyro-backup = Prenos nastavení
nyro-backup-local = Uložte alebo načítajte nastavenia profilu v lokálnom súbore JSON.
nyro-backup-excludes = Bez cookies, hesiel, histórie a záložiek.
nyro-backup-export = Exportovať
nyro-backup-all = Vybrať všetky skupiny
nyro-backup-home = Domovské stránky
nyro-backup-width = Šírka bočného panela
nyro-backup-review = Skontrolujte zmeny. Importujte iba dôveryhodné súbory.
nyro-backup-saved = Nastavenia uložené.
nyro-backup-error = Prenos zlyhal. Skontrolujte súbor a výber.
nyro-backup-skipped = Vynechané položky ({ $count })
nyro-backup-undo = Späť
nyro-backup-undone = Import bol vrátený späť.
nyro-backup-optional = Vybrať jednotlivo
nyro-backup-delete = Pri ukončení môže odstrániť uložené údaje.
nyro-backup-on = Zapnuté
nyro-backup-off = Vypnuté
nyro-backup-import-title = Importovať nastavenia
nyro-backup-export-title = Exportovať nastavenia
nyro-backup-incomplete = Niektoré zmeny sa nepodarilo vrátiť. Skontrolujte nastavenia.
nyro-show-tab-memory = Pri prejdení kurzorom nad kartu zobraziť využitie pamäte
