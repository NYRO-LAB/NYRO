# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

zen-settings-window-title = 
    .title = Seadistused
zen-settings-window-restart-note = Jõustub, kui { -brand-short-name } on uuesti käivitatud

## Sidebar

zen-settings-window-pane-general = Üldseadistused
zen-settings-window-pane-appearance = Välimus
zen-settings-window-pane-tabs = Vahekaardid
zen-settings-window-pane-integrations = Integrations
zen-settings-window-pane-containers = Konteinerid
zen-settings-window-pane-links = Lingid
zen-settings-window-pane-search = Otsing
zen-settings-window-pane-language = Keel
zen-settings-window-pane-shortcuts = Kiirklahvid
zen-settings-window-pane-advanced = Täiendavad seadistused
zen-settings-window-filter = 
    .placeholder = Otsi
zen-settings-window-filter-results = Otsingutulemused
zen-settings-window-filter-no-results = Ühtegi seadistust ei vasta sinu otsingule.
zen-settings-window-filter-more = Otsi valikust „Lisaseadistused“
zen-settings-window-link-privacy = Privaatsus ja turvalisus
zen-settings-window-link-passwords = Salasõnad ja automaattäide
zen-settings-window-link-permissions = Õigused
zen-settings-window-link-accessibility = Hõlbustus
zen-settings-window-link-mods = Mods
zen-settings-window-link-more = Lisaseadistused
zen-settings-window-link-donate = Toeta rahaliselt
zen-settings-window-link-about = Rakenduse teave: { -brand-short-name }

## General

zen-settings-window-default-browser = { -brand-short-name } on parim, kui kasutad seda oma vaikimisi veebibrauserina
zen-settings-window-default-browser-button = Määra { -brand-short-name } vaikimisi brauseriks
zen-settings-window-startup-header = Käivitamine
zen-settings-window-launch-on-login = Ava { -brand-short-name } automaatselt peale arvutisse sisselogimist
zen-settings-window-restore-session = Ava varasemad aknad ja vahekaardid
zen-settings-window-continue-where-left-off = Jätka sealt, kus jäid pooleli
zen-settings-window-check-default-browser = Kontrolli alati, kas { -brand-short-name } on sinu vaikimisi brauser
zen-settings-window-downloads-header = Allalaadimised
zen-settings-window-download-location = Allalaadimiste asukoht
zen-settings-window-download-location-other = 
    .label = Muu…
zen-settings-window-download-location-ask = 
    .label = Küsi iga kord
zen-settings-window-download-location-picker = Vali allalaadimiste kaust
zen-settings-window-updates-header = Uuendused
zen-settings-window-update-version = Versioon { $version }
zen-settings-window-update-check = Kontrolli uuenduste olemasolu…
zen-settings-window-update-history = Uuendamise ajalugu
zen-settings-window-update-history-button = Näita…

## Appearance

zen-settings-window-layout-header = Paigutus
zen-settings-window-layout = Tööriistariba paigutus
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
zen-settings-window-tabs-close-on-back = Ajaloo juurde tagasiminemisel sulge vahekaart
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

zen-settings-window-language = Brauseri { -brand-short-name } keel
zen-settings-window-language-note = Keele muutmine võib veebisaitidel sinu jälgimist hõlbustada.
zen-settings-window-language-more =
    .label = Rohkem keeli…
zen-settings-window-website-languages = Veebisaitide eelistatud keeled
zen-settings-window-website-languages-button = Vali…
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
    .label = Eemalda kiirklahv
zen-settings-window-shortcuts-menu-reset-all = 
    .label = Reset All Shortcuts
zen-settings-window-shortcuts-menu-extensions = 
    .label = Extension Shortcuts…
zen-settings-window-shortcuts-unassigned = ---
zen-settings-window-shortcuts-recording = Press keys…
zen-settings-window-shortcuts-no-window = Open a { -brand-short-name } window to see and change its shortcuts.
zen-settings-window-shortcuts-no-results = No shortcuts match your search.

## Sync

zen-settings-window-sync-signed-out = Võta { -brand-short-name } endaga kaasa
zen-settings-window-sync-signed-out-description = Sign in to sync your spaces, bookmarks, passwords and more across devices.
zen-settings-window-sync-sign-in = Logi sisse…
zen-settings-window-sync-account-header = Kasutajakonto
zen-settings-window-sync-manage-account = Halda kasutajakontot
zen-settings-window-sync-not-verified = This account needs to be verified
zen-settings-window-sync-login-failed = Sign in again to keep syncing
zen-settings-window-sync-sign-in-again = Sign In Again…
zen-settings-window-sync-header = Sync
zen-settings-window-sync-settings = Sync Settings…
zen-settings-window-dialog-done = Valmis
zen-settings-window-dialog-close = 
    .title = Sulge
    .aria-label = Sulge
