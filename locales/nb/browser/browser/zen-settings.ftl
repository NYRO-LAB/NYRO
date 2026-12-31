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
zen-settings-window-language-note = Hvis du endrer språket, kan det bli enklere for nettsteder å spore deg.
zen-settings-window-language-more =
    .label = Flere språk…
zen-settings-window-website-languages = Foretrukne språk for nettsteder
zen-settings-window-website-languages-button = Velg…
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
nyro-dislikes = Vis antall som ikke liker på YouTube
nyro-dislikes-description = Anslag fra Return YouTube Dislike. Sender ID-en til hver video du åpner, til returnyoutubedislikeapi.com. Av i private vinduer.
nyro-preview = Forhåndsversjon · Manuelle oppdateringer
nyro-import = Importer fra Zen
nyro-preload = Forhåndslast sider
nyro-preload-description = La nettsteder laste inn innhold fra lenker før du klikker.
nyro-protection = Vis skjoldet i adressefeltet
nyro-protection-description = Se blokkerte sporere og unntak for dette nettstedet.
nyro-profiles = Profiler og import
nyro-local = Dine profiler
nyro-new-profile = Ny profil
nyro-current = Aktiv
nyro-switch = Sett som standard
nyro-profile-details =
    .aria-label = Detaljer for «{ $name }»
    .title = Profil detaljer
nyro-rename = Gi nytt navn
nyro-launch = Åpne i nytt vindu
nyro-remove = Slett…
nyro-folder-profile = Profilmappe
nyro-folder-cache = Lokal mappe
nyro-folder-open = Åpne
nyro-profile-in-use = Denne profilen er allerede åpnet.
nyro-profile-protected = Denne profilen er fortsatt nødvendig og kan ikke slettes.
nyro-profile-error = Profilaksjonen kunne ikke fullføres.
nyro-profile-conflict = Profillisten har endret seg. Start NYRO på nytt for å oppdatere den.
nyro-restart-group = Start på nytt
nyro-restart-nyro = Gjelder alle åpne vinduer
nyro-restart-safe = Uten utvidelser…
nyro-restart = Start på nytt
nyro-switched = Avslutt NYRO helt og åpne den på nytt for å bruke «{ $name }».
nyro-source-label = Zen-profil
nyro-standard = Standard
nyro-target = Importer til standardprofilen din i NYRO
nyro-target-description = Legger til data. Infokapsler og innlogginger holdes adskilt.
nyro-data = Velg data…
nyro-instructions = Lukk Zen og velg hva du skal ta med fra «{ $name }».
nyro-no-source = Ingen Zen-profil funnet. Velg en mappe manuelt.
nyro-choose = Bløff…
nyro-bookmarks = Bokmerker og mapper
nyro-history = Nettleserhistorikk
nyro-spaces = Arbeidsområder, festede faner og åpne nettsider
nyro-spaces-description = Tilgjengelig etter omstart. Nettadresser kan inneholde persondata. Nettleseren kan laste inn disse sidene ved start.
nyro-appearance = Farger, korn, verktøylinjer og faneplassering
nyro-excluded = Du forblir innlogget i NYRO. Infokapsler, passord, skjemadata og lagrede nettstedsdata fra Zen blir aldri importert.
nyro-passwords = Lagrede passord
nyro-passwords-note = Importer passord separat fra en fil. Passord i CSV-filer er lesbare som ren tekst.
nyro-password-manager = Passordhåndterer
nyro-cancel = Avbryt
nyro-start = Importer
nyro-confirm = Bekreft valg
nyro-summary = Importer valgte data inn i din standardprofil "{ $target }"? Eksisterende innlegg vil beholdes. Valgte innstillinger vil erstatte de tilsvarende innstillingene i NYRO.
nyro-working = Importerer data…
nyro-done = Importen er fullført. Noen innstillinger virker først etter omstart.
nyro-done-spaces = Importen er klar. Lukk NYRO og åpne den igjen for å se dine arbeidsområder og faner.
nyro-nothing = Ingen nye innlegg eller tilsvarende innstillinger funnet.
nyro-close = Lukk
nyro-invalid = Velg en lokal Zen-profilmappe.
nyro-busy = Lukk Zen og andre profilvinduer og prøv igjen.
nyro-wrong-profile = Åpne din standard NYRO-profil først. Hvis du nettopp har valgt den, start om NYRO.
nyro-pending = En import av arbeidsområder venter. Start om NYRO først.
nyro-missing = Profilen mangler noen av de valgte dataene. Endre ditt valg.
nyro-failed = Importen kunne ikke fullføres. Innlegg som allerede er lagt til beholdes. Sjekk mappebeskyttelser og tilgjengelig plass.
nyro-nav-appearance = Utseende
nyro-nav-advanced = Styring og ytelse
nyro-nav-links = Lenker og forhåndsvisninger
nyro-nav-home = Hjem og nye faner
nyro-nav-files = Nedlastinger og filer
nyro-nav-privacy = Personvern og sikkerhet
nyro-nav-passwords = Passord og automatisk fylling
nyro-nav-permissions = Tillatelser og nettsidedata
nyro-nav-accessibility = Tilgjengelighet
nyro-nav-sync = Konto og synkronisering
nyro-tabs-browsing = Forhåndsvisninger av faner, grupper og nettlesing
nyro-search-details = Adresseforslag og søkeforkortelser
nyro-language-details = Nettlesers språk, oversettelser og ordbøker
nyro-hardware-note = Slå av anbefalte ytelsesinnstillinger for å endre dette.
nyro-memory = Frigjør ubrukt minne
nyro-memory-description = Frigjør minne i NYRO og de åpne fanene. Det kan føre til en kort pause.
nyro-memory-release = Frigjør minne
nyro-memory-running = Frigjør minne…
nyro-memory-done = Ferdig. Alle faner er fortsatt åpne.
nyro-memory-error = Kunne ikke frigjøre minne.
nyro-audio-label = Lydindikator på faner
nyro-audio-note = Klikk på høyttaleren for å slå av lyden i fanen.
nyro-audio-wave =
    .label = Diskré bølge
