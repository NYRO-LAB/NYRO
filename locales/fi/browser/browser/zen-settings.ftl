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

zen-settings-window-language = Selaimen { -brand-short-name } kieli
zen-settings-window-language-note = Kielen vaihtaminen voi helpottaa verkkosivustojen suorittamaa seurantaa.
zen-settings-window-language-more =
    .label = Lisää kieliä…
zen-settings-window-website-languages = Verkkosivustojen ensisijaiset kielet
zen-settings-window-website-languages-button = Valitse…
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
nyro-dislikes = Näytä alapeukut YouTubessa
nyro-dislikes-description = Return YouTube Dislike -palvelun arvio. Lähettää jokaisen avaamasi videon tunnisteen osoitteeseen returnyoutubedislikeapi.com. Ei käytössä yksityisissä ikkunoissa.
nyro-preview = Esikatseluversio · Manuaaliset päivitykset
nyro-import = Tuo Zenistä
nyro-preload = Esilataa sivuja
nyro-preload-description = Salli sivujen lataaminen linkitettyä sisältöä ennen kuin klikkaat.
nyro-protection = Näytä kilpi osoitepalkissa
nyro-protection-description = Näytä, mitkä seuranta-aineistot on estetty ja poikkeukset tälle verkkosivustolle.
nyro-profiles = Profiilit ja tuonti
nyro-local = Omat profiilit
nyro-new-profile = Uusi profiili
nyro-current = Aktiivinen
nyro-switch = Aseta oletusarvoiseksi
nyro-profile-details =
    .aria-label = Tiedot kohdasta "{ $name }"
    .title = Profiilin tiedot
nyro-rename = Nimeä uudelleen
nyro-launch = Avaa uuteen ikkunaan
nyro-remove = Poista…
nyro-folder-profile = Profiilin kansio
nyro-folder-cache = Paikallinen kansio
nyro-folder-open = Avaa
nyro-profile-in-use = Tämä profiili on jo auki.
nyro-profile-protected = Tätä profiilia tarvitaan edelleen, eikä sitä voi poistaa.
nyro-profile-error = Profiilin toiminto ei onnistunut.
nyro-profile-conflict = Profielista on tullut muuttunut. Aloita NYRO uudelleen, jotta se päivittyy.
nyro-restart-group = Käynnistä uudelleen
nyro-restart-nyro = Koskee kaikkia avoimia ikkunoita
nyro-restart-safe = Ilman laajennuksia…
nyro-restart = Käynnistä uudelleen
nyro-switched = Poistu NYROsta täysin ja avaa se uudelleen käyttääksesi "{ $name }".
nyro-source-label = Zen-profiili
nyro-standard = Oletus
nyro-target = Tuo tietosi NYRO:n oletusprofiiliin
nyro-target-description = Lisää tietoja ilman, että korvaat omia. Cookieet ja kirjautumiset pysyvät erillään.
nyro-data = Valitse tiedot…
nyro-instructions = Sulje Zen ja valitse, mitä tuodaan "{ $name }":stä.
nyro-no-source = Ei Zen-profiilia löydetty. Valitse kansio manuaalisesti.
nyro-choose = Selaa…
nyro-bookmarks = Kirjanmerkit ja kansiot
nyro-history = Selaushistoria
nyro-spaces = Työtilat, kiinnitetyt välilehdet ja avatut verkkovälilehdet
nyro-spaces-description = Saatavilla uudelleenkäynnistyksen jälkeen. Verkko-osoitteissa voi olla henkilötietoja, ja sivut voivat avautua käynnistyksen yhteydessä.
nyro-appearance = Värit, rakeisuus, työkalupalkit ja välilehden sijainti
nyro-excluded = Olet pysyvästi kirjautuneena tilisiin NYRO:ssa. Zenin cookieet, salasanat, lomake tiedot ja verkkosivujen tallennukset eivät koskaan tuoda mitään.
nyro-passwords = Tallennetut salasanat
nyro-passwords-note = Tuota salasanoja erikseen tiedostosta. CSV-tiedostojen sisällä olevat salasanat ovat luettavissa selkeänä tekstinä.
nyro-password-manager = Salasanojen hallinta
nyro-cancel = Peruuta
nyro-start = Tuo
nyro-confirm = Vahvista valinta
nyro-summary = Tuota valitut tiedot oletusprofiiliisi "{ $target }"? Olemassa olevat kohdat säilytetään. Valitut asetukset korvaavat vastaavat asetukset NYRO:ssa.
nyro-working = Tiedon tuominen…
nyro-done = Tuo on valmis. Joissakin asetuksissa vaikuttaminen vaatii uudelleenkäynnistystä.
nyro-done-spaces = Tuo on valmis. Sulje NYRO ja avaa se uudelleen nähdäksesi työtilasi ja välilehdtesi.
nyro-nothing = Ei uusia kohteita tai vastaavia asetuksia löydetty.
nyro-close = Sulje
nyro-invalid = Valitse paikallinen Zen-profiilifolderi.
nyro-busy = Sulje Zen ja muut profiilipuikkunat ja yritä uudelleen.
nyro-wrong-profile = Avaa ensin oletusprofiilisi NYRO:ssa. Jos valitsit sen juuri nyt, uudelleenkäynnistä NYRO.
nyro-pending = Työtilojen tuonti odottaa. Käynnistä NYRO ensin uudelleen.
nyro-missing = Profiilissa puuttuu joitakin valittuja tietoja. Muuta valintaa.
nyro-failed = Tuon ei onnistunut. Olemassa olevat kohdat säilytetään. Tarkista kansiolupaukset ja käytettävä tila.
nyro-nav-appearance = Ulkoasu
nyro-nav-advanced = Ohjaimet ja suorituskyky
nyro-nav-links = Linkit ja esikatselut
nyro-nav-home = Alkusivu ja uudet välilehdet
nyro-nav-files = Lataukset ja tiedostot
nyro-nav-privacy = Privaatius ja turvallisuus
nyro-nav-passwords = Salasanat ja automaattinen täyttö
nyro-nav-permissions = Luvat ja sivun tiedot
nyro-nav-accessibility = Saavutettavuus
nyro-nav-sync = Tili ja synkronointi
nyro-tabs-browsing = Välilehden esikatselut, ryhmät ja selaus
nyro-search-details = Osoitteen ehdotukset ja hakunäppäimet
nyro-language-details = Selaimen kieli, käännökset ja sanakirjat
nyro-hardware-note = Poista suositellut suorituskykyasetukset muuttaaksesi tätä.
nyro-memory = Vapauta käyttämätön muisti
nyro-memory-description = Vapauttaa muistia NYROssa ja avoimissa välilehdissä. Tämä voi aiheuttaa lyhyen tauon.
nyro-memory-release = Vapauta muistia
nyro-memory-running = Vapautetaan muistia…
nyro-memory-done = Valmis. Kaikki välilehdet ovat vielä auki.
nyro-memory-error = Muistia ei voitu vapauttaa.
nyro-audio-label = Välilehden äänimerkki
nyro-audio-note = Mykistä välilehti napsauttamalla kaiutinta.
nyro-audio-wave =
    .label = Hillitty aalto
