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

zen-settings-window-language = { -brand-short-name } language
zen-settings-window-language-note = Changing it could make it easier for websites to track you.
zen-settings-window-language-more = 
    .label = More Languages…
zen-settings-window-website-languages = Preferred languages for websites
zen-settings-window-website-languages-button = Choose…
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
nyro-dislikes = Show dislikes on YouTube
nyro-dislikes-description = Estimated by Return YouTube Dislike. Sends the ID of each video you open to returnyoutubedislikeapi.com. Off in private windows.
nyro-preview = Preview · Manual updates
nyro-import = Import from Zen
nyro-preload = Preload pages
nyro-preload-description = Allow sites to load linked content before you click.
nyro-protection = Show the shield in the address bar
nyro-protection-description = See blocked trackers and exceptions for the current site.
nyro-profiles = Profiles & Import
nyro-local = Your profiles
nyro-new-profile = New profile
nyro-current = Active
nyro-switch = Set as default
nyro-profile-details =
    .aria-label = Details for “{ $name }”
    .title = Profile details
nyro-rename = Rename
nyro-launch = Open in a new window
nyro-remove = Delete…
nyro-folder-profile = Profile folder
nyro-folder-cache = Local folder
nyro-folder-open = Open
nyro-profile-in-use = This profile is already open.
nyro-profile-protected = This profile is still needed and cannot be deleted.
nyro-profile-error = The profile action could not be completed.
nyro-profile-conflict = The profile list has changed. Restart NYRO to refresh it.
nyro-restart-group = Restart
nyro-restart-nyro = Applies to all open windows
nyro-restart-safe = Without extensions…
nyro-restart = Restart
nyro-switched = Quit NYRO completely and open it again to use “{ $name }”.
nyro-source-label = Zen profile
nyro-standard = Default
nyro-target = Import into your default NYRO profile
nyro-target-description = Adds to your data. Cookies and sign-ins stay separate.
nyro-data = Choose data…
nyro-instructions = Close Zen and choose what to bring over from “{ $name }”.
nyro-no-source = No Zen profile found. Choose a folder manually.
nyro-choose = Browse…
nyro-bookmarks = Bookmarks and folders
nyro-history = Browsing history
nyro-spaces = Spaces, pins and open web tabs
nyro-spaces-description = Available after restarting. Web addresses can contain personal details and may load at startup.
nyro-appearance = Colours, grain, toolbars and tab position
nyro-excluded = Your NYRO sign-ins stay in place. This import always excludes Zen cookies, passwords, form data and website storage.
nyro-passwords = Saved passwords
nyro-passwords-note = Import separately from a file. CSV files contain plain-text passwords.
nyro-password-manager = Password manager
nyro-cancel = Cancel
nyro-start = Import
nyro-confirm = Confirm selection
nyro-summary = Import this selection into your default profile “{ $target }”? Existing entries are kept. Selected settings replace the corresponding NYRO values.
nyro-working = Importing data…
nyro-done = Import complete. Some settings take effect after restarting.
nyro-done-spaces = Import prepared. Quit NYRO and open it again to see your spaces and tabs.
nyro-nothing = No new entries or matching settings found.
nyro-close = Close
nyro-invalid = Select a local Zen profile folder.
nyro-busy = Close Zen and other profile windows and try again.
nyro-wrong-profile = Open your default NYRO profile first. If you just selected it, restart NYRO.
nyro-pending = A spaces import is pending. Restart NYRO first.
nyro-missing = The profile lacks some of the selected data. Change your selection.
nyro-failed = Import could not finish. Entries already added are kept. Check folder permissions and available space.
nyro-nav-appearance = Appearance
nyro-nav-advanced = Controls & performance
nyro-nav-links = Links & previews
nyro-nav-home = Home & new tabs
nyro-nav-files = Downloads & files
nyro-nav-privacy = Privacy & security
nyro-nav-passwords = Passwords & autofill
nyro-nav-permissions = Permissions & site data
nyro-nav-accessibility = Accessibility
nyro-nav-sync = Account & sync
nyro-tabs-browsing = Tab previews, groups and browsing
nyro-search-details = Address suggestions and search shortcuts
nyro-language-details = Browser language, translations and dictionaries
nyro-hardware-note = Turn off recommended performance settings to change this.
nyro-memory = Release unused memory
nyro-memory-description = Clean up memory in NYRO and open tabs. This can cause a brief pause.
nyro-memory-release = Free memory
nyro-memory-running = Releasing memory…
nyro-memory-done = Finished. All tabs remain open.
nyro-memory-error = Could not release memory.
nyro-audio-label = Tab audio indicator
nyro-audio-note = Click the speaker to mute the tab.
nyro-audio-wave =
    .label = Subtle wave
