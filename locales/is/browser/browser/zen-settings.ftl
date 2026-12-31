# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

zen-settings-window-title = 
    .title = Stillingar
zen-settings-window-restart-note = Takes effect after restarting { -brand-short-name }

## Sidebar

zen-settings-window-pane-general = Almennt
zen-settings-window-pane-appearance = Útlit
zen-settings-window-pane-tabs = Flipar
zen-settings-window-pane-integrations = Samþættingar
zen-settings-window-pane-containers = Containers
zen-settings-window-pane-links = Tenglar
zen-settings-window-pane-search = Leita
zen-settings-window-pane-language = Tungumál
zen-settings-window-pane-shortcuts = Flýtileiðir
zen-settings-window-pane-advanced = Ítarlegt
zen-settings-window-filter = 
    .placeholder = Leita
zen-settings-window-filter-results = Leitarniðurstöður
zen-settings-window-filter-no-results = No settings match your search.
zen-settings-window-filter-more = Search in More Settings
zen-settings-window-link-privacy = Privacy & Security
zen-settings-window-link-passwords = Passwords & Autofill
zen-settings-window-link-permissions = Heimildir
zen-settings-window-link-accessibility = Auðveldað aðgengi
zen-settings-window-link-mods = Mods
zen-settings-window-link-more = More Settings
zen-settings-window-link-donate = Styrkja
zen-settings-window-link-about = Um { -brand-short-name }

## General

zen-settings-window-default-browser = { -brand-short-name } works best as your default browser
zen-settings-window-default-browser-button = Set { -brand-short-name } as Default
zen-settings-window-startup-header = Ræsing
zen-settings-window-launch-on-login = Open { -brand-short-name } automatically when your computer starts up
zen-settings-window-restore-session = Open previous windows and tabs
zen-settings-window-continue-where-left-off = Continue where you left off
zen-settings-window-check-default-browser = Always check if { -brand-short-name } is your default browser
zen-settings-window-downloads-header = Niðurhal
zen-settings-window-download-location = Niðurhalsstaðsetning
zen-settings-window-download-location-other = 
    .label = Annað…
zen-settings-window-download-location-ask = 
    .label = Spyrja í hvert skipti
zen-settings-window-download-location-picker = Choose Download Folder
zen-settings-window-updates-header = Uppfærslur
zen-settings-window-update-version = Útgáfa { $version }
zen-settings-window-update-check = Athuga með uppfærslur…
zen-settings-window-update-history = Uppfærsluferill
zen-settings-window-update-history-button = Show…

## Appearance

zen-settings-window-layout-header = Framsetning
zen-settings-window-layout = Toolbar layout
zen-settings-window-layout-single = Single toolbar
zen-settings-window-layout-multiple = Multiple toolbars
zen-settings-window-layout-collapsed = Collapsed sidebar
zen-settings-window-tabs-right = Show tabs on the right
zen-settings-window-newtab-button = Show the new tab button in the tab list
zen-settings-window-newtab-button-top = Keep the new tab button above the tabs
zen-settings-window-toolbar-tint = Tint pane toolbars with the page color
zen-settings-window-toolbar-tint-description = In split view, each pane’s toolbar takes the color of its page.
zen-settings-window-backdrop-header = Gluggi
zen-settings-window-backdrop = Bakgrunnur glugga
zen-settings-window-backdrop-description = The material Windows draws behind { -brand-short-name }’s windows
zen-settings-window-backdrop-mica = 
    .label = Mica
zen-settings-window-backdrop-mica-alt = 
    .label = Mica Alt
zen-settings-window-backdrop-acrylic = 
    .label = Akrýl

## Tabs

zen-settings-window-tabs-header = Hegðun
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
zen-settings-window-pinned-header = Festir flipar
zen-settings-window-pinned-restore = Restore pinned tabs to their pinned page on startup
zen-settings-window-pinned-separate-essentials = Keep separate Essentials for each container
zen-settings-window-integrations-description = Hover a pinned tab or an Essential to see what is new on it, read with that tab’s own session. Nothing is sent anywhere else.
zen-settings-window-integrations-enabled = Show live previews when hovering pinned tabs and Essentials
zen-settings-window-integrations-services-header = Þjónustur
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
    .title = Breyta
zen-settings-window-containers-remove = 
    .title = Fjarlægja
zen-settings-window-containers-remove-title = Remove this container?
# Variables:
#   $count (Number): number of tabs that will be closed
zen-settings-window-containers-remove-body =
    { $count ->
        [one] Removing this container closes { $count } container tab.
       *[other] Removing this container closes { $count } container tabs.
    }
zen-settings-window-containers-remove-confirm = Fjarlægja
zen-settings-window-containers-remove-cancel = Hætta við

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

