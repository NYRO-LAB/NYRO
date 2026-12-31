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

zen-settings-window-language = Limba pentru { -brand-short-name }
zen-settings-window-language-note = Schimbarea limbii poate ajuta site-urile să îți urmărească activitatea.
zen-settings-window-language-more =
    .label = Mai multe limbi…
zen-settings-window-website-languages = Limbi preferate pentru site-uri
zen-settings-window-website-languages-button = Alege…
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
nyro-dislikes = Afișează numărul de „Nu-mi place” pe YouTube
nyro-dislikes-description = Estimare de la Return YouTube Dislike. Trimite ID-ul fiecărui videoclip deschis către returnyoutubedislikeapi.com. Dezactivat în ferestrele private.
nyro-preview = Versiune preliminară · Actualizări manuale
nyro-import = Importă din Zen
nyro-preload = Preîncarcă paginile
nyro-preload-description = Permite site-urilor să încarce conținutul linkurilor înainte să dai clic.
nyro-protection = Arată scutul în bara de adrese
nyro-protection-description = Vezi elementele de urmărire blocate și excepțiile pentru acest site.
nyro-profiles = Profiluri și import
nyro-local = Profilurile tale
nyro-new-profile = Profil nou
nyro-current = Activ
nyro-switch = Setează ca implicit
nyro-profile-details =
    .aria-label = Detalii pentru „{ $name }”
    .title = Detaliile profilului
nyro-rename = Redenumește
nyro-launch = Deschide într-o fereastră nouă
nyro-remove = Șterge…
nyro-folder-profile = Dosarul profilului
nyro-folder-cache = Dosar local
nyro-folder-open = Deschide
nyro-profile-in-use = Acest profil este deja deschis.
nyro-profile-protected = Acest profil este încă necesar și nu poate fi șters.
nyro-profile-error = Acțiunea asupra profilului nu a putut fi finalizată.
nyro-profile-conflict = Lista profilurilor s-a schimbat. Repornește NYRO pentru a o actualiza.
nyro-restart-group = Repornește
nyro-restart-nyro = Se aplică tuturor ferestrelor deschise
nyro-restart-safe = Fără extensii…
nyro-restart = Repornește
nyro-switched = Părăsește complet NYRO și deschide-l din nou pentru a folosi „{ $name }".
nyro-source-label = Profil Zen
nyro-standard = Implicit
nyro-target = Importă în profilul tău implicit din NYRO
nyro-target-description = Adaugă date la cele existente. Cookie-urile și autentificările rămân separate.
nyro-data = Alege datele…
nyro-instructions = Închide Zen și alege ce vrei să preiei din „{ $name }”.
nyro-no-source = Nu s-a găsit niciun profil Zen. Alege manual un dosar.
nyro-choose = Răsfoiește…
nyro-bookmarks = Marcaje și dosare
nyro-history = Istoric de navigare
nyro-spaces = Spații, file fixate și file web deschise
nyro-spaces-description = Disponibile după repornire. Adresele web pot conține date personale și se pot încărca la pornire.
nyro-appearance = Culori, granulație, bare de instrumente și poziția filelor
nyro-excluded = Rămâi conectat la conturile tale din NYRO. Acest import exclude întotdeauna cookie-urile, parolele, datele din formulare și datele stocate de site-uri în Zen.
nyro-passwords = Parole salvate
nyro-passwords-note = Importă separat dintr-un fișier. Fișierele CSV conțin parole în clar.
nyro-password-manager = Manager de parole
nyro-cancel = Anulează
nyro-start = Importă
nyro-confirm = Confirmă selecția
nyro-summary = Imporți selecția în profilul implicit „{ $target }”? Intrările existente se păstrează. Setările selectate înlocuiesc valorile corespunzătoare din NYRO.
nyro-working = Se importă datele…
nyro-done = Import finalizat. Unele setări intră în vigoare după repornire.
nyro-done-spaces = Import pregătit. Închide NYRO și deschide-l din nou pentru a vedea spațiile și filele.
nyro-nothing = Nu s-au găsit intrări noi sau setări corespunzătoare.
nyro-close = Închide
nyro-invalid = Alege dosarul unui profil Zen local.
nyro-busy = Închide Zen și ferestrele celorlalte profiluri și încearcă din nou.
nyro-wrong-profile = Deschide mai întâi profilul implicit din NYRO. Dacă tocmai l-ai selectat, repornește NYRO.
nyro-pending = Un import de spații este în așteptare. Repornește mai întâi NYRO.
nyro-missing = Din profil lipsesc unele dintre datele selectate. Modifică selecția.
nyro-failed = Importul nu a putut fi finalizat. Intrările deja adăugate se păstrează. Verifică permisiunile dosarului și spațiul disponibil.
nyro-nav-appearance = Aspect
nyro-nav-advanced = Comenzi și performanță
nyro-nav-links = Linkuri și previzualizări
nyro-nav-home = Pagina de start și file noi
nyro-nav-files = Descărcări și fișiere
nyro-nav-privacy = Confidențialitate și securitate
nyro-nav-passwords = Parole și completare automată
nyro-nav-permissions = Permisiuni și date ale site-urilor
nyro-nav-accessibility = Accesibilitate
nyro-nav-sync = Cont și sincronizare
nyro-tabs-browsing = Previzualizarea filelor, grupuri și navigare
nyro-search-details = Sugestii de adrese și scurtături de căutare
nyro-language-details = Limba browserului, traduceri și dicționare
nyro-hardware-note = Dezactivează setările de performanță recomandate pentru a modifica această opțiune.
nyro-memory = Eliberează memoria neutilizată
nyro-memory-description = Eliberează memoria folosită de NYRO și de filele deschise. Poate apărea o scurtă pauză.
nyro-memory-release = Eliberează memoria
nyro-memory-running = Se eliberează memoria…
nyro-memory-done = Gata. Toate filele rămân deschise.
nyro-memory-error = Memoria nu a putut fi eliberată.
nyro-audio-label = Indicator audio al filei
nyro-audio-note = Dă clic pe difuzor pentru a dezactiva sunetul filei.
nyro-audio-wave =
    .label = Undă discretă