nyro-audio-strong =
    .label = Voimakas aalto
nyro-audio-badge =
    .label = Pyöreä kuvake
nyro-audio-standard =
    .label = Oletus
nyro-audio-animate = Animoi ääniaalto
nyro-audio-animate-note = Aalto liikkuu myös silloin, kun Windowsin animaatiot on vähennetty.
nyro-window-style = Värit, ikkunat ja välimatkat
nyro-scheme = Selaimen värimaailma
nyro-system =
    .label = Järjestelmä
nyro-light =
    .label = Vaalea
nyro-dark =
    .label = Tumma
nyro-auto =
    .label = Automaattinen
nyro-raised = Varjo sivun ja aktiivisen välilehden alla
nyro-dots = Kolme värillistä ikkunapainiketta
nyro-space-background = Nykyisen työtilan taustaväri
nyro-pattern = Pintakuvio
nyro-pattern-none =
    .label = Ei mitään
nyro-pattern-grain =
    .label = Rakeisuus
nyro-texture = Pintakuvion voimakkuus
nyro-opacity = Taustavärien läpinäkyvyys
nyro-gap = Sivun reunus
nyro-radius = Kulman säde
nyro-web-style = Verkkosivujen värit
nyro-layout-type-header = Sivupalkki ja välilehdet
nyro-layout-type = Osoitepalkki ja välilehdet
nyro-layout-type-single = Sivupalkissa
nyro-layout-type-multiple = Osoite yläosassa
nyro-layout-type-collapsed = Vain kuvakkeet
nyro-newtab-top = Sijoita uusi välilehti -painike yläosaan, kun se näkyy
nyro-clear-tabs = Näytä välilehtien tyhjennyspainike
nyro-tab-scroll = Näytä painike sivun liukuttamiseen valitun välilehden päälle
nyro-pin-bg = Näytä tausta ikonien takana suosittujen sivujen kohdalla
nyro-address = Osoitepalkki ja jakokatkaukset
nyro-domain = Näytä vain verkkotunnus sivupalkissa
nyro-pane-bars = Käytä erillistä työkalupalkkia jokaiselle paneelille jakokatkauksessa
nyro-full-url = Näytä koko URL:n näissä työkalupalkkeissa
nyro-tint = Värjää jakokatkauksen työkalupalkit
nyro-tint-description = Jokainen työkalupalkki ottaa värinsä sivultaan.
nyro-autohide = Piilota työkalupalkit automaattisesti
nyro-autohide-bar = Piilota ylätyökalupalkki
nyro-autohide-both = Näytä molemmat palkit ikkunan reunassa
nyro-autohide-move = Animoi sivupalkki
nyro-autohide-motion-note = Soveltuu tähän sivupalkkiin myös Windowsin animaatioiden vähentäessä.
nyro-autohide-flash = Näytä sivupalkki hetkeksi välilehteä vaihdettaessa
nyro-autohide-toast = Ilmoita uusista taustavälilehdistä
nyro-backdrop-note = Käytettävissä, kun Windows tukee läpinäkyvyyttä tälle ikkunalle.
nyro-native-error = Tätä osiota ei voitu ladata. Valitse se uudelleen yrittääksesi uudelleen.
nyro-back = Takaisin
nyro-all-results = Etsi verkkosivustoa, turvallisuus- ja tilikkoihin liittyviä asetuksia
nyro-extensions-menu-only = Näytä laajennusikoni vain laajennusvalikossa
nyro-traffic = Näytä verkko nopeus
nyro-traffic-note = Lataus- ↓ ja lähetysnopeus ↑ kaikissa NYRO-ikkunoissa (Mbit/s). Mitataan vain toiminnon ollessa käytössä.
nyro-sidebar = Sivupalkin käyttäytyminen
nyro-fixed =
    .label = Aina näkyvissä