zen-settings-window-search-engine = Sjálfgefin leitarvél
zen-settings-window-search-suggestions = Show search suggestions
zen-settings-window-search-suggestions-private = Show search suggestions in private windows
zen-settings-window-site-search-key = Key that starts searching a site
zen-settings-window-site-search-key-description = Press it after typing a site or its keyword in the address bar.
zen-settings-window-site-search-key-tab = 
    .label = Tab
zen-settings-window-site-search-key-tab-or-space = 
    .label = Tab or Space
zen-settings-window-search-engines-header = Leitarvélar
zen-settings-window-search-engines-description = Type an engine’s keyword in the address bar to search with it. Turn an engine off to hide it from search.
zen-settings-window-search-keyword = 
    .placeholder = Stikkorð
    .aria-label = Stikkorð
zen-settings-window-search-engine-remove = 
    .title = Fjarlægja
zen-settings-window-search-add = Bæta við leitarvél…
zen-settings-window-search-restore = Endurheimta sjálfgefið

## Language

zen-settings-window-language = Tungumál { -brand-short-name }
zen-settings-window-language-note = Ef þú breytir tungumálinu getur það auðveldað vefsvæðum að fylgjast með þér.
zen-settings-window-language-more =
    .label = Fleiri tungumál…
zen-settings-window-website-languages = Valin tungumál fyrir vefsvæði
zen-settings-window-website-languages-button = Velja…
zen-settings-window-translations-header = Þýðingar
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
zen-settings-window-performance-header = Afköst
zen-settings-window-more-settings = More Settings…

## NYRO
nyro-dislikes = Sýna fjölda þeirra sem líkar ekki á YouTube
nyro-dislikes-description = Áætlun frá Return YouTube Dislike. Sendir auðkenni hvers myndbands sem þú opnar til returnyoutubedislikeapi.com. Óvirkt í huliðsgluggum.
nyro-preview = Forskoðunarútgáfa · Handvirkar uppfærslur
nyro-import = Flytja inn úr Zen
nyro-preload = Forhlaða síðum
nyro-preload-description = Leyfa vefsvæðum að hlaða efni tengla áður en þú smellir.
nyro-protection = Sýna skjöldinn á vistfangastikunni
nyro-protection-description = Sjá hvaða rekjur voru stöðvaðar og hvaða undantekningar gilda fyrir þetta vefsvæði.
nyro-profiles = Notandasnið og innflutningur
nyro-local = Notandasniðin þín
nyro-new-profile = Nýtt notandasnið
nyro-current = Í notkun
nyro-switch = Gera sjálfgefið
nyro-profile-details =
    .aria-label = Upplýsingar um „{ $name }“
    .title = Upplýsingar um notandasnið
