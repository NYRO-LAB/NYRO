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

zen-settings-window-language = Lingua di { -brand-short-name }
zen-settings-window-language-note = Cambiare lingua potrebbe facilitare il tracciamento da parte dei siti web.
zen-settings-window-language-more =
    .label = Altre lingue…
zen-settings-window-website-languages = Lingue preferite per i siti web
zen-settings-window-website-languages-button = Scegli…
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
nyro-dislikes = Mostra i “Non mi piace” su YouTube
nyro-dislikes-description = Stima di Return YouTube Dislike. Invia l’ID di ogni video aperto a returnyoutubedislikeapi.com. Disattivato nelle finestre anonime.
nyro-preview = Anteprima · Aggiornamenti manuali
nyro-import = Importa da Zen
nyro-preload = Precarica le pagine
nyro-preload-description = Permetti ai siti di caricare il contenuto collegato prima che tu clicchi.
nyro-protection = Mostra lo scudo nella barra degli indirizzi
nyro-protection-description = Vedi quali tracker sono stati bloccati e le eccezioni per questo sito web.
nyro-profiles = Profilo e importazione
nyro-local = I tuoi profili
nyro-new-profile = Nuovo profilo
nyro-current = Attivo
nyro-switch = Imposta come predefinito
nyro-profile-details =
    .aria-label = Dettagli per "{ $name }"
    .title = Dettagli del profilo
nyro-rename = Rinomina
nyro-launch = Apri in una nuova finestra
nyro-remove = Elimina…
nyro-folder-profile = Cartella del profilo
nyro-folder-cache = Cartella locale
nyro-folder-open = Apri
nyro-profile-in-use = Questo profilo è già aperto.
nyro-profile-protected = Questo profilo è ancora necessario e non può essere eliminato.
nyro-profile-error = L'azione del profilo non è stata completata.
nyro-profile-conflict = L'elenco dei profili è cambiato. Riavvia NYRO per aggiornarlo.
nyro-restart-group = Riavvia
nyro-restart-nyro = Si applica a tutte le finestre aperte
nyro-restart-safe = Senza estensioni…
nyro-restart = Riavvia
nyro-switched = Esci completamente da NYRO e riapri per utilizzare "{ $name }".
nyro-source-label = Profilo Zen
nyro-standard = Predefinito
nyro-target = Importa nel tuo profilo predefinito di NYRO
nyro-target-description = Aggiunge dati senza sostituire i tuoi. I cookie e gli accessi rimangono separati.
nyro-data = Scegli i dati…
nyro-instructions = Chiudi Zen e scegli cosa portare da "{ $name }".
nyro-no-source = Non è stato trovato un profilo Zen. Scegli una cartella manualmente.
nyro-choose = Sfoglia…
nyro-bookmarks = Segnalibri e cartelle
nyro-history = Cronologia di navigazione
nyro-spaces = Spazi, schede fissate e schede web aperte
nyro-spaces-description = Disponibile dopo il riavvio. Gli indirizzi web possono contenere dati personali. Il browser potrebbe caricare queste pagine all'avvio.
nyro-appearance = Colori, trama, barre degli strumenti e posizione delle schede
nyro-excluded = Resti collegato ai tuoi account in NYRO. I cookie, le password, i dati dei moduli e lo storage del sito da Zen non vengono mai importati.
nyro-passwords = Password salvate
nyro-passwords-note = Importa le password separatamente da un file. Le password nei file CSV sono leggibili come testo semplice.
nyro-password-manager = Gestore delle password
nyro-cancel = Annulla
nyro-start = Importa
nyro-confirm = Conferma la selezione
nyro-summary = Importare i dati selezionati nel tuo profilo predefinito "{ $target }"? Gli elementi esistenti verranno mantenuti. Le impostazioni selezionate sostituiranno le impostazioni corrispondenti in NYRO.
nyro-working = Importazione dati in corso…
nyro-done = Importazione completata. Alcune impostazioni entrano in vigore dopo il riavvio.
nyro-done-spaces = Importazione preparata. Chiudi NYRO e aprilo di nuovo per vedere i tuoi spazi e schede.
nyro-nothing = Nessun nuovo elemento o impostazione corrispondente trovato.
nyro-close = Chiudi
nyro-invalid = Seleziona una cartella di profilo Zen locale.
nyro-busy = Chiudi Zen e altre finestre di profilo e riprova.
nyro-wrong-profile = Apri prima il tuo profilo NYRO predefinito. Se l'hai appena selezionato, riavvia NYRO.
nyro-pending = Un'importazione spazi è in attesa. Riavvia NYRO prima.
nyro-missing = Il profilo manca di alcuni dei dati selezionati. Modifica la tua selezione.
nyro-failed = L'importazione non è riuscita. Gli elementi già aggiunti vengono mantenuti. Controlla i permessi della cartella e lo spazio disponibile.
nyro-nav-appearance = Aspetto
nyro-nav-advanced = Controlli e prestazioni
nyro-nav-links = Link e anteprime
nyro-nav-home = Home e nuove schede
nyro-nav-files = Download e file
nyro-nav-privacy = Privacy e sicurezza
nyro-nav-passwords = Password e compilazione automatica
nyro-nav-permissions = Autorizzazioni e dati del sito
nyro-nav-accessibility = Accessibilità
nyro-nav-sync = Account e sincronizzazione
nyro-tabs-browsing = Anteprime schede, gruppi e navigazione
nyro-search-details = Suggerimenti di indirizzo e scorciatoie di ricerca
nyro-language-details = Lingua del browser, traduzioni e dizionari
nyro-hardware-note = Disattiva le impostazioni di prestazioni consigliate per modificare questa opzione.
nyro-memory = Libera la memoria inutilizzata
nyro-memory-description = Libera memoria in NYRO e nelle schede aperte. Potrebbe verificarsi una breve pausa.
nyro-memory-release = Libera memoria
nyro-memory-running = Liberazione della memoria…
nyro-memory-done = Completato. Tutte le schede rimangono aperte.
nyro-memory-error = Impossibile liberare memoria.
nyro-audio-label = Indicatore audio scheda
nyro-audio-note = Fai clic sull'altoparlante per silenziare la scheda.
nyro-audio-wave =
    .label = Onda leggera