nyro-audio-strong =
    .label = Tydelig bølge
nyro-audio-badge =
    .label = Rundt ikon
nyro-audio-standard =
    .label = Standard
nyro-audio-animate = Animer lydbølgen
nyro-audio-animate-note = Bølgen beveger seg selv om animasjonene i Windows er redusert.
nyro-window-style = Farger, vinduer og mellomrom
nyro-scheme = Nettleserens fargeskjema
nyro-system =
    .label = System
nyro-light =
    .label = Lys
nyro-dark =
    .label = Mørk
nyro-auto =
    .label = Automatisk
nyro-raised = Skygger under siden og den aktive fanen
nyro-dots = Tre fargede vindusknapper
nyro-space-background = Bakgrunn for det nåværende arbeidsområdet
nyro-pattern = Tekstur
nyro-pattern-none =
    .label = Ingen
nyro-pattern-grain =
    .label = Korn
nyro-texture = Teksturintensitet
nyro-opacity = Bakgrunnfargegennomsiktighet
nyro-gap = Marg rundt siden
nyro-radius = Hjørneradius
nyro-web-style = Nettstedsfarger
nyro-layout-type-header = Sidepanel og faner
nyro-layout-type = Adressefelt og faner
nyro-layout-type-single = I sidepanel
nyro-layout-type-multiple = Adresse øverst
nyro-layout-type-collapsed = Kun ikoner
nyro-newtab-top = Plasser knappen for ny fane øverst når den vises
nyro-clear-tabs = Vis knappen for å fjerne faner
nyro-tab-scroll = Vis knappen for å rulle til den valgte fanen
nyro-pin-bg = Vis en bakgrunn bak ikonene for favorittsteder
nyro-address = Adressefelt og delt visning
nyro-domain = Vis kun domenenavn i sidepanel
nyro-pane-bars = Bruk en separat verktøylinje for hver panel i delt visning
nyro-full-url = Vis hele URL-er i disse verktøylinjene
nyro-tint = Fargeleg delt visningsverktøylinjer
nyro-tint-description = Hver verktøylinje tar fargen til sin side.
nyro-autohide = Skjul verktøylinjer automatisk
nyro-autohide-bar = Skjul øverste verktøylinje
nyro-autohide-both = Vis begge feltene sammen ved vinduskanter
nyro-autohide-move = Animér sidepanel
nyro-autohide-motion-note = Gjelder også for dette sidepanelet når animasjoner i Windows er redusert.
nyro-autohide-flash = Vis sidepanel kortvarig ved skifting av faner
nyro-autohide-toast = Varsel om nye bakgrunnsfaner
nyro-backdrop-note = Tilgjengelig når Windows støtter gjennomsiktighet for dette vinduet.
nyro-native-error = Dette området kunne ikke lastes. Velg det igjen for å prøve på nytt.
nyro-back = Tilbake
nyro-all-results = Søk på nettside, sikkerhet og kontoinnstillinger også
nyro-extensions-menu-only = Vis kun utvidelsesikoner i menyen for utvidelser
nyro-traffic = Vis nettverksfart
nyro-traffic-note = Nedlastingshastighet ↓ og opplastingshastighet ↑ i alle NYRO-vinduer (Mbit/s). Måles bare når funksjonen er aktivert.
nyro-sidebar = Sidepaneloppførsel
nyro-fixed =
    .label = Alltid synlig