nyro-rename = Endurnefna
nyro-launch = Opna í nýjum glugga
nyro-remove = Eyða…
nyro-folder-profile = Mappa notandasniðs
nyro-folder-cache = Staðvær mappa
nyro-folder-open = Opna
nyro-profile-in-use = Þetta notandasnið er þegar opið.
nyro-profile-protected = Enn er þörf á þessu notandasniði og því er ekki hægt að eyða því.
nyro-profile-error = Ekki tókst að ljúka aðgerðinni á notandasniðinu.
nyro-profile-conflict = Listinn yfir notandasnið hefur breyst. Endurræstu NYRO til að uppfæra hann.
nyro-restart-group = Endurræsa
nyro-restart-nyro = Á við um alla opna glugga
nyro-restart-safe = Án viðbóta…
nyro-restart = Endurræsa
nyro-switched = Lokaðu NYRO alveg og opnaðu aftur til að nota „{ $name }“.
nyro-source-label = Notandasnið í Zen
nyro-standard = Sjálfgefið
nyro-target = Flytja inn í sjálfgefna notandasniðið þitt í NYRO
nyro-target-description = Gögnin bætast við þau sem fyrir eru. Vefkökur og innskráningar haldast aðskildar.
nyro-data = Velja gögn…
nyro-instructions = Lokaðu Zen og veldu hvað á að flytja inn úr „{ $name }“.
nyro-no-source = Ekkert Zen-notandasnið fannst. Veldu möppu handvirkt.
nyro-choose = Fletta…
nyro-bookmarks = Bókamerki og möppur
nyro-history = Vafurferill
nyro-spaces = Vinnusvæði, festir flipar og opnir vefflipar
nyro-spaces-description = Tiltækt eftir endurræsingu. Vistföng geta innihaldið persónuupplýsingar og síðurnar gætu hlaðist við ræsingu.
nyro-appearance = Litir, korn, verkfærastikur og staðsetning flipa
nyro-excluded = Innskráningar þínar í NYRO haldast óbreyttar. Vefkökur, lykilorð, gögn úr eyðublöðum og gögn í vefgeymslu Zen eru aldrei flutt inn með þessari aðgerð.
nyro-passwords = Vistuð lykilorð
nyro-passwords-note = Flyttu lykilorð sérstaklega inn úr skrá. Lykilorð í CSV-skrám eru á læsilegu formi.
nyro-password-manager = Lykilorðastjóri
nyro-cancel = Hætta við
nyro-start = Flytja inn
nyro-confirm = Staðfesta val
nyro-summary = Flytja valin gögn inn í sjálfgefna notandasniðið „{ $target }“? Fyrri færslur haldast. Valdar stillingar koma í stað samsvarandi stillinga í NYRO.
nyro-working = Flyt inn gögn…
nyro-done = Innflutningi lokið. Sumar stillingar taka gildi eftir endurræsingu.
nyro-done-spaces = Innflutningur tilbúinn. Lokaðu NYRO og opnaðu aftur til að sjá vinnusvæðin þín og flipana.
nyro-nothing = Engar nýjar færslur eða samsvarandi stillingar fundust.
nyro-close = Loka
nyro-invalid = Veldu möppu Zen-notandasniðs á þessari tölvu.
nyro-busy = Lokaðu Zen og gluggum annarra notandasniða og reyndu aftur.
nyro-wrong-profile = Opnaðu fyrst sjálfgefna notandasniðið þitt í NYRO. Ef þú varst að velja það skaltu endurræsa NYRO.
nyro-pending = Innflutningur vinnusvæða er í bið. Endurræstu NYRO fyrst.
nyro-missing = Sum gögnin sem þú valdir vantar í notandasniðið. Breyttu valinu.
nyro-failed = Ekki tókst að ljúka innflutningi. Færslur sem þegar var bætt við haldast. Athugaðu aðgangsheimildir möppunnar og laust diskpláss.
nyro-nav-appearance = Útlit
nyro-nav-advanced = Stýringar og afköst
nyro-nav-links = Tenglar og forskoðun
nyro-nav-home = Heimasíða og nýir flipar
nyro-nav-files = Niðurhal og skrár
nyro-nav-privacy = Friðhelgi og öryggi
nyro-nav-passwords = Lykilorð og sjálfvirk útfylling
nyro-nav-permissions = Heimildir og gögn vefsvæða
nyro-nav-accessibility = Aðgengi
nyro-nav-sync = Reikningur og samstilling
nyro-tabs-browsing = Forskoðun flipa, hópar og vöfrun
nyro-search-details = Tillögur að vistföngum og flýtileiðir við leit
nyro-language-details = Tungumál vafra, þýðingar og orðasöfn
nyro-hardware-note = Slökktu á ráðlögðum afkastastillingum til að breyta þessu.
nyro-memory = Losa ónotað minni
nyro-memory-description = Losa minni í NYRO og opnum flipum. Þetta getur valdið stuttu hléi.
nyro-memory-release = Losa minni
nyro-memory-running = Losa minni…
nyro-memory-done = Lokið. Allir flipar eru enn opnir.
nyro-memory-error = Ekki tókst að losa minni.
nyro-audio-label = Hljóðvísir á flipa
nyro-audio-note = Smelltu á hátalarann til að þagga niður í flipanum.
nyro-audio-wave =
    .label = Dauf bylgja
nyro-audio-strong =
    .label = Áberandi bylgja
nyro-audio-badge =
    .label = Hringlaga tákn
nyro-audio-standard =
    .label = Sjálfgefið
nyro-audio-animate = Hreyfa hljóðbylgjuna
nyro-audio-animate-note = Bylgjan hreyfist jafnvel þótt dregið sé úr hreyfingum í Windows.
nyro-window-style = Litir, gluggar og bil
nyro-scheme = Litasamsetning vafrans
nyro-system =
    .label = Kerfi
nyro-light =
    .label = Ljóst
nyro-dark =
    .label = Dökkt
nyro-auto =
    .label = Sjálfvirkt
nyro-raised = Skuggar undir síðunni og virka flipanum
nyro-dots = Þrír litaðir gluggahnappar
nyro-space-background = Bakgrunnur núverandi vinnusvæðis
nyro-pattern = Áferð
nyro-pattern-none =
    .label = Engin
nyro-pattern-grain =
    .label = Korn
