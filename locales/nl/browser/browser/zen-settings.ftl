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

zen-settings-window-language = Taal van { -brand-short-name }
zen-settings-window-language-note = Als u de taal wijzigt, kunnen websites u mogelijk makkelijker volgen.
zen-settings-window-language-more =
    .label = Meer talen…
zen-settings-window-website-languages = Voorkeurstalen voor websites
zen-settings-window-website-languages-button = Kiezen…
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
nyro-dislikes = Vind-ik-niet-leuks tonen op YouTube
nyro-dislikes-description = Schatting van Return YouTube Dislike. Stuurt de ID van elke video die je opent naar returnyoutubedislikeapi.com. Uit in privévensters.
nyro-preview = Voorlopige versie · Handmatige updates
nyro-import = Importeren vanuit Zen
nyro-preload = Pagina’s vooraf laden
nyro-preload-description = Toestaan dat sites gelinkte inhoud laden voordat u klikt.
nyro-protection = Het schild in de adresbalk weergeven
nyro-protection-description = Bekijk welke trackers zijn geblokkeerd en de uitzonderingen voor deze website.
nyro-profiles = Profielen & Importeren
nyro-local = Uw profielen
nyro-new-profile = Nieuw profiel
nyro-current = Actief
nyro-switch = Stellen als standaard
nyro-profile-details =
    .aria-label = Details voor "{ $name }"
    .title = Profielgegevens
nyro-rename = Hernoemen
nyro-launch = Openen in een nieuw venster
nyro-remove = Verwijderen…
nyro-folder-profile = Profielmappen
nyro-folder-cache = Lokale map
nyro-folder-open = Openen
nyro-profile-in-use = Dit profiel is al geopend.
nyro-profile-protected = Dit profiel is nog nodig en kan niet worden verwijderd.
nyro-profile-error = De actie voor het profiel kon niet worden voltooid.
nyro-profile-conflict = De lijst met profielen is gewijzigd. Start NYRO opnieuw om deze te versnappen.
nyro-restart-group = Opnieuw starten
nyro-restart-nyro = Van toepassing op alle geopende vensters
nyro-restart-safe = Zonder extensies…
nyro-restart = Opnieuw starten
nyro-switched = Stop NYRO volledig en open het opnieuw om "{ $name }" te gebruiken.
nyro-source-label = Zen-profiel
nyro-standard = Standaard
nyro-target = Importeren naar uw standaard NYRO-profiel
nyro-target-description = Voegt data toe zonder uw data te vervangen. Cookies en inloggegevens blijven gescheiden.
nyro-data = Data kiezen…
nyro-instructions = Zen sluiten en kiezen wat overgenomen moet worden van "{ $name }".
nyro-no-source = Geen Zen-profiel gevonden. Kies een map handmatig.
nyro-choose = Bladeren…
nyro-bookmarks = Bladwijzers en mappen
nyro-history = Navigatiegeschiedenis
nyro-spaces = Werkruimten, vastgelaste tabbladen en open webtabbladen
nyro-spaces-description = Beschikbaar na herstart. Webadressen kunnen persoonlijke gegevens bevatten. De browser kan deze pagina's laden bij opstarten.
nyro-appearance = Kleuren, korrel, werkbalken en tabbladpositie
nyro-excluded = U blijft ingelogd bij uw accounts in NYRO. Cookies, wachtwoorden, formuliergegevens en website-opslag van Zen worden nooit geïmporteerd.
nyro-passwords = Opgeslagen wachtwoorden
nyro-passwords-note = Importeer wachtwoorden apart van een bestand. Wachtwoorden in CSV-bestanden zijn leesbaar als ongedecodeerde tekst.
nyro-password-manager = Wachtwoordbeheerder
nyro-cancel = Annuleren
nyro-start = Importeren
nyro-confirm = Bevestig selectie
nyro-summary = De geselecteerde gegevens importeren naar uw standaardprofiel "{ $target }"? Bestaande items worden behouden. Geselecteerde instellingen vervangen de overeenkomstige instellingen in NYRO.
nyro-working = Gegevens importeren…
nyro-done = Import voltooid. Sommige instellingen worden pas actief na herstart.
nyro-done-spaces = Import voorbereid. Sluit NYRO en open het opnieuw om uw werkruimten en tabbladen te bekijken.
nyro-nothing = Geen nieuwe items of overeenkomende instellingen gevonden.
nyro-close = Sluiten
nyro-invalid = Selecteer een lokaal Zen-profielmap.
nyro-busy = Sluit Zen en andere profienvijven en probeer opnieuw.
nyro-wrong-profile = Open eerst uw standaard NYRO-profiel. Als u het net hebt geselecteerd, start NYRO opnieuw.
nyro-pending = Er is een werkruimte-import in behandeling. Start NYRO eerst.
nyro-missing = Het profiel mist een deel van de geselecteerde gegevens. Wijzig uw selectie.
nyro-failed = Import kon niet voltooid worden. Al toegevoegde items worden behouden. Controleer maprechten en beschikbare ruimte.
nyro-nav-appearance = Uiterlijk
nyro-nav-advanced = Besturingselementen & prestaties
nyro-nav-links = Links & voorvertoningen
nyro-nav-home = Startpagina & nieuwe tabbladen
nyro-nav-files = Downloads & bestanden
nyro-nav-privacy = Privacy & beveiliging
nyro-nav-passwords = Wachtwoorden & automatische invulling
nyro-nav-permissions = Toestemmingen & sitegegevens
nyro-nav-accessibility = Toegankelijkheid
nyro-nav-sync = Account & synchronisatie
nyro-tabs-browsing = Tabbladvoorvertoningen, groepering en browsen
nyro-search-details = Adressvoorslagen en zoekafkortingen
nyro-language-details = Taal van de browser, vertalingen en woordenboeken
nyro-hardware-note = Schakel de aanbevolen prestatie-instellingen uit om dit te veranderen.
nyro-memory = Ongebruikt geheugen vrijmaken
nyro-memory-description = Maakt geheugen vrij in NYRO en de geopende tabbladen. Dit kan even duren.
nyro-memory-release = Geheugen vrijmaken
nyro-memory-running = Geheugen vrijmaken…
nyro-memory-done = Voltooid. Alle tabbladen blijven open.
nyro-memory-error = Kon het geheugen niet vrijmaken.
nyro-audio-label = Audio-indicator voor tabblad
nyro-audio-note = Klik op de luidspreker om het tabblad te dempen.
nyro-audio-wave =
    .label = Subtiele golf
