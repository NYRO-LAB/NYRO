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

zen-settings-window-language = Jazyk prohlížeče { -brand-short-name }
zen-settings-window-language-note = Změna jazyka může webovým stránkám usnadnit vaše sledování.
zen-settings-window-language-more =
    .label = Další jazyky…
zen-settings-window-website-languages = Upřednostňované jazyky webových stránek
zen-settings-window-website-languages-button = Vybrat…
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
nyro-dislikes = Zobrazovat počet „Nelíbí se“ na YouTube
nyro-dislikes-description = Odhad služby Return YouTube Dislike. Odesílá ID každého otevřeného videa na returnyoutubedislikeapi.com. V anonymních oknech je vypnuto.
nyro-preview = Předběžná verze · Ruční aktualizace
nyro-import = Import z Zen
nyro-preload = Načítat stránky předem
nyro-preload-description = Povolit načítání odkázaného obsahu na stránkách před kliknutím.
nyro-protection = Zobrazit štít v adresním řádku
nyro-protection-description = Uvidíte, které sledovače byly blokovány a výjimky pro tuto webovou stránku.
nyro-profiles = Profilové nastavení a import
nyro-local = Vaše profilové nastavení
nyro-new-profile = Nové profilové nastavení
nyro-current = Aktivní
nyro-switch = Nastavit jako výchozí
nyro-profile-details =
    .aria-label = Detaily pro „{ $name }"
    .title = Detaily profilového nastavení
nyro-rename = Přejmenovat
nyro-launch = Otevřít v novém okně
nyro-remove = Smazat…
nyro-folder-profile = Složka profilového nastavení
nyro-folder-cache = Místní složka
nyro-folder-open = Otevřít
nyro-profile-in-use = Toto profilové nastavení je již otevřené.
nyro-profile-protected = Toto profilové nastavení je stále potřebné a nelze ho smazat.
nyro-profile-error = Akce na profilovém nastavení se nedokonalá.
nyro-profile-conflict = Seznam profilových nastavení se změnil. Obnovte NYRO pro jeho aktualizaci.
nyro-restart-group = Restartovat
nyro-restart-nyro = Vztahuje se na všechny otevřené okna
nyro-restart-safe = Bez rozšíření…
nyro-restart = Restartovat
nyro-switched = Ukončete NYRO úplně a znovu ho otevřete pro použití „{ $name }".
nyro-source-label = Profilové nastavení Zen
nyro-standard = Výchozí
nyro-target = Importovat do vašeho výchozího profilového nastavení NYRO
nyro-target-description = Přidá data k těm stávajícím. Cookies a přihlášení zůstanou oddělené.
nyro-data = Vyberte data…
nyro-instructions = Zavřete Zen a vyberte, co přenést z „{ $name }".
nyro-no-source = Nenalezeno žádné profilové nastavení Zen. Vyberte složku ručně.
nyro-choose = Procházet…
nyro-bookmarks = Záložky a složky
nyro-history = Historie prohlížení
nyro-spaces = Pracovní prostory, připnuté a otevřené karty
nyro-spaces-description = Dostupné po restartu. Webové adresy mohou obsahovat osobní data. Prohlížeč může tyto stránky načíst při spuštění.
nyro-appearance = Barvy, zrnění, nástrojové lišty a pozice karet
nyro-excluded = Zůstanete přihlášený k vašim účtům v NYRO. Soubory cookie, hesla, data formulářů a ukládání na webu z Zen nikdy nebudou importována.
nyro-passwords = Uložená hesla
nyro-passwords-note = Importujte hesla zvlášť ze souboru. Hesla ve souborech CSV jsou čitelná jako obyčejný text.
nyro-password-manager = Správce hesel
nyro-cancel = Zrušit
nyro-start = Importovat
nyro-confirm = Potvrďte výběr
nyro-summary = Importovat vybraná data do vašeho výchozího profilu „{ $target }"? Existující záznamy budou zachovány. Vybrané nastavení nahradí odpovídající nastavení v NYRO.
nyro-working = Importování dat…
nyro-done = Import dokončen. Některá nastavení nabudou účinek po restartu.
nyro-done-spaces = Import připraven. Zavřete NYRO a znovu jej otevřete, abyste viděli své pracovní prostory a karty.
nyro-nothing = Nebyly nalezeny žádné nové záznamy nebo shodná nastavení.
nyro-close = Zavřít
nyro-invalid = Vyberte místní složku profilu Zen.
nyro-busy = Zavřete Zen a další okna profilu a zkuste to znovu.
nyro-wrong-profile = Nejprve otevřete svůj výchozí profil NYRO. Pokud jste ho právě vybrali, restartujte NYRO.
nyro-pending = Čeká se na import pracovních prostorů. Nejdříve restartujte NYRO.
nyro-missing = Profil chybí některá vybraná data. Změňte svůj výběr.
nyro-failed = Import se nedokonal. Záznamy již přidávané budou zachovány. Zkontrolujte oprávnění složky a dostupné místo.
nyro-nav-appearance = Vzhled
nyro-nav-advanced = Ovládání a výkon
nyro-nav-links = Odkazy a náhledy
nyro-nav-home = Domů a nové karty
nyro-nav-files = Stahování a soubory
nyro-nav-privacy = Soukromí a bezpečnost
nyro-nav-passwords = Hesla a automatické vyplňování
nyro-nav-permissions = Oprávnění a data webu
nyro-nav-accessibility = Dostupnost
nyro-nav-sync = Účet a synchronizace
nyro-tabs-browsing = Náhledy karet, skupiny a prohlížení
nyro-search-details = Navrhování adres a zkratky pro vyhledávání
nyro-language-details = Jazyk prohlížeče, překlady a slovníky
nyro-hardware-note = Vypněte doporučené nastavení výkonu, abyste toto změnil.
nyro-memory = Uvolnit nevyužitou paměť
nyro-memory-description = Uvolní paměť v NYRO a otevřených kartách. Může dojít ke krátké prodlevě.
nyro-memory-release = Uvolnit paměť
nyro-memory-running = Uvolňování paměti…
nyro-memory-done = Hotovo. Všechny karty zůstávají otevřené.
nyro-memory-error = Nepodařilo se uvolnit paměť.
nyro-audio-label = Indikátor zvuku karty
nyro-audio-note = Kliknutím na reproduktor ztlumíte zvuk na kartě.
nyro-audio-wave =
    .label = Jemná vlna
