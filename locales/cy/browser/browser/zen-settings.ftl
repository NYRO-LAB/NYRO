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

zen-settings-window-language = Iaith { -brand-short-name }
zen-settings-window-language-note = Gall newid yr iaith ei gwneud yn haws i wefannau eich olrhain.
zen-settings-window-language-more =
    .label = Rhagor o ieithoedd…
zen-settings-window-website-languages = Dewis ieithoedd ar gyfer gwefannau
zen-settings-window-website-languages-button = Dewis…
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
nyro-dislikes = Dangos y nifer nad ydynt yn hoffi ar YouTube
nyro-dislikes-description = Amcangyfrif gan Return YouTube Dislike. Mae’n anfon ID pob fideo a agorwch i returnyoutubedislikeapi.com. Nid yw’n gweithio mewn ffenestri preifat.
nyro-preview = Rhagolwg · Diweddariadau â llaw
nyro-import = Mewnforio o Zen
nyro-preload = Rhaglwytho tudalennau
nyro-preload-description = Caniatáu i wefannau lwytho cynnwys dolenni cyn i chi glicio.
nyro-protection = Dangos y darian yn y bar cyfeiriad
nyro-protection-description = Gweld pa dracwyr sydd wedi’u rhwystro a’r eithriadau ar gyfer y wefan hon.
nyro-profiles = Proffiliau a mewnforio
nyro-local = Eich proffiliau
nyro-new-profile = Proffil newydd
nyro-current = Gweithredol
nyro-switch = Gosod fel rhagosodiad
nyro-profile-details =
    .aria-label = Manylion “{ $name }”
    .title = Manylion y proffil
nyro-rename = Ailenwi
nyro-launch = Agor mewn ffenestr newydd
nyro-remove = Dileu…
nyro-folder-profile = Ffolder y proffil
nyro-folder-cache = Ffolder leol
nyro-folder-open = Agor
nyro-profile-in-use = Mae’r proffil hwn eisoes ar agor.
nyro-profile-protected = Mae angen y proffil hwn o hyd ac nid oes modd ei ddileu.
nyro-profile-error = Methu cwblhau’r weithred ar y proffil.
nyro-profile-conflict = Mae’r rhestr o broffiliau wedi newid. Ailgychwynnwch NYRO i’w hadnewyddu.
nyro-restart-group = Ailgychwyn
nyro-restart-nyro = Yn berthnasol i bob ffenestr sydd ar agor
nyro-restart-safe = Heb estyniadau…
nyro-restart = Ailgychwyn
nyro-switched = Caewch NYRO yn llwyr a’i agor eto i ddefnyddio “{ $name }”.
nyro-source-label = Proffil Zen
nyro-standard = Rhagosodedig
nyro-target = Mewnforio i’ch proffil NYRO rhagosodedig
nyro-target-description = Mae hyn yn ychwanegu at eich data. Mae cwcis a manylion mewngofnodi yn aros ar wahân.
nyro-data = Dewis data…
nyro-instructions = Caewch Zen a dewiswch beth i’w fewnforio o “{ $name }”.
nyro-no-source = Heb ganfod proffil Zen. Dewiswch ffolder â llaw.
nyro-choose = Pori…
nyro-bookmarks = Nodau tudalen a ffolderi
nyro-history = Hanes pori
nyro-spaces = Gweithfannau, tabiau wedi’u pinio a thabiau gwe agored
nyro-spaces-description = Ar gael ar ôl ailgychwyn. Gall cyfeiriadau gwe gynnwys manylion personol a gall y tudalennau lwytho wrth gychwyn.
nyro-appearance = Lliwiau, graen, bariau offer a lleoliad tabiau
nyro-excluded = Byddwch yn aros wedi mewngofnodi yn NYRO. Nid yw’r mewnforio hwn byth yn cynnwys cwcis, cyfrineiriau, data ffurflenni na storfa gwefannau Zen.
nyro-passwords = Cyfrineiriau wedi’u cadw
nyro-passwords-note = Mewnforiwch nhw ar wahân o ffeil. Mae cyfrineiriau mewn ffeiliau CSV ar ffurf testun plaen.
nyro-password-manager = Rheolwr cyfrineiriau
nyro-cancel = Diddymu
nyro-start = Mewnforio
nyro-confirm = Cadarnhau’r dewis
nyro-summary = Mewnforio’r dewis hwn i’ch proffil rhagosodedig “{ $target }”? Bydd y cofnodion presennol yn aros. Bydd y gosodiadau a ddewiswyd yn disodli’r gwerthoedd cyfatebol yn NYRO.
nyro-working = Wrthi’n mewnforio data…
nyro-done = Wedi gorffen mewnforio. Bydd rhai gosodiadau’n dod i rym ar ôl ailgychwyn.
nyro-done-spaces = Yn barod i fewnforio. Caewch NYRO a’i agor eto i weld eich gweithfannau a’ch tabiau.
nyro-nothing = Heb ganfod cofnodion newydd na gosodiadau cyfatebol.
nyro-close = Cau
nyro-invalid = Dewiswch ffolder proffil Zen ar y cyfrifiadur hwn.
nyro-busy = Caewch Zen a ffenestri proffiliau eraill a rhoi cynnig arall arni.
nyro-wrong-profile = Agorwch eich proffil NYRO rhagosodedig yn gyntaf. Os ydych newydd ei ddewis, ailgychwynnwch NYRO.
nyro-pending = Mae gweithfannau’n aros i gael eu mewnforio. Ailgychwynnwch NYRO yn gyntaf.
nyro-missing = Mae peth o’r data a ddewiswyd ar goll o’r proffil. Newidiwch eich dewis.
nyro-failed = Methu gorffen mewnforio. Bydd y cofnodion a ychwanegwyd eisoes yn aros. Gwiriwch ganiatâd y ffolder a faint o le sydd ar gael.
nyro-nav-appearance = Golwg
nyro-nav-advanced = Rheolyddion a pherfformiad
nyro-nav-links = Dolenni a rhagolygon
nyro-nav-home = Cartref a thabiau newydd
nyro-nav-files = Llwythi i lawr a ffeiliau
nyro-nav-privacy = Preifatrwydd a diogelwch
nyro-nav-passwords = Cyfrineiriau ac awtolenwi
nyro-nav-permissions = Caniatadau a data gwefannau
nyro-nav-accessibility = Hygyrchedd
nyro-nav-sync = Cyfrif a chydweddu
nyro-tabs-browsing = Rhagolygon tabiau, grwpiau a phori
nyro-search-details = Awgrymiadau cyfeiriadau a llwybrau byr chwilio
nyro-language-details = Iaith y porwr, cyfieithiadau a geiriaduron
nyro-hardware-note = Diffoddwch y gosodiadau perfformiad a argymhellir i newid hyn.
nyro-memory = Rhyddhau cof nas defnyddir
nyro-memory-description = Clirio cof yn NYRO a’r tabiau agored. Gall hyn achosi saib byr.
nyro-memory-release = Rhyddhau cof
nyro-memory-running = Wrthi’n rhyddhau cof…
nyro-memory-done = Wedi gorffen. Mae pob tab yn dal ar agor.
nyro-memory-error = Methu rhyddhau cof.
nyro-audio-label = Dangosydd sain tabiau
nyro-audio-note = Cliciwch y seinydd i dewi’r tab.
nyro-audio-wave =
    .label = Ton gynnil