nyro-audio-strong =
    .label = Bold wave
nyro-audio-badge =
    .label = Round icon
nyro-audio-standard =
    .label = Default
nyro-audio-animate = Animate audio wave
nyro-audio-animate-note = The wave moves even when Windows animations are reduced.
nyro-window-style = Colours, windows and spacing
nyro-scheme = Browser colour scheme
nyro-system =
    .label = System
nyro-light =
    .label = Light
nyro-dark =
    .label = Dark
nyro-auto =
    .label = Automatic
nyro-raised = Shadows beneath the page and active tab
nyro-dots = Three coloured window buttons
nyro-space-background = Current workspace background
nyro-pattern = Texture
nyro-pattern-none =
    .label = None
nyro-pattern-grain =
    .label = Grain
nyro-texture = Texture strength
nyro-opacity = Background colour opacity
nyro-gap = Space around the page
nyro-radius = Corner radius
nyro-web-style = Website colours
nyro-layout-type-header = Sidebar and tabs
nyro-layout-type = Address bar and tabs
nyro-layout-type-single = In sidebar
nyro-layout-type-multiple = Address on top
nyro-layout-type-collapsed = Icons only
nyro-newtab-top = Place the new tab button at the top when shown
nyro-clear-tabs = Show the clear tabs button
nyro-tab-scroll = Show the scroll to selected tab button
nyro-pin-bg = Show a background behind favourite icons
nyro-address = Address bar and split view
nyro-domain = Only show the domain in the sidebar
nyro-pane-bars = Give each split pane its own toolbar
nyro-full-url = Show full URLs in these toolbars
nyro-tint = Tint split view toolbars
nyro-tint-description = Each toolbar uses the colour of its page.
nyro-autohide = Automatically hide toolbars
nyro-autohide-bar = Hide top toolbar
nyro-autohide-both = Reveal both bars together at the window edge
nyro-autohide-move = Animate sidebar
nyro-autohide-motion-note = Applies to this sidebar even when Windows animations are reduced.
nyro-autohide-flash = Briefly show sidebar when switching tabs
nyro-autohide-toast = Notify about new background tabs
nyro-backdrop-note = Available when Windows supports transparency for this window.
nyro-native-error = This section could not be loaded. Select it again to retry.
nyro-back = Back
nyro-all-results = Search website, security and account settings too
nyro-extensions-menu-only = Show extension icons only in the extensions menu
nyro-traffic = Show network speed
nyro-traffic-note = ↓ Received and ↑ sent across NYRO windows in Mbps. Measured only while enabled.
nyro-sidebar = Sidebar behaviour
nyro-fixed =
    .label = Always visible
nyro-overlay =
    .label = Overlay page
nyro-push =
    .label = Push page
nyro-fixed-note = Tabs stay next to the page.
nyro-overlay-note = At the edge, tabs open over the page.
nyro-push-note = Tabs push the page aside. The top toolbar stays in place.
nyro-fonts = Fonts, text size and zoom
nyro-glass = Use Windows transparency in the window
nyro-autohide-bar-note = Available with the address bar at the top.

nyro-routes = Open links in Spaces
nyro-routes-external = Links from other apps
nyro-routes-recent = Most recent Space
nyro-routes-add = Add rule
nyro-routes-contains = URL contains
nyro-routes-equal = URL equals
nyro-routes-regex = Regular expression
nyro-routes-match =
    .aria-label = Condition
nyro-routes-reference =
    .aria-label = Address or pattern
nyro-routes-target =
    .aria-label = Destination Space
nyro-routes-save = Save
nyro-routes-remove = Remove
nyro-routes-invalid = The regular expression is invalid.

nyro-backup = Transfer settings
nyro-backup-local = Save or load this profile’s settings as a local JSON file.
nyro-backup-excludes = Excludes cookies, passwords, history and bookmarks.
nyro-backup-export = Export
nyro-backup-all = Select all groups
nyro-backup-home = Home pages
nyro-backup-width = Sidebar width
nyro-backup-review = Review the changes. Only import files you trust.
nyro-backup-saved = Settings saved.
nyro-backup-error = Transfer failed. Check the file and your selection.
nyro-backup-skipped = Skipped entries ({ $count })
nyro-backup-undo = Undo
nyro-backup-undone = Import undone.
nyro-backup-optional = Select individually
nyro-backup-delete = May delete saved data when you quit.
nyro-backup-on = On
nyro-backup-off = Off
nyro-backup-import-title = Import settings
nyro-backup-export-title = Export settings
nyro-backup-incomplete = Some changes could not be undone. Review your settings.
nyro-show-tab-memory = Show memory usage when hovering over a tab
