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

zen-settings-window-language = Γλώσσα του { -brand-short-name }
zen-settings-window-language-note = Η αλλαγή της γλώσσας μπορεί να διευκολύνει την παρακολούθησή σας από ιστοτόπους.
zen-settings-window-language-more =
    .label = Περισσότερες γλώσσες…
zen-settings-window-website-languages = Προτιμώμενες γλώσσες για ιστοτόπους
zen-settings-window-website-languages-button = Επιλογή…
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
nyro-dislikes = Εμφάνιση των «Δεν μου αρέσει» στο YouTube
nyro-dislikes-description = Εκτίμηση από το Return YouTube Dislike. Στέλνει το αναγνωριστικό κάθε βίντεο που ανοίγετε στο returnyoutubedislikeapi.com. Δεν λειτουργεί σε ιδιωτικά παράθυρα.
nyro-preview = Δοκιμαστική έκδοση · Χειροκίνητες ενημερώσεις
nyro-import = Εισαγωγή από το Zen
nyro-preload = Προφόρτωση σελίδων
nyro-preload-description = Να επιτρέπεται η φόρτωση συνδεδεμένου περιεχομένου πριν κάνετε κλικ.
nyro-protection = Εμφάνιση της ασπίδας στη γραμμή διευθύνσεων
nyro-protection-description = Δείτε τους αποκλεισμένους ιχνηλάτες και τις εξαιρέσεις για αυτόν τον ιστότοπο.
nyro-profiles = Προφίλ και εισαγωγή
nyro-local = Τα προφίλ σας
nyro-new-profile = Νέο προφίλ
nyro-current = Ενεργό
nyro-switch = Ορισμός ως προεπιλεγμένο
nyro-profile-details =
    .aria-label = Λεπτομέρειες για το «{ $name }»
    .title = Λεπτομέρειες προφίλ