zen-settings-window-sync-off = Sünkroonimine on lülitatud välja
zen-settings-window-sync-turn-on = Lülita sünkroonimine sisse…
zen-settings-window-sync-status = Olek
zen-settings-window-sync-status-syncing = Sünkroonin…
zen-settings-window-sync-status-never = Pole veel sünkroonitud
zen-settings-window-sync-status-just-now = Uuendatud just äsja
# Variables:
#   $date (Date): when the last sync finished
zen-settings-window-sync-status-date = Uuendatud { DATETIME($date, dateStyle: "medium", timeStyle: "short") }
zen-settings-window-sync-now = Sünkrooni kohe
zen-settings-window-sync-engine-spaces = Spaces
zen-settings-window-sync-spaces-unpinned = Include unpinned tabs
zen-settings-window-sync-spaces-unpinned-description = Also sync the regular tabs of each space, not just your pinned tabs and folders.
zen-settings-window-sync-engine-bookmarks = Järjehoidjad
zen-settings-window-sync-engine-history = Ajalugu
zen-settings-window-sync-engine-tabs = Avatud vahekaardid
zen-settings-window-sync-engine-passwords = Salasõnad
zen-settings-window-sync-engine-addons = Add-ons
zen-settings-window-sync-engine-prefs = Seadistused
zen-settings-window-sync-note = Sünkroonitud andmed on läbivalt krüptitud.
zen-settings-window-sync-connect-device = Ühenda muu seade…
zen-settings-window-sync-sign-out = Logi välja…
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
zen-settings-window-performance-header = Jõudlus
zen-settings-window-more-settings = Lisaseadistused…

## NYRO
nyro-dislikes = Näita YouTube’is mittemeeldimisi
nyro-dislikes-description = Hinnang teenuselt Return YouTube Dislike. Saadab iga avatud video ID aadressile returnyoutubedislikeapi.com. Privaatsetes akendes välja lülitatud.
nyro-preview = Eelversioon · Käsitsi uuendamine
nyro-import = Impordi Zenist
nyro-preload = Lehtede eellaadimine
nyro-preload-description = Luba saitidel laadida lingitud sisu enne lingile klõpsamist.
nyro-protection = Kuva aadressiribal kilp
nyro-protection-description = Vaata selle saidi blokeeritud jälitajaid ja erandeid.
nyro-profiles = Profiilid ja import
nyro-local = Sinu profiilid
nyro-new-profile = Uus profiil
nyro-current = Aktiivne
nyro-switch = Määra vaikeprofiiliks
nyro-profile-details =
    .aria-label = Profiili „{ $name }“ üksikasjad
    .title = Profiili üksikasjad