nyro-audio-strong =
    .label = Undă accentuată
nyro-audio-badge =
    .label = Pictogramă rotundă
nyro-audio-standard =
    .label = Implicit
nyro-audio-animate = Animează unda sonoră
nyro-audio-animate-note = Unda se mișcă și când animațiile din Windows sunt reduse.
nyro-window-style = Culori, ferestre și spațiere
nyro-scheme = Schema de culori a browserului
nyro-system =
    .label = Sistem
nyro-light =
    .label = Luminos
nyro-dark =
    .label = Întunecat
nyro-auto =
    .label = Automat
nyro-raised = Umbre sub pagină și sub fila activă
nyro-dots = Trei butoane colorate pentru fereastră
nyro-space-background = Fundalul spațiului de lucru activ
nyro-pattern = Textură
nyro-pattern-none =
    .label = Fără
nyro-pattern-grain =
    .label = Granulație
nyro-texture = Intensitatea texturii
nyro-opacity = Opacitatea culorii de fundal
nyro-gap = Spațiul din jurul paginii
nyro-radius = Raza colțurilor
nyro-web-style = Culorile site-urilor
nyro-layout-type-header = Bara laterală și filele
nyro-layout-type = Bara de adrese și filele
nyro-layout-type-single = În bara laterală
nyro-layout-type-multiple = Adresa sus
nyro-layout-type-collapsed = Doar pictograme
nyro-newtab-top = Pune butonul pentru o filă nouă sus când este vizibil
nyro-clear-tabs = Arată butonul de curățare a filelor
nyro-tab-scroll = Arată butonul de derulare la fila selectată
nyro-pin-bg = Arată un fundal în spatele pictogramelor favorite
nyro-address = Bara de adrese și vizualizarea divizată
nyro-domain = Arată doar domeniul în bara laterală
nyro-pane-bars = Folosește câte o bară de instrumente pentru fiecare panou
nyro-full-url = Arată adresele complete în aceste bare
nyro-tint = Colorează barele de instrumente din vizualizarea divizată
nyro-tint-description = Fiecare bară preia culoarea paginii sale.
nyro-autohide = Ascunde automat barele de instrumente
nyro-autohide-bar = Ascunde bara de instrumente de sus
nyro-autohide-both = Arată ambele bare simultan la marginea ferestrei
nyro-autohide-move = Animează bara laterală
nyro-autohide-motion-note = Se aplică acestei bare chiar și când animațiile din Windows sunt reduse.
nyro-autohide-flash = Arată pentru scurt timp bara laterală la schimbarea filei
nyro-autohide-toast = Anunță-mă când se deschid file noi în fundal
nyro-backdrop-note = Disponibil când Windows permite transparența pentru această fereastră.
nyro-native-error = Secțiunea nu a putut fi încărcată. Selecteaz-o din nou pentru a reîncerca.
nyro-back = Înapoi
nyro-all-results = Caută și în setările pentru site-uri, securitate și cont
nyro-extensions-menu-only = Arată pictogramele extensiilor doar în meniul de extensii
nyro-traffic = Arată viteza rețelei
nyro-traffic-note = Viteza de descărcare ↓ și încărcare ↑ în toate ferestrele NYRO (Mbit/s). Se măsoară doar când opțiunea este activată.
nyro-sidebar = Comportamentul barei laterale
nyro-fixed =
    .label = Întotdeauna vizibilă