nyro-audio-strong =
    .label = Opvallende golf
nyro-audio-badge =
    .label = Ronde icoon
nyro-audio-standard =
    .label = Standaard
nyro-audio-animate = Golfpatroon animeren
nyro-audio-animate-note = Het golfpatroon beweegt zelfs als Windows-animaties zijn verminderd.
nyro-window-style = Kleuren, vensters en opmaakruimte
nyro-scheme = Kleurenschema van de browser
nyro-system =
    .label = Systeem
nyro-light =
    .label = Licht
nyro-dark =
    .label = Donker
nyro-auto =
    .label = Automatisch
nyro-raised = Schaduwen onder de pagina en het actieve tabblad
nyro-dots = Drie gekleurde vensterknoppen
nyro-space-background = Huidige werkruimteachtergrond
nyro-pattern = Textuur
nyro-pattern-none =
    .label = Geen
nyro-pattern-grain =
    .label = Korrel
nyro-texture = Textuurintensiteit
nyro-opacity = Achtergrondkleur doorzichtigheid
nyro-gap = Rand rondom de pagina
nyro-radius = Hoekstraal
nyro-web-style = Websitekleuren
nyro-layout-type-header = Zijbalk en tabbladen
nyro-layout-type = Adresbalk en tabbladen
nyro-layout-type-single = In de zijbalk
nyro-layout-type-multiple = Adres bovenaan
nyro-layout-type-collapsed = Alleen iconen
nyro-newtab-top = Plaats de nieuwe tab-knop bovenaan wanneer deze wordt weergegeven
nyro-clear-tabs = De knop voor het wissen van tabbladen tonen
nyro-tab-scroll = De knop voor het scrollen naar het geselecteerde tabblad tonen
nyro-pin-bg = Een achtergrond tonen achter de iconen van favoriete sites
nyro-address = Adresbalk en gesplitst weergave
nyro-domain = Alleen het domein in de zijbalk tonen
nyro-pane-bars = Gebruik een aparte werkbalk voor elk paneel in de gesplitste weergave
nyro-full-url = Volledige URL's in deze werkbalken tonen
nyro-tint = Gesplitste weergave werkbalken tinten
nyro-tint-description = Elke werkbalk neemt de kleur van zijn pagina over.
nyro-autohide = Werkbalken automatisch verbergen
nyro-autohide-bar = Bovenste werkbalk verbergen
nyro-autohide-both = Beide balken samen aan de rand van het venster tonen
nyro-autohide-move = Zijbalk animeren
nyro-autohide-motion-note = Geldt ook voor deze zijbalk als Windows-animaties worden verminderd.
nyro-autohide-flash = Zijbalk kort tonen bij het overschakelen van tabbladen
nyro-autohide-toast = Berichten tonen over nieuwe achtergrondtabbladen
nyro-backdrop-note = Beschikbaar wanneer Windows transparantie ondersteunt voor dit venster.
nyro-native-error = Deze sectie kon niet worden geladen. Selecteer het opnieuw om opnieuw te proberen.
nyro-back = Terug
nyro-all-results = Zoek ook op de website, beveiliging en account-instellingen
nyro-extensions-menu-only = Toon extensie-icoontjes alleen in het extensiemenu
nyro-traffic = Netwerksnelheid tonen
nyro-traffic-note = ↓ Download- en ↑ uploadsnelheid over alle NYRO-vensters (Mbit/s). Alleen gemeten wanneer ingeschakeld.
nyro-sidebar = Gedrag van de zijbalk
nyro-fixed =
    .label = Altijd zichtbaar