nyro-rename = Nimeta ümber
nyro-launch = Ava uues aknas
nyro-remove = Kustuta…
nyro-folder-profile = Profiili kaust
nyro-folder-cache = Kohalik kaust
nyro-folder-open = Ava
nyro-profile-in-use = See profiil on juba avatud.
nyro-profile-protected = See profiil on endiselt vajalik ja seda ei saa kustutada.
nyro-profile-error = Profiilitoimingut ei saanud lõpule viia.
nyro-profile-conflict = Profiilide nimekiri muutus. Uuendamiseks taaskäivita NYRO.
nyro-restart-group = Taaskäivita
nyro-restart-nyro = Kehtib kõigi avatud akende puhul
nyro-restart-safe = Ilma laiendusteta…
nyro-restart = Taaskäivita
nyro-switched = Lõpetage NYRO täielikult ja ava see uuesti, et kasutada "{ $name }".
nyro-source-label = Zeni profiil
nyro-standard = Vaikimisi
nyro-target = Impordi NYRO vaikeprofiili
nyro-target-description = Andmed lisatakse olemasolevatele. Küpsised ja sisselogimised jäävad eraldi.
nyro-data = Vali andmed…
nyro-instructions = Sulge Zen ja vali, mida profiilist „{ $name }“ üle tuua.
nyro-no-source = Zeni profiili ei leitud. Vali kaust käsitsi.
nyro-choose = Sirvi…
nyro-bookmarks = Järjehoidjad ja kaustad
nyro-history = Sirvimisajalugu
nyro-spaces = Tööalad, kinnitatud ja avatud kaardid
nyro-spaces-description = Saadaval pärast taaskäivitamist. Veebiaadressid võivad sisaldada isikuandmeid ja avaneda käivitamisel.
nyro-appearance = Värvid, teralisus, tööriistaribad ja kaartide paigutus
nyro-excluded = Jääd NYROs sisse logituks. Zenist ei impordita kunagi küpsiseid, paroole, vormiandmeid ega saitide salvestatud andmeid.
nyro-passwords = Salvestatud paroolid
nyro-passwords-note = Impordi eraldi failist. CSV-failid sisaldavad paroole lihttekstina.
nyro-password-manager = Paroolihaldur
nyro-cancel = Loobu
nyro-start = Impordi
nyro-confirm = Kinnita valik
nyro-summary = Kas importida valitud andmed vaikeprofiili „{ $target }“? Olemasolevad kirjed säilivad. Valitud sätted asendavad vastavad NYRO sätted.
nyro-working = Andmete importimine…
nyro-done = Import on lõpetatud. Mõned sätted jõustuvad pärast taaskäivitamist.
nyro-done-spaces = Import on ette valmistatud. Tööalade ja kaartide nägemiseks sulge NYRO ja ava uuesti.
nyro-nothing = Uusi kirjeid ega vastavaid sätteid ei leitud.
nyro-close = Sulge
nyro-invalid = Vali Zeni kohaliku profiili kaust.
nyro-busy = Sulge Zen ja teiste profiilide aknad ning proovi uuesti.
nyro-wrong-profile = Ava esmalt NYRO vaikeprofiil. Kui valisid selle äsja, taaskäivita NYRO.
nyro-pending = Tööalade import on ootel. Taaskäivita esmalt NYRO.
nyro-missing = Profiilis puudub osa valitud andmetest. Muuda valikut.
nyro-failed = Import jäi pooleli. Lisatud kirjed säilivad. Kontrolli kausta õigusi ja vaba kettaruumi.
nyro-nav-appearance = Välimus
nyro-nav-advanced = Juhtimine ja jõudlus
nyro-nav-links = Lingid ja eelvaated
nyro-nav-home = Avaleht ja uued kaardid
nyro-nav-files = Allalaadimised ja failid
nyro-nav-privacy = Privaatsus ja turvalisus
nyro-nav-passwords = Paroolid ja automaattäide
nyro-nav-permissions = Õigused ja saitide andmed
nyro-nav-accessibility = Hõlbustus
nyro-nav-sync = Konto ja sünkroonimine
nyro-tabs-browsing = Kaartide eelvaated, rühmad ja sirvimine
nyro-search-details = Aadressisoovitused ja otsingu otseteed
nyro-language-details = Brauseri keel, tõlked ja sõnaraamatud
nyro-hardware-note = Selle muutmiseks keela soovitatud jõudlussätted.
nyro-memory = Vabasta kasutamata mälu
nyro-memory-description = Vabastab NYRO ja avatud kaartide mälu. See võib põhjustada lühikese pausi.
nyro-memory-release = Vabasta mälu
nyro-memory-running = Mälu vabastamine…
nyro-memory-done = Valmis. Kõik kaardid jäävad avatuks.
nyro-memory-error = Mälu ei õnnestunud vabastada.
nyro-audio-label = Kaardi helinäidik
nyro-audio-note = Kaardi vaigistamiseks klõpsa kõlaril.
nyro-audio-wave =
    .label = Õrn laine
nyro-audio-strong =
    .label = Tugev laine
nyro-audio-badge =
    .label = Ümmargune ikoon
nyro-audio-standard =
    .label = Vaikimisi
nyro-audio-animate = Animeeri helilainet
nyro-audio-animate-note = Laine liigub ka siis, kui Windowsi animatsioone on vähendatud.
nyro-window-style = Värvid, aknad ja vahed
nyro-scheme = Brauseri värviskeem
nyro-system =
    .label = Süsteem
nyro-light =
    .label = Hele
nyro-dark =
    .label = Tume
nyro-auto =
    .label = Automaatne
nyro-raised = Varjud lehe ja aktiivse kaardi all
nyro-dots = Kolm värvilist aknanuppu
nyro-space-background = Aktiivse tööala taust
nyro-pattern = Tekstuur
nyro-pattern-none =
    .label = Puudub
nyro-pattern-grain =
    .label = Teralisus