nyro-rename = Αλλαγή ονόματος
nyro-launch = Άνοιγμα σε νέο παράθυρο
nyro-remove = Διαγραφή…
nyro-folder-profile = Φάκελος προφίλ
nyro-folder-cache = Τοπικός φάκελος
nyro-folder-open = Άνοιγμα
nyro-profile-in-use = Αυτό το προφίλ είναι ήδη ανοιχτό.
nyro-profile-protected = Αυτό το προφίλ απαιτείται ακόμα και δεν μπορεί να διαγραφεί.
nyro-profile-error = Η ενέργεια του προφίλ δεν ολοκληρώθηκε.
nyro-profile-conflict = Η λίστα των προφίλ άλλαξε. Επαναφέρετε το NYRO για να το αναβαθμίσετε.
nyro-restart-group = Επανεκκίνηση
nyro-restart-nyro = Εφαρμόζεται σε όλα τα ανοιχτά παράθυρα
nyro-restart-safe = Χωρίς επεκτάσεις…
nyro-restart = Επανεκκίνηση
nyro-switched = Κλείστε το NYRO πλήρως και ανοίξτε το ξανά για να χρησιμοποιήσετε το «{ $name }».
nyro-source-label = Προφίλ Zen
nyro-standard = Προεπιλεγμένο
nyro-target = Εισαγωγή στο προεπιλεγμένο προφίλ σας στο NYRO
nyro-target-description = Προσθέτει δεδομένα χωρίς να αντικαθιστά τα δικά σας. Τα cookies και οι συνδέσεις παραμένουν διαχωρισμένα.
nyro-data = Επιλογή δεδομένων…
nyro-instructions = Κλείστε το Zen και επιλέξτε τι να μεταφέρετε από το «{ $name }».
nyro-no-source = Δεν βρέθηκε προφίλ Zen. Επιλέξτε έναν φάκελο χειροκίνητα.
nyro-choose = Προβολή…
nyro-bookmarks = Σελιδοδείκτες και φάκελοι
nyro-history = Ιστορικό περιήγησης
nyro-spaces = Χώροι εργασίας, παγωμένες καρτέλες και ανοιχτές καρτέλες του διαδικτύου
nyro-spaces-description = Διαθέσιμες μετά την επανεκκίνηση. Οι διευθύνσεις ιστοσελίδων μπορεί να περιέχουν προσωπικά δεδομένα. Ο περιηγητής μπορεί να φορτώνει αυτές τις σελίδες κατά την εκκίνηση.
nyro-appearance = Χρώματα, υφή, γραμμές εργαλείων και θέση καρτέλας
nyro-excluded = Μένετε συνδεδεμένοι στα λογαριασμούς σας στο NYRO. Τα cookies, τα κωδικούς πρόσβασης, τα δεδομένα φόρμας και η αποθήκευση ιστοσελίδων από το Zen ποτέ δεν εισάγονται.
nyro-passwords = Αποθηκευμένοι κωδικοί πρόσβασης
nyro-passwords-note = Εισαγωγή κωδικών πρόσβασης ξεχωριστά από αρχείο. Οι κωδικοί πρόσβασης σε αρχεία CSV είναι διαβάσιμοι ως απλό κείμενο.
nyro-password-manager = Διαχειριστής κωδικών πρόσβασης
nyro-cancel = Ακύρωση
nyro-start = Εισαγωγή
nyro-confirm = Επιβεβαίωση επιλογής
nyro-summary = Εισαγωγή των επιλεγμένων δεδομένων στο προφίλ σας "{ $target }"; Τα υπάρχοντα στοιχεία θα διατηρηθούν. Οι επιλεγμένες ρυθμίσεις θα αντικαταστήσουν τις αντίστοιχες ρυθμίσεις στο NYRO.
nyro-working = Εισαγωγή δεδομένων…
nyro-done = Η εισαγωγή ολοκληρώθηκε. Κάποιες ρυθμίσεις θα έχουν ισχύ μετά την επανεκκίνηση.
nyro-done-spaces = Η εισαγωγή προετοιμάστηκε. Κλείστε το NYRO και ανοίξτε το ξανά για να δείτε τους χώρους εργασίας και τις καρτέλες σας.
nyro-nothing = Δεν βρέθηκαν νέα στοιχεία ή ισοδύναμες ρυθμίσεις.
nyro-close = Κλείσιμο
nyro-invalid = Επιλέξτε έναν τοπικό φάκελο προφίλ Zen.
nyro-busy = Κλείστε το Zen και άλλα παράθυρα προφίλ και δοκιμάστε ξανά.
nyro-wrong-profile = Ανοίξτε πρώτα το προφίλ προεπιλογής του NYRO σας. Αν το επιλέξατε μόνο τώρα, επανεκκινήστε το NYRO.
nyro-pending = Υπάρχει αναμονή εισαγωγής χώρων εργασίας. Επανεκκινήστε πρώτα το NYRO.
nyro-missing = Το προφίλ λείπει μερικά από τα επιλεγμένα δεδομένα. Αλλάξτε την επιλογή σας.
nyro-failed = Η εισαγωγή δεν ολοκληρώθηκε. Τα ήδη προστεθέντα στοιχεία διατηρούνται. Ελέγξτε τα δικαιώματα πρόσβασης στο φάκελο και το διαθέσιμο χώρο.
nyro-nav-appearance = Εμφάνιση
nyro-nav-advanced = Ελέγχος και απόδοση
nyro-nav-links = Σύνδεσμοι και προκαταβολές
nyro-nav-home = Αρχική σελίδα και νέες καρτέλες
nyro-nav-files = Λήψεις και αρχεία
nyro-nav-privacy = Απόρρητο και ασφάλεια
nyro-nav-passwords = Κωδικοί πρόσβασης και αυτόματη συμπλήρωση
nyro-nav-permissions = Δικαιώματα και δεδομένα ιστοτόπων
nyro-nav-accessibility = Προσβασιμότητα
nyro-nav-sync = Λογαριασμός και συγχρονισμός
nyro-tabs-browsing = Προκαταβολές καρτελών, ομάδες και περιήγηση
nyro-search-details = Προτάσεις διευθύνσεων και γρήγορες συντομεύσεις αναζήτησης
nyro-language-details = Γλώσσα περιηγητή, μεταφράσεις και λεξικά
nyro-hardware-note = Απενεργοποιήστε τις προτεινόμενες ρυθμίσεις απόδοσης για να κάνετε αυτή την αλλαγή.
nyro-memory = Αποδέσμευση αχρησιμοποίητης μνήμης
nyro-memory-description = Αποδεσμεύει μνήμη στο NYRO και στις ανοιχτές καρτέλες. Ενδέχεται να προκύψει μια μικρή παύση.
nyro-memory-release = Αποδέσμευση μνήμης
nyro-memory-running = Αποδέσμευση μνήμης…
nyro-memory-done = Ολοκληρώθηκε. Όλες οι καρτέλες παραμένουν ανοιχτές.
nyro-memory-error = Δεν ήταν δυνατή η αποδέσμευση μνήμης.
nyro-audio-label = Δείκτης ήχου καρτέλας
nyro-audio-note = Κάντε κλικ στο ηχείο για σίγαση της καρτέλας.
nyro-audio-wave =
    .label = Διακριτικό κύμα