nyro-overlay =
    .label = Over pagina schuiven
nyro-push =
    .label = Pagina opzij schuiven
nyro-fixed-note = Tabbladen blijven naast de pagina.
nyro-overlay-note = Aan de rand van het venster verschijnen tabbladen boven de pagina.
nyro-push-note = Tabbladen verplaatsen de pagina naar de kant. De bovenste werkbalk blijft vast.
nyro-fonts = Lettertypes, tekengrootte en zoom
nyro-glass = Windows-transparantie gebruiken in het venster
nyro-autohide-bar-note = Beschikbaar met de adresbalk bovenaan.

nyro-routes = Links openen in werkruimtes
nyro-routes-external = Links van andere applicaties
nyro-routes-recent = Meest recente werkruimte
nyro-routes-add = Regel toevoegen
nyro-routes-contains = URL bevat
nyro-routes-equal = URL is gelijk aan
nyro-routes-regex = Reguliere uitdrukking
nyro-routes-match =
    .aria-label = Conditie
nyro-routes-reference =
    .aria-label = Adres of patroon
nyro-routes-target =
    .aria-label = Bestemming werkruimte
nyro-routes-save = Opslaan
nyro-routes-remove = Verwijderen
nyro-routes-invalid = De reguliere uitdrukking is ongeldig.

nyro-backup = Instellingen overzetten
nyro-backup-local = Instellingen van dit profiel opslaan of laden als lokaal JSON-bestand.
nyro-backup-excludes = Zonder cookies, wachtwoorden, geschiedenis en bladwijzers.
nyro-backup-export = Exporteren
nyro-backup-all = Alle groepen selecteren
nyro-backup-home = Startpagina’s
nyro-backup-width = Breedte van de zijbalk
nyro-backup-review = Controleer de wijzigingen. Importeer alleen vertrouwde bestanden.
nyro-backup-saved = Instellingen opgeslagen.
nyro-backup-error = Overdracht mislukt. Controleer het bestand en je selectie.
nyro-backup-skipped = Overgeslagen items ({ $count })
nyro-backup-undo = Ongedaan maken
nyro-backup-undone = Import ongedaan gemaakt.
nyro-backup-optional = Afzonderlijk selecteren
nyro-backup-delete = Kan bij afsluiten opgeslagen gegevens wissen.
nyro-backup-on = Aan
nyro-backup-off = Uit
nyro-backup-import-title = Instellingen importeren
nyro-backup-export-title = Instellingen exporteren
nyro-backup-incomplete = Sommige wijzigingen konden niet ongedaan worden gemaakt. Controleer je instellingen.
nyro-show-tab-memory = Geheugengebruik tonen als de aanwijzer boven een tabblad staat