nyro-audio-strong =
    .label = Onda marcata
nyro-audio-badge =
    .label = Icona rotonda
nyro-audio-standard =
    .label = Predefinito
nyro-audio-animate = Animazione onda audio
nyro-audio-animate-note = L'onda si muove anche quando le animazioni di Windows sono ridotte.
nyro-window-style = Colori, finestre e spaziatura
nyro-scheme = Schema colori del browser
nyro-system =
    .label = Sistema
nyro-light =
    .label = Chiaro
nyro-dark =
    .label = Scuro
nyro-auto =
    .label = Automatico
nyro-raised = Ombre sotto la pagina e la scheda attiva
nyro-dots = Tre pulsanti colorati per la finestra
nyro-space-background = Sfondo dello spazio corrente
nyro-pattern = Trama
nyro-pattern-none =
    .label = Nessuno
nyro-pattern-grain =
    .label = Grana
nyro-texture = Intensità della trama
nyro-opacity = Opacità del colore di sfondo
nyro-gap = Margine intorno alla pagina
nyro-radius = Raggio di angoli
nyro-web-style = Colori del sito web
nyro-layout-type-header = Barra laterale e schede
nyro-layout-type = Barra degli indirizzi e schede
nyro-layout-type-single = Nella barra laterale
nyro-layout-type-multiple = Indirizzo in alto
nyro-layout-type-collapsed = Solo icone
nyro-newtab-top = Posizionare il pulsante della nuova scheda in alto quando visibile
nyro-clear-tabs = Mostrare il pulsante per cancellare le schede
nyro-tab-scroll = Mostrare il pulsante per scorrere alla scheda selezionata
nyro-pin-bg = Mostrare uno sfondo dietro le icone dei siti preferiti
nyro-address = Barra degli indirizzi e visualizzazione divisa
nyro-domain = Mostrare solo il dominio nella barra laterale
nyro-pane-bars = Utilizzare una barra degli strumenti separata per ogni pannello nella visualizzazione divisa
nyro-full-url = Mostrare URL completi in queste barre degli strumenti
nyro-tint = Colorare le barre degli strumenti della visualizzazione divisa
nyro-tint-description = Ogni barra degli strumenti assume il colore della sua pagina
nyro-autohide = Nascondere automaticamente le barre degli strumenti
nyro-autohide-bar = Nascondi la barra degli strumenti superiore
nyro-autohide-both = Rivela entrambe le barre insieme al bordo della finestra
nyro-autohide-move = Animazione della barra laterale
nyro-autohide-motion-note = Si applica anche a questa barra laterale quando le animazioni di Windows sono ridotte
nyro-autohide-flash = Mostra brevemente la barra laterale durante il cambio scheda
nyro-autohide-toast = Notifica per le nuove schede in background
nyro-backdrop-note = Disponibile quando Windows supporta la trasparenza per questa finestra
nyro-native-error = Questa sezione non è stata caricata. Selezionala di nuovo per riprovare.
nyro-back = Indietro
nyro-all-results = Cerca anche nel sito web, nelle impostazioni di sicurezza e dell'account
nyro-extensions-menu-only = Mostra le icine delle estensioni solo nel menu delle estensioni
nyro-traffic = Mostra la velocità di rete
nyro-traffic-note = ↓ Scaricamento e ↑ caricamento della velocità su tutte le finestre NYRO (Mbit/s). Misurato solo quando attivo.
nyro-sidebar = Comportamento della barra laterale
nyro-fixed =
    .label = Sempre visibile