nyro-audio-strong =
    .label = Výrazná vlna
nyro-audio-badge =
    .label = Okrouhlá ikona
nyro-audio-standard =
    .label = Výchozí
nyro-audio-animate = Animace zvukové vlny
nyro-audio-animate-note = Vlna se pohybuje i když jsou omezené animace Windows.
nyro-window-style = Barvy, okna a rozestupy
nyro-scheme = Schéma barev prohlížeče
nyro-system =
    .label = Systém
nyro-light =
    .label = Světlé
nyro-dark =
    .label = Tmavé
nyro-auto =
    .label = Automaticky
nyro-raised = Stíny pod stránkou a aktivním panelem
nyro-dots = Tři barevná tlačítka okna
nyro-space-background = Aktuální pozadí pracovního prostoru
nyro-pattern = Textura
nyro-pattern-none =
    .label = Žádné
nyro-pattern-grain =
    .label = Zrnění
nyro-texture = Intenzita textury
nyro-opacity = Průhlednost pozadí
nyro-gap = Okraj kolem stránky
nyro-radius = Poloměr rohu
nyro-web-style = Barvy webu
nyro-layout-type-header = Postranní lišta a panely
nyro-layout-type = Adresní řádek a panely
nyro-layout-type-single = V postranní liště
nyro-layout-type-multiple = Adresa nahoře
nyro-layout-type-collapsed = Pouze ikony
nyro-newtab-top = Umístit tlačítko nového panelu nahoře, pokud je zobrazeno
nyro-clear-tabs = Zobrazit tlačítko pro vyčištění panelů
nyro-tab-scroll = Zobrazit tlačítko pro posouvání k vybranému panelu
nyro-pin-bg = Zobrazit pozadí za ikonami oblíbených stránek
nyro-address = Adresní řádek a rozdělený pohled
nyro-domain = Zobrazit pouze doménu v postranní liště
nyro-pane-bars = Použít samostatnou nástrojovou lištu pro každý panel v rozděleném pohledu
nyro-full-url = Zobrazit plné URL v těchto nástrojových lištách
nyro-tint = Odtínit nástrojové lišty rozděleného pohledu
nyro-tint-description = Každá nástrojová lišta bere barvu své stránky
nyro-autohide = Automaticky skryj nástrojové lišty
nyro-autohide-bar = Skrýt horní nástrojovou lištu
nyro-autohide-both = Odkrýt obě lišty společně u okenního okraje
nyro-autohide-move = Animovat postranní lištu
nyro-autohide-motion-note = Platí i pro tuto postranní lištu, když jsou animace Windows sníženy.
nyro-autohide-flash = Po krátké době zobrazit postranní lištu při přepínání panelů
nyro-autohide-toast = Upozornit na nové pozadí panelů
nyro-backdrop-note = Dostupné, když Windows podporuje průhlednost pro toto okno.
nyro-native-error = Tento sekce se nenačítal. Vyberte ji znovu k zopakování pokusu.
nyro-back = Zpět
nyro-all-results = Hledat na webu, nastavení bezpečnosti a účtu
nyro-extensions-menu-only = Zobrazit ikony rozšíření pouze v menu rozšíření
nyro-traffic = Zobrazit rychlost sítě
nyro-traffic-note = Rychlost stahování ↓ a odesílání ↑ ve všech oknech NYRO (Mbit/s). Měří se pouze při zapnuté funkci.
nyro-sidebar = Chování postranní lišty
nyro-fixed =
    .label = Vždy viditelná