nyro-overlay =
    .label = Näytä sivun päällä
nyro-push =
    .label = Siirrä sivua sivuun
nyro-fixed-note = Välilehdet pysyvät sivun vieressä.
nyro-overlay-note = Ikkunan reunassa välilehdet ilmestyvät sivun päälle.
nyro-push-note = Välilehdet siirtävät sivun puolelle. Ylätyökalupalkki pysyy kiinteänä.
nyro-fonts = Kirjaimetyypit, tekstin koko ja zoom
nyro-glass = Käytä Windowsin läpinäkyvyyttä ikkunassa
nyro-autohide-bar-note = Käytettävissä, kun osoitepalkki on yläreunassa.

nyro-routes = Avaa linkit työtiloissa
nyro-routes-external = Linkit muista sovelluksista
nyro-routes-recent = Viimeisin työtila
nyro-routes-add = Lisää sääntö
nyro-routes-contains = URL sisältää
nyro-routes-equal = URL on yhtä
nyro-routes-regex = Säännöllinen lauseke
nyro-routes-match =
    .aria-label = Ehto
nyro-routes-reference =
    .aria-label = Osoite tai malli
nyro-routes-target =
    .aria-label = Kohdetyötila
nyro-routes-save = Tallenna
nyro-routes-remove = Poista
nyro-routes-invalid = Säännöllinen lauseke on virheellinen.

nyro-backup = Siirrä asetuksia
nyro-backup-local = Tallenna tai lataa profiilin asetukset paikallisena JSON-tiedostona.
nyro-backup-excludes = Ei sisällä evästeitä, salasanoja, historiaa tai kirjanmerkkejä.
nyro-backup-export = Vie
nyro-backup-all = Valitse kaikki ryhmät
nyro-backup-home = Aloitussivut
nyro-backup-width = Sivupalkin leveys
nyro-backup-review = Tarkista muutokset. Tuo vain luotettavia tiedostoja.
nyro-backup-saved = Asetukset tallennettu.
nyro-backup-error = Siirto epäonnistui. Tarkista tiedosto ja valinnat.
nyro-backup-skipped = Ohitetut kohteet ({ $count })
nyro-backup-undo = Kumoa
nyro-backup-undone = Tuonti kumottu.
nyro-backup-optional = Valitse erikseen
nyro-backup-delete = Voi poistaa tallennettuja tietoja suljettaessa.
nyro-backup-on = Käytössä
nyro-backup-off = Pois käytöstä
nyro-backup-import-title = Tuo asetuksia
nyro-backup-export-title = Vie asetuksia
nyro-backup-incomplete = Kaikkia muutoksia ei voitu kumota. Tarkista asetukset.
nyro-show-tab-memory = Näytä muistinkäyttö, kun osoitin on välilehden päällä