nyro-overlay =
    .label = Suprapune peste pagină
nyro-push =
    .label = Deplasează pagina
nyro-fixed-note = Filele rămân lângă pagină.
nyro-overlay-note = La marginea ferestrei, filele se deschid peste pagină.
nyro-push-note = Filele împing pagina într-o parte. Bara de instrumente de sus rămâne pe loc.
nyro-fonts = Fonturi, dimensiunea textului și zoom
nyro-glass = Folosește transparența din Windows pentru fereastră
nyro-autohide-bar-note = Disponibil când bara de adrese este sus.

nyro-routes = Deschide linkuri în spații
nyro-routes-external = Linkuri din alte aplicații
nyro-routes-recent = Ultimul spațiu folosit
nyro-routes-add = Adaugă o regulă
nyro-routes-contains = Adresa URL conține
nyro-routes-equal = Adresa URL este
nyro-routes-regex = Expresie regulată
nyro-routes-match =
    .aria-label = Condiție
nyro-routes-reference =
    .aria-label = Adresă sau model
nyro-routes-target =
    .aria-label = Spațiu de destinație
nyro-routes-save = Salvează
nyro-routes-remove = Elimină
nyro-routes-invalid = Expresia regulată nu este validă.

nyro-backup = Transferă setările
nyro-backup-local = Salvează sau încarcă setările acestui profil într-un fișier JSON local.
nyro-backup-excludes = Fără cookie-uri, parole, istoric sau marcaje.
nyro-backup-export = Exportă
nyro-backup-all = Selectează toate grupurile
nyro-backup-home = Pagini de start
nyro-backup-width = Lățimea barei laterale
nyro-backup-review = Verifică modificările. Importă numai fișiere de încredere.
nyro-backup-saved = Setări salvate.
nyro-backup-error = Transfer nereușit. Verifică fișierul și selecția.
nyro-backup-skipped = Elemente omise ({ $count })
nyro-backup-undo = Anulează
nyro-backup-undone = Import anulat.
nyro-backup-optional = Selectează individual
nyro-backup-delete = Poate șterge date salvate la ieșire.
nyro-backup-on = Activat
nyro-backup-off = Dezactivat
nyro-backup-import-title = Importă setările
nyro-backup-export-title = Exportă setările
nyro-backup-incomplete = Unele modificări nu au putut fi anulate. Verifică setările.
nyro-show-tab-memory = Arată memoria folosită la trecerea cursorului peste o filă