nyro-overlay =
    .label = Sovrapponi alla pagina
nyro-push =
    .label = Sposta la pagina
nyro-fixed-note = Le schede rimangono accanto alla pagina.
nyro-overlay-note = Al bordo della finestra, le schede appaiono sopra la pagina.
nyro-push-note = Le schede spostano la pagina a lato. La barra degli strumenti superiore rimane fissa.
nyro-fonts = Fonti, dimensione del testo e ingrandimento
nyro-glass = Usa la trasparenza di Windows nella finestra
nyro-autohide-bar-note = Disponibile con la barra degli indirizzi in alto.

nyro-routes = Apri i link negli Spazi
nyro-routes-external = Link da altre applicazioni
nyro-routes-recent = Ultimo Spazio
nyro-routes-add = Aggiungi regola
nyro-routes-contains = URL contiene
nyro-routes-equal = URL uguale
nyro-routes-regex = Espressione regolare
nyro-routes-match =
    .aria-label = Condizione
nyro-routes-reference =
    .aria-label = Indirizzo o modello
nyro-routes-target =
    .aria-label = Spazio di destinazione
nyro-routes-save = Salva
nyro-routes-remove = Rimuovi
nyro-routes-invalid = L'espressione regolare non è valida.

nyro-backup = Trasferisci impostazioni
nyro-backup-local = Salva o carica le impostazioni del profilo in un file JSON locale.
nyro-backup-excludes = Sono esclusi cookie, password, cronologia e segnalibri.
nyro-backup-export = Esporta
nyro-backup-all = Seleziona tutti i gruppi
nyro-backup-home = Pagine iniziali
nyro-backup-width = Larghezza barra laterale
nyro-backup-review = Controlla le modifiche. Importa solo file affidabili.
nyro-backup-saved = Impostazioni salvate.
nyro-backup-error = Trasferimento non riuscito. Controlla il file e la selezione.
nyro-backup-skipped = Voci ignorate ({ $count })
nyro-backup-undo = Annulla
nyro-backup-undone = Importazione annullata.
nyro-backup-optional = Seleziona singolarmente
nyro-backup-delete = Può eliminare dati salvati alla chiusura.
nyro-backup-on = Attivo
nyro-backup-off = Disattivo
nyro-backup-import-title = Importa impostazioni
nyro-backup-export-title = Esporta impostazioni
nyro-backup-incomplete = Alcune modifiche non sono state annullate. Controlla le impostazioni.
nyro-show-tab-memory = Mostra l’utilizzo della memoria al passaggio del mouse su una scheda