nyro-texture = Tekstuuri tugevus
nyro-opacity = Taustavärvi läbipaistmatus
nyro-gap = Vahe lehe ümber
nyro-radius = Nurkade raadius
nyro-web-style = Saitide värvid
nyro-layout-type-header = Külgriba ja kaardid
nyro-layout-type = Aadressiriba ja kaardid
nyro-layout-type-single = Külgribal
nyro-layout-type-multiple = Aadressiriba ülal
nyro-layout-type-collapsed = Ainult ikoonid
nyro-newtab-top = Kuva uue kaardi nupp ülaosas, kui see on nähtaval
nyro-clear-tabs = Kuva kaartide puhastamise nupp
nyro-tab-scroll = Kuva valitud kaardini kerimise nupp
nyro-pin-bg = Kuva lemmikute ikoonide taga taust
nyro-address = Aadressiriba ja jagatud vaade
nyro-domain = Kuva külgribal ainult domeen
nyro-pane-bars = Anna igale paanile oma tööriistariba
nyro-full-url = Kuva neil tööriistaribadel täielikud aadressid
nyro-tint = Tooni jagatud vaate tööriistaribasid
nyro-tint-description = Iga tööriistariba kasutab oma lehe värvi.
nyro-autohide = Peida tööriistaribad automaatselt
nyro-autohide-bar = Peida ülemine tööriistariba
nyro-autohide-both = Kuva akna servas mõlemad ribad korraga
nyro-autohide-move = Animeeri külgriba
nyro-autohide-motion-note = Kehtib külgriba puhul ka siis, kui Windowsi animatsioone on vähendatud.
nyro-autohide-flash = Kuva kaartide vahetamisel korraks külgriba
nyro-autohide-toast = Teavita uutest taustakaartidest
nyro-backdrop-note = Saadaval, kui Windows toetab selle akna läbipaistvust.
nyro-native-error = Jaotise laadimine ebaõnnestus. Uuesti proovimiseks vali see uuesti.
nyro-back = Tagasi
nyro-all-results = Otsi ka saidi-, turva- ja kontosätetest
nyro-extensions-menu-only = Kuva laienduste ikoone ainult laienduste menüüs
nyro-traffic = Kuva võrgu kiirus
nyro-traffic-note = Allalaadimiskiirus ↓ ja üleslaadimiskiirus ↑ kõigis NYRO akendes (Mbit/s). Mõõdetakse ainult siis, kui see on lubatud.
nyro-sidebar = Külgriba käitumine
nyro-fixed =
    .label = Alati nähtav
nyro-overlay =
    .label = Kuva lehe peal
nyro-push =
    .label = Nihuta lehte
nyro-fixed-note = Kaardid jäävad lehe kõrvale.
nyro-overlay-note = Akna servas avanevad kaardid lehe peal.
nyro-push-note = Kaardid nihutavad lehe kõrvale. Ülemine tööriistariba jääb paigale.
nyro-fonts = Fondid, teksti suurus ja suurendus
nyro-glass = Kasuta aknas Windowsi läbipaistvusefekti
nyro-autohide-bar-note = Saadaval, kui aadressiriba on ülal.

nyro-routes = Ava lingid tööaladel
nyro-routes-external = Lingid teistest rakendustest
nyro-routes-recent = Viimati kasutatud tööala
nyro-routes-add = Lisa reegel
nyro-routes-contains = URL sisaldab
nyro-routes-equal = URL on
nyro-routes-regex = Regulaaravaldis
nyro-routes-match =
    .aria-label = Tingimus
nyro-routes-reference =
    .aria-label = Aadress või muster
nyro-routes-target =
    .aria-label = Sihttööala
nyro-routes-save = Salvesta
nyro-routes-remove = Eemalda
nyro-routes-invalid = Regulaaravaldis on vigane.

nyro-backup = Seadete ülekandmine
nyro-backup-local = Salvesta või laadi profiili seaded kohaliku JSON-failina.
nyro-backup-excludes = Küpsiseid, paroole, ajalugu ega järjehoidjaid ei kaasata.
nyro-backup-export = Ekspordi
nyro-backup-all = Vali kõik rühmad
nyro-backup-home = Avalehed
nyro-backup-width = Külgriba laius
nyro-backup-review = Vaata muudatused üle. Impordi ainult usaldusväärseid faile.
nyro-backup-saved = Seaded salvestati.
nyro-backup-error = Ülekanne ebaõnnestus. Kontrolli faili ja valikut.
nyro-backup-skipped = Vahele jäetud kirjed ({ $count })
nyro-backup-undo = Võta tagasi
nyro-backup-undone = Import võeti tagasi.
nyro-backup-optional = Vali ükshaaval
nyro-backup-delete = Võib sulgemisel salvestatud andmed kustutada.
nyro-backup-on = Sees
nyro-backup-off = Väljas
nyro-backup-import-title = Impordi seaded
nyro-backup-export-title = Ekspordi seaded
nyro-backup-incomplete = Kõiki muudatusi ei saanud tagasi võtta. Kontrolli seadeid.
nyro-show-tab-memory = Näita mälukasutust kursori viimisel kaardile