nyro-overlay =
    .label = Překrýt stránku
nyro-push =
    .label = Odsunout stránku
nyro-fixed-note = Panely zůstávají vedle stránky.
nyro-overlay-note = U okenního okraje se panely objevují nad stránkou.
nyro-push-note = Panely posouvají stránku na stranu. Horní nástrojová lišta zůstává pevně nastavená.
nyro-fonts = Písmo, velikost textu a přiblížení
nyro-glass = Použít průhlednost Windows v okně
nyro-autohide-bar-note = Dostupné s adresním řádkem na vrcholu.

nyro-routes = Otevřít odkazy v pracovních prostorech
nyro-routes-external = Odkazy z jiných aplikací
nyro-routes-recent = Nejnovější pracovní prostor
nyro-routes-add = Přidat pravidlo
nyro-routes-contains = URL obsahuje
nyro-routes-equal = URL rovná se
nyro-routes-regex = Regulární výraz
nyro-routes-match =
    .aria-label = Podmínka
nyro-routes-reference =
    .aria-label = Adresa nebo vzor
nyro-routes-target =
    .aria-label = Cílový pracovní prostor
nyro-routes-save = Uložit
nyro-routes-remove = Odebrat
nyro-routes-invalid = Regulární výraz je neplatný.

nyro-backup = Přenos nastavení
nyro-backup-local = Uložte nebo načtěte nastavení profilu v místním souboru JSON.
nyro-backup-excludes = Bez cookies, hesel, historie a záložek.
nyro-backup-export = Exportovat
nyro-backup-all = Vybrat všechny skupiny
nyro-backup-home = Domovské stránky
nyro-backup-width = Šířka postranní lišty
nyro-backup-review = Zkontrolujte změny. Importujte jen důvěryhodné soubory.
nyro-backup-saved = Nastavení uloženo.
nyro-backup-error = Přenos se nezdařil. Zkontrolujte soubor a výběr.
nyro-backup-skipped = Přeskočené položky ({ $count })
nyro-backup-undo = Zpět
nyro-backup-undone = Import byl vrácen zpět.
nyro-backup-optional = Vybrat samostatně
nyro-backup-delete = Při ukončení může smazat uložená data.
nyro-backup-on = Zapnuto
nyro-backup-off = Vypnuto
nyro-backup-import-title = Importovat nastavení
nyro-backup-export-title = Exportovat nastavení
nyro-backup-incomplete = Některé změny nebylo možné vrátit. Zkontrolujte nastavení.
nyro-show-tab-memory = Při najetí na panel zobrazit využití paměti