nyro-audio-strong =
    .label = Ton amlwg
nyro-audio-badge =
    .label = Eicon crwn
nyro-audio-standard =
    .label = Rhagosodedig
nyro-audio-animate = Animeiddio’r don sain
nyro-audio-animate-note = Bydd y don yn symud hyd yn oed os bydd llai o animeiddiadau yn Windows.
nyro-window-style = Lliwiau, ffenestri a bylchau
nyro-scheme = Cynllun lliwiau’r porwr
nyro-system =
    .label = System
nyro-light =
    .label = Golau
nyro-dark =
    .label = Tywyll
nyro-auto =
    .label = Awtomatig
nyro-raised = Cysgodion o dan y dudalen a’r tab gweithredol
nyro-dots = Tri botwm lliw i reoli’r ffenestr
nyro-space-background = Cefndir y weithfan bresennol
nyro-pattern = Gwead
nyro-pattern-none =
    .label = Dim
nyro-pattern-grain =
    .label = Graen
nyro-texture = Cryfder y gwead
nyro-opacity = Didreiddedd lliw’r cefndir
nyro-gap = Bwlch o amgylch y dudalen
nyro-radius = Radiws y corneli
nyro-web-style = Lliwiau gwefannau
nyro-layout-type-header = Bar ochr a thabiau
nyro-layout-type = Bar cyfeiriad a thabiau
nyro-layout-type-single = Yn y bar ochr
nyro-layout-type-multiple = Cyfeiriad ar y brig
nyro-layout-type-collapsed = Eiconau yn unig
nyro-newtab-top = Rhoi’r botwm tab newydd ar y brig pan fydd yn weladwy
nyro-clear-tabs = Dangos y botwm clirio tabiau
nyro-tab-scroll = Dangos y botwm i sgrolio at y tab a ddewiswyd
nyro-pin-bg = Dangos cefndir y tu ôl i eiconau ffefrynnau
nyro-address = Bar cyfeiriad a golwg hollt
nyro-domain = Dangos y parth yn unig yn y bar ochr
nyro-pane-bars = Rhoi bar offer ei hun i bob cwarel yn y golwg hollt
nyro-full-url = Dangos URLau llawn yn y bariau offer hyn
nyro-tint = Lliwio bariau offer y golwg hollt
nyro-tint-description = Mae pob bar offer yn defnyddio lliw ei dudalen.
nyro-autohide = Cuddio bariau offer yn awtomatig
nyro-autohide-bar = Cuddio’r bar offer uchaf
nyro-autohide-both = Dangos y ddau far gyda’i gilydd wrth ymyl y ffenestr
nyro-autohide-move = Animeiddio’r bar ochr
nyro-autohide-motion-note = Yn berthnasol i’r bar ochr hwn hyd yn oed os bydd llai o animeiddiadau yn Windows.
nyro-autohide-flash = Dangos y bar ochr am ennyd wrth newid tab
nyro-autohide-toast = Hysbysu am dabiau cefndir newydd
nyro-backdrop-note = Ar gael pan fydd Windows yn cefnogi tryloywder ar gyfer y ffenestr hon.
nyro-native-error = Methu llwytho’r adran hon. Dewiswch hi eto i roi cynnig arall arni.
nyro-back = Nôl
nyro-all-results = Chwilio yng ngosodiadau gwefannau, diogelwch a chyfrifon hefyd
nyro-extensions-menu-only = Dangos eiconau estyniadau yn y ddewislen estyniadau yn unig
nyro-traffic = Dangos cyflymder y rhwydwaith
nyro-traffic-note = ↓ Derbyn ac ↑ anfon ym mhob ffenestr NYRO mewn Mbit/s. Dim ond pan fydd hyn ymlaen y mesurir y cyflymder.
nyro-sidebar = Ymddygiad y bar ochr
nyro-fixed =
    .label = Bob amser yn weladwy