nyro-audio-strong =
    .label = Έντονο κύμα
nyro-audio-badge =
    .label = Στρογγυλό εικονίδιο
nyro-audio-standard =
    .label = Προεπιλεγμένο
nyro-audio-animate = Κίνηση κύματος ήχου
nyro-audio-animate-note = Το κύμα κινείται ακόμη και όταν τα εφέ κίνησης των Windows είναι μειωμένα.
nyro-window-style = Χρώματα, παράθυρα και διαστήματα
nyro-scheme = Σχέδιο χρωμάτων περιηγητή
nyro-system =
    .label = Σύστημα
nyro-light =
    .label = Φωτεινό
nyro-dark =
    .label = Σκούρο
nyro-auto =
    .label = Αυτόματα
nyro-raised = Σκιάζοντας την σελίδα και την ενεργή καρτέλα
nyro-dots = Τρία χρωματιστά κουμπιά παραθύρου
nyro-space-background = Φόντο του τρέχοντος χώρου εργασίας
nyro-pattern = Υφή
nyro-pattern-none =
    .label = Κανένα
nyro-pattern-grain =
    .label = Κόκκος
nyro-texture = Εντάση υφής
nyro-opacity = Απώλεια διαφάνειας χρώματος φόντου
nyro-gap = Περιθώριο γύρω από την σελίδα
nyro-radius = Ακτίνα γωνίας
nyro-web-style = Χρώματα ιστοσελίδας
nyro-layout-type-header = Πλαϊνή γραμμή και καρτέλες
nyro-layout-type = Γραμμή διευθύνσεων και καρτέλες
nyro-layout-type-single = Στην πλαϊνή γραμμή
nyro-layout-type-multiple = Διεύθυνση στην κορυφή
nyro-layout-type-collapsed = Μόνο εικονίδια
nyro-newtab-top = Τοποθέτηση του κουμπίου νέας καρτέλας στην κορυφή όταν εμφανίζεται
nyro-clear-tabs = Εμφάνιση του κουμπίου καθαρισμού καρτελών
nyro-tab-scroll = Εμφάνιση του κουμπίου για την πλοήγηση στην επιλεγμένη καρτέλα
nyro-pin-bg = Εμφάνιση φόντου πίσω από τα εικονίδια των αγαπημένων ιστοσελίδων
nyro-address = Γραμμή διευθύνσεων και διαιρεμένη προβολή
nyro-domain = Εμφάνιση μόνο της περιοχής στοίχησης στην πλαϊνή γραμμή
nyro-pane-bars = Χρήση ξεχωριστής γραμμής εργαλείων για κάθε πύλη στην διαιρεμένη προβολή
nyro-full-url = Εμφάνιση πλήρων URL σε αυτές τις γραμμές εργαλείων
nyro-tint = Χρωματισμός γραμμών εργαλείων διαιρεμένης προβολής
nyro-tint-description = Κάθε γραμμή εργαλείων παίρνει το χρώμα της σελίδας της.
nyro-autohide = Αυτόματη απόκρυψη γραμμών εργαλείων
nyro-autohide-bar = Κρύψτε την επάνω γραμμή εργαλείων
nyro-autohide-both = Εμφάνιση και των δύο γραμμών μαζί στην άκρη του παραθύρου
nyro-autohide-move = Αναπαράσταση κίνησης της πλαϊνής γραμμής
nyro-autohide-motion-note = Εφαρμόζεται σε αυτή την πλαϊνή γραμμή ακόμα και όταν οι αναπαραστάσεις κίνησης των Windows μειώνονται.
nyro-autohide-flash = Εμφάνιση της πλαϊνής γραμμής για σύντομο χρονικό διάστημα κατά την αλλαγή καρτελών
nyro-autohide-toast = Ειδοποίηση για νέες καρτέλες φόνου
nyro-backdrop-note = Διαθέσιμο όταν τα Windows υποστηρίζουν διαφάνεια για αυτό το παράθυρο.
nyro-native-error = Αυτό το τμήμα δεν φόρτωθηκε. Επιλέξτε το ξανά για να επαναπροσπαθήσετε.
nyro-back = Πίσω
nyro-all-results = Αναζήτηση στον ιστότοπο, ρυθμίσεις ασφαλείας και λογαριασμού
nyro-extensions-menu-only = Εμφάνιση εικονιδίων επεκτάσεων μόνο στο μενού επεκτάσεων
nyro-traffic = Εμφάνιση ταχύτητας δικτύου
nyro-traffic-note = ↓ Κατέβασμα και ↑ ανάρτηση ταχύτητας σε όλα τα παράθυρα NYRO (Mbit/s). Μετράται μόνο όταν ενεργοποιείται.
nyro-sidebar = Συμπεριφορά πλαϊνής γραμμής
nyro-fixed =
    .label = Πάντα ορατή