nyro-texture = Styrkur áferðar
nyro-opacity = Ógegnsæi bakgrunnslitar
nyro-gap = Bil umhverfis síðuna
nyro-radius = Radíus horna
nyro-web-style = Litir vefsvæða
nyro-layout-type-header = Hliðarspjald og flipar
nyro-layout-type = Vistfangastika og flipar
nyro-layout-type-single = Á hliðarspjaldi
nyro-layout-type-multiple = Vistfang efst
nyro-layout-type-collapsed = Aðeins tákn
nyro-newtab-top = Staðsetja hnapp fyrir nýjan flipa efst þegar hann er sýnilegur
nyro-clear-tabs = Sýna hnapp til að hreinsa flipa
nyro-tab-scroll = Sýna hnapp til að fletta að völdum flipa
nyro-pin-bg = Sýna bakgrunn á bak við tákn eftirlætissíðna
nyro-address = Vistfangastika og skipt sýn
nyro-domain = Sýna aðeins lénið á hliðarspjaldinu
nyro-pane-bars = Nota sérstaka verkfærastiku fyrir hvern reit í skiptri sýn
nyro-full-url = Sýna heil vistföng á þessum verkfærastikum
nyro-tint = Lita verkfærastikur í skiptri sýn
nyro-tint-description = Hver verkfærastika fær lit síðunnar sinnar.
nyro-autohide = Fela verkfærastikur sjálfkrafa
nyro-autohide-bar = Fela efstu verkfærastikuna
nyro-autohide-both = Birta báðar stikurnar samtímis við jaðar gluggans
nyro-autohide-move = Hreyfa hliðarspjaldið
nyro-autohide-motion-note = Gildir um þetta hliðarspjald jafnvel þótt dregið sé úr hreyfingum í Windows.
nyro-autohide-flash = Sýna hliðarspjaldið í smástund þegar skipt er um flipa
nyro-autohide-toast = Tilkynna um nýja flipa í bakgrunni
nyro-backdrop-note = Tiltækt þegar Windows styður gegnsæi í þessum glugga.
nyro-native-error = Ekki tókst að hlaða þennan hluta. Veldu hann aftur til að reyna á ný.
nyro-back = Til baka
nyro-all-results = Leita einnig í stillingum vefsvæða, öryggis og reiknings
nyro-extensions-menu-only = Sýna tákn viðbóta aðeins í viðbótavalmyndinni
nyro-traffic = Sýna nethraða
nyro-traffic-note = ↓ Móttekið og ↑ sent í öllum NYRO-gluggum í Mbit/s. Aðeins mælt þegar kveikt er á þessu.
nyro-sidebar = Hegðun hliðarspjalds
nyro-fixed =
    .label = Alltaf sýnilegt
nyro-overlay =
    .label = Sýna yfir síðunni
nyro-push =
    .label = Ýta síðunni til hliðar
nyro-fixed-note = Fliparnir eru alltaf við hlið síðunnar.
nyro-overlay-note = Við jaðar gluggans opnast fliparnir yfir síðunni.
nyro-push-note = Fliparnir ýta síðunni til hliðar. Efsta verkfærastikan helst kyrr.
nyro-fonts = Letur, textastærð og aðdráttur
nyro-glass = Nota gegnsæi Windows í glugganum
nyro-autohide-bar-note = Tiltækt þegar vistfangastikan er efst.

nyro-routes = Opna tengla á vinnusvæðum
nyro-routes-external = Tenglar úr öðrum forritum
nyro-routes-recent = Síðasta vinnusvæði
nyro-routes-add = Bæta við reglu
nyro-routes-contains = Vistfang inniheldur
nyro-routes-equal = Vistfang er nákvæmlega
nyro-routes-regex = Regluleg segð
nyro-routes-match =
    .aria-label = Skilyrði
nyro-routes-reference =
    .aria-label = Vistfang eða mynstur
nyro-routes-target =
    .aria-label = Áfangavinnusvæði
nyro-routes-save = Vista
nyro-routes-remove = Fjarlægja
nyro-routes-invalid = Reglulega segðin er ógild.

nyro-backup = Flytja stillingar
nyro-backup-local = Vistaðu eða lestu inn stillingar þessa notandasniðs sem staðbundna JSON-skrá.
nyro-backup-excludes = Án vefkaka, lykilorða, ferils og bókamerkja.
nyro-backup-export = Flytja út
nyro-backup-all = Velja alla hópa
nyro-backup-home = Upphafssíður
nyro-backup-width = Breidd hliðarstiku
nyro-backup-review = Farðu yfir breytingar. Flyttu aðeins inn skrár sem þú treystir.
nyro-backup-saved = Stillingar vistaðar.
nyro-backup-error = Flutningur mistókst. Athugaðu skrána og valið.
nyro-backup-skipped = Atriði sem var sleppt ({ $count })
nyro-backup-undo = Afturkalla
nyro-backup-undone = Innflutningur afturkallaður.
nyro-backup-optional = Velja hvert fyrir sig
nyro-backup-delete = Getur eytt vistuðum gögnum þegar þú hættir.
nyro-backup-on = Kveikt
nyro-backup-off = Slökkt
nyro-backup-import-title = Flytja inn stillingar
nyro-backup-export-title = Flytja út stillingar
nyro-backup-incomplete = Ekki tókst að afturkalla allar breytingar. Athugaðu stillingar.
nyro-show-tab-memory = Sýna minnisnotkun þegar bendillinn er yfir flipa