nyro-overlay =
    .label = Dangos dros y dudalen
nyro-push =
    .label = Symud y dudalen i’r ochr
nyro-fixed-note = Mae’r tabiau’n aros wrth ochr y dudalen.
nyro-overlay-note = Wrth ymyl y ffenestr, mae’r tabiau’n agor dros y dudalen.
nyro-push-note = Mae’r tabiau’n gwthio’r dudalen i’r ochr. Mae’r bar offer uchaf yn aros yn ei le.
nyro-fonts = Ffontiau, maint y testun a chwyddo
nyro-glass = Defnyddio tryloywder Windows yn y ffenestr
nyro-autohide-bar-note = Ar gael gyda’r bar cyfeiriad ar y brig.

nyro-routes = Agor dolenni mewn gweithfannau
nyro-routes-external = Dolenni o apiau eraill
nyro-routes-recent = Y weithfan ddiweddaraf
nyro-routes-add = Ychwanegu rheol
nyro-routes-contains = Mae’r URL yn cynnwys
nyro-routes-equal = Mae’r URL yn cyfateb yn union i
nyro-routes-regex = Mynegiad rheolaidd
nyro-routes-match =
    .aria-label = Amod
nyro-routes-reference =
    .aria-label = Cyfeiriad neu batrwm
nyro-routes-target =
    .aria-label = Gweithfan darged
nyro-routes-save = Cadw
nyro-routes-remove = Tynnu
nyro-routes-invalid = Mae’r mynegiad rheolaidd yn annilys.

nyro-backup = Trosglwyddo gosodiadau
nyro-backup-local = Cadw neu lwytho gosodiadau’r proffil hwn fel ffeil JSON leol.
nyro-backup-excludes = Heb gwcis, cyfrineiriau, hanes na nodau tudalen.
nyro-backup-export = Allforio
nyro-backup-all = Dewis pob grŵp
nyro-backup-home = Tudalennau cartref
nyro-backup-width = Lled y bar ochr
nyro-backup-review = Adolygwch y newidiadau. Mewnforiwch ffeiliau rydych chi’n ymddiried ynddynt yn unig.
nyro-backup-saved = Gosodiadau wedi’u cadw.
nyro-backup-error = Methodd y trosglwyddo. Gwiriwch y ffeil a’ch dewis.
nyro-backup-skipped = Cofnodion wedi’u hepgor ({ $count })
nyro-backup-undo = Dadwneud
nyro-backup-undone = Mewnforio wedi’i ddadwneud.
nyro-backup-optional = Dewis ar wahân
nyro-backup-delete = Gall ddileu data wedi’i gadw wrth gau.
nyro-backup-on = Ymlaen
nyro-backup-off = I ffwrdd
nyro-backup-import-title = Mewnforio gosodiadau
nyro-backup-export-title = Allforio gosodiadau
nyro-backup-incomplete = Doedd dim modd dadwneud rhai newidiadau. Gwiriwch eich gosodiadau.
nyro-show-tab-memory = Dangos defnydd cof wrth hofran dros dab