nyro-overlay =
    .label = Vis over siden
nyro-push =
    .label = Skyv siden til side
nyro-fixed-note = Fanene blir stående ved siden av nettsiden.
nyro-overlay-note = Ved vinduskanten åpnes fanene over nettsiden.
nyro-push-note = Fanene skyver nettsiden til side. Den øverste verktøylinjen står i ro.
nyro-fonts = Skrifttyper, tekststørrelse og zoom
nyro-glass = Bruk gjennomsiktighet i vinduet fra Windows
nyro-autohide-bar-note = Tilgjengelig med adressefelt øverst.

nyro-routes = Åpne lenker i arbeidsområder
nyro-routes-external = Lenker fra andre programmer
nyro-routes-recent = Siste arbeidsområde
nyro-routes-add = Legg til regel
nyro-routes-contains = URL inneholder
nyro-routes-equal = URL er lik
nyro-routes-regex = Regulært uttrykk
nyro-routes-match =
    .aria-label = Vilkår
nyro-routes-reference =
    .aria-label = Adresse eller mønster
nyro-routes-target =
    .aria-label = Målområde
nyro-routes-save = Lagre
nyro-routes-remove = Fjern
nyro-routes-invalid = Det regulære uttrykket er ugyldig.

nyro-backup = Overfør innstillinger
nyro-backup-local = Lagre eller last inn profilens innstillinger som en lokal JSON-fil.
nyro-backup-excludes = Uten informasjonskapsler, passord, historikk og bokmerker.
nyro-backup-export = Eksporter
nyro-backup-all = Velg alle grupper
nyro-backup-home = Startsider
nyro-backup-width = Bredde på sidepanelet
nyro-backup-review = Se gjennom endringene. Importer bare filer du stoler på.
nyro-backup-saved = Innstillingene er lagret.
nyro-backup-error = Overføringen mislyktes. Sjekk filen og valget ditt.
nyro-backup-skipped = Utelatte oppføringer ({ $count })
nyro-backup-undo = Angre
nyro-backup-undone = Importen er angret.
nyro-backup-optional = Velg enkeltvis
nyro-backup-delete = Kan slette lagrede data når du avslutter.
nyro-backup-on = På
nyro-backup-off = Av
nyro-backup-import-title = Importer innstillinger
nyro-backup-export-title = Eksporter innstillinger
nyro-backup-incomplete = Noen endringer kunne ikke angres. Sjekk innstillingene.
nyro-show-tab-memory = Vis minnebruk når pekeren holdes over en fane