nyro-overlay =
    .label = Επικάλυψη σελίδας
nyro-push =
    .label = Μετατόπιση σελίδας
nyro-fixed-note = Οι καρτέλες παραμένουν δίπλα στη σελίδα.
nyro-overlay-note = Στην άκρη του παραθύρου, οι καρτέλες εμφανίζονται πάνω στη σελίδα.
nyro-push-note = Οι καρτέλες μετακινούν τη σελίδα προς το μέρος τους. Η επάνω γραμμή εργαλείων παραμένει σταθερή.
nyro-fonts = Γράμματα, μέγεθος κειμένου και μεγέθυνση
nyro-glass = Χρήση διαφάνειας Windows στο παράθυρο
nyro-autohide-bar-note = Διαθέσιμο με τη γραμμή διευθύνσεων στην κορυφή.

nyro-routes = Άνοιγμα συνδέσεων σε Χώρους εργασίας
nyro-routes-external = Συνδέσεις από άλλα προγράμματα
nyro-routes-recent = Πιο πρόσφατος Χώρος εργασίας
nyro-routes-add = Προσθήκη κανόνα
nyro-routes-contains = Η URL περιέχει
nyro-routes-equal = Η URL ισούται
nyro-routes-regex = Κανονική έκφραση
nyro-routes-match =
    .aria-label = Προϋπόθεση
nyro-routes-reference =
    .aria-label = Διεύθυνση ή πρότυπο
nyro-routes-target =
    .aria-label = Χώρος εργασίας προορισμού
nyro-routes-save = Αποθήκευση
nyro-routes-remove = Αφαίρεση
nyro-routes-invalid = Η κανονική έκφραση είναι μη έγκυρη.

nyro-backup = Μεταφορά ρυθμίσεων
nyro-backup-local = Αποθηκεύστε ή φορτώστε τις ρυθμίσεις του προφίλ σε τοπικό αρχείο JSON.
nyro-backup-excludes = Χωρίς cookies, κωδικούς, ιστορικό και σελιδοδείκτες.
nyro-backup-export = Εξαγωγή
nyro-backup-all = Επιλογή όλων των ομάδων
nyro-backup-home = Αρχικές σελίδες
nyro-backup-width = Πλάτος πλευρικής γραμμής
nyro-backup-review = Ελέγξτε τις αλλαγές. Εισαγάγετε μόνο αξιόπιστα αρχεία.
nyro-backup-saved = Οι ρυθμίσεις αποθηκεύτηκαν.
nyro-backup-error = Αποτυχία μεταφοράς. Ελέγξτε το αρχείο και την επιλογή σας.
nyro-backup-skipped = Καταχωρίσεις που παραλείφθηκαν ({ $count })
nyro-backup-undo = Αναίρεση
nyro-backup-undone = Η εισαγωγή αναιρέθηκε.
nyro-backup-optional = Μεμονωμένη επιλογή
nyro-backup-delete = Ενδέχεται να διαγραφούν αποθηκευμένα δεδομένα κατά την έξοδο.
nyro-backup-on = Ενεργό
nyro-backup-off = Ανενεργό
nyro-backup-import-title = Εισαγωγή ρυθμίσεων
nyro-backup-export-title = Εξαγωγή ρυθμίσεων
nyro-backup-incomplete = Δεν αναιρέθηκαν όλες οι αλλαγές. Ελέγξτε τις ρυθμίσεις.
nyro-show-tab-memory = Εμφάνιση χρήσης μνήμης όταν ο δείκτης βρίσκεται πάνω από καρτέλα
