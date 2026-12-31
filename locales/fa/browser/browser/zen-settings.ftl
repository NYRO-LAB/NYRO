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

zen-settings-window-language = زبان { -brand-short-name }
zen-settings-window-language-note = تغییر زبان ممکن است ردیابی شما را برای وب‌سایت‌ها آسان‌تر کند.
zen-settings-window-language-more =
    .label = زبان‌های بیشتر…
zen-settings-window-website-languages = زبان‌های ترجیحی برای وب‌سایت‌ها
zen-settings-window-website-languages-button = انتخاب…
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
nyro-dislikes = نمایش تعداد نپسندیدن‌ها در YouTube
nyro-dislikes-description = برآورد Return YouTube Dislike. شناسهٔ هر ویدیویی را که باز می‌کنید به returnyoutubedislikeapi.com می‌فرستد. در پنجره‌های خصوصی خاموش است.
nyro-preview = نسخهٔ پیش‌نمایش · به‌روزرسانی دستی
nyro-import = وارد کردن از Zen
nyro-preload = پیش‌بارگذاری صفحه‌ها
nyro-preload-description = اجازه دهید سایت‌ها محتوای مرتبط را قبل از کلیک شما بارگذاری کنند.
nyro-protection = نمایش سپر در نوار نشانی
nyro-protection-description = مشاهده ردیاب‌های مسدود شده و استثناهای این وب‌سایت.
nyro-profiles = نمایه‌ها و وارد کردن
nyro-local = نمایه‌های شما
nyro-new-profile = نمایه جدید
nyro-current = فعال
nyro-switch = تنظیم به پیش‌فرض
nyro-profile-details =
    .aria-label = جزئیات «{ $name }»
    .title = جزئیات نمایه
nyro-rename = تغییر نام
nyro-launch = باز کردن در پنجره جدید
nyro-remove = حذف…
nyro-folder-profile = پوشه نمایه
nyro-folder-cache = پوشه محلی
nyro-folder-open = باز کردن
nyro-profile-in-use = این نمایه قبلاً باز است.
nyro-profile-protected = این نمایه همچنان مورد نیاز است و نمی‌توان آن را حذف کرد.
nyro-profile-error = عملیات نمایه به پایان نرسید.
nyro-profile-conflict = لیست نمایه تغییر کرده است. NYRO را برای به‌روزرسانی مجدد راه‌اندازی کنید.
nyro-restart-group = راه‌اندازی مجدد
nyro-restart-nyro = برای تمام پنجره‌های باز اعمال می‌شود
nyro-restart-safe = بدون افزونه‌ها…
nyro-restart = راه‌اندازی مجدد
nyro-switched = برای استفاده از «{ $name }»، NYRO را کاملاً ببندید و دوباره باز کنید.
nyro-source-label = نمایه Zen
nyro-standard = پیش‌فرض
nyro-target = وارد کردن به نمایه پیش‌فرض NYRO شما
nyro-target-description = اطلاعات را اضافه می‌کند بدون جایگزینی اطلاعات شما. کوکی‌ها و ورودی‌ها جدا باقی می‌مانند.
nyro-data = انتخاب داده‌ها…
nyro-instructions = Zen را ببندید و انتخاب کنید که چه چیزی از «{ $name }» منتقل شود.
nyro-no-source = هیچ نمایه‌ای Zen یافت نشد. پوشه را به صورت دستی انتخاب کنید.
nyro-choose = مرور…
nyro-bookmarks = نشانک‌ها و پوشه‌ها
nyro-history = تاریخچهٔ مرور
nyro-spaces = فضاهای کاری، زبانه‌های قفل‌شده و تب‌های باز وب
nyro-spaces-description = پس از راه‌اندازی مجدد در دسترس است. آدرس‌های وب ممکن است حاوی داده‌های شخصی باشند. مرورگر ممکن است این صفحات را هنگام راه‌اندازی بارگذاری کند.
nyro-appearance = رنگ‌ها، بافت، نوار ابزار و جایگاه زبانه
nyro-excluded = شما در حساب‌های خود در NYRO وارد می‌مانید. کوکی‌ها، رمزهای عبور، داده‌های فرم و ذخیره‌سازی وب‌سایت‌ها از Zen هرگز وارد نمی‌شوند.
nyro-passwords = رمزهای عبور ذخیره‌شده
nyro-passwords-note = رمزهای عبور را از یک فایل به صورت جداگانه وارد کنید. رمزهای عبور در فایل‌های CSV به صورت متن ساده قابل خواندن هستند.
nyro-password-manager = مدیر رمزهای عبور
nyro-cancel = لغو
nyro-start = درون‌ریزی
nyro-confirm = تایید انتخاب
nyro-summary = آیا داده‌های انتخاب‌شده را به نمایه پیش‌فرض خود «{ $target }» وارد می‌کنید؟ ورودی‌های موجود حفظ می‌شوند. تنظیمات انتخاب‌شده تنظیمات متناظر در NYRO را جایگزین می‌کنند.
nyro-working = در حال وارد کردن داده‌ها…
nyro-done = وارد کردن کامل شد. برخی تنظیمات پس از راه‌اندازی مجدد اعمال می‌شوند.
nyro-done-spaces = آماده‌سازی وارد کردن انجام شد. NYRO را ببندید و دوباره باز کنید تا فضاها و زبانه‌های خود را ببینید.
nyro-nothing = هیچ ورودی جدید یا تنظیمات مطابقی یافت نشد.
nyro-close = بستن
nyro-invalid = یک پوشه نمایه Zen محلی را انتخاب کنید.
nyro-busy = Zen و سایر پنجره‌های نمایه را ببندید و دوباره تلاش کنید.
nyro-wrong-profile = ابتدا نمایه پیش‌فرض NYRO خود را باز کنید. اگر اخیراً آن را انتخاب کرده‌اید، NYRO را راه‌اندازی مجدد کنید.
nyro-pending = یک وارد کردن فضای کاری در انتظار است. ابتدا NYRO را راه‌اندازی مجدد کنید.
nyro-missing = نمایه فاقد برخی از داده‌های انتخاب‌شده است. انتخاب خود را تغییر دهید.
nyro-failed = وارد کردن نتوانست تمام شود. ورودی‌هایی که قبلاً اضافه شده‌اند حفظ می‌شوند. مجوزهای پوشه و فضای موجود را بررسی کنید.
nyro-nav-appearance = ظاهر
nyro-nav-advanced = کنترل‌ها و عملکرد
nyro-nav-links = لینک‌ها و پیش‌نمایش
nyro-nav-home = خانه و زبانه‌های جدید
nyro-nav-files = دانلود و فایل‌ها
nyro-nav-privacy = حریم خصوصی و امنیت
nyro-nav-passwords = رمزها و پر کردن خودکار
nyro-nav-permissions = اجازه‌ها و داده‌های سایت
nyro-nav-accessibility = دسترسی‌پذیری
nyro-nav-sync = حساب و همگام‌سازی
nyro-tabs-browsing = پیش‌نمایش زبانه، گروه‌ها و مرور
nyro-search-details = پیشنهاد نشانی و میانبرهای جستجو
nyro-language-details = زبان مرورگر، ترجمه و لغات
nyro-hardware-note = برای تغییر این تنظیمات، از تنظیمات عملکرد پیشنهادی استفاده نکنید.
nyro-memory = آزادسازی حافظهٔ بلااستفاده
nyro-memory-description = حافظهٔ NYRO و زبانه‌های باز را آزاد می‌کند. ممکن است مکث کوتاهی رخ دهد.
nyro-memory-release = آزادسازی حافظه
nyro-memory-running = در حال آزادسازی حافظه…
nyro-memory-done = پایان. تمام زبانه‌ها باز باقی مانده‌اند.
nyro-memory-error = آزادسازی حافظه ممکن نبود.
nyro-audio-label = نشانگر صوتی زبانه
nyro-audio-note = برای خاموش کردن صدای زبانه، روی بلندگو کلیک کنید.
nyro-audio-wave =
    .label = موج ملایم
nyro-audio-strong =
    .label = موج برجسته
nyro-audio-badge =
    .label = آیکون گرد
nyro-audio-standard =
    .label = پیش‌فرض
nyro-audio-animate = انیمیشن موج صوتی
nyro-audio-animate-note = موج حتی با کاهش پویانمایی‌های Windows حرکت می‌کند.
nyro-window-style = رنگ‌ها، پنجره‌ها و فاصله‌ها
nyro-scheme = پالت رنگی مرورگر
nyro-system =
    .label = سیستم
nyro-light =
    .label = روشن
nyro-dark =
    .label = تیره
nyro-auto =
    .label = خودکار
nyro-raised = سایه‌های زیر صفحه و زبانه فعال
nyro-dots = سه دکمهٔ رنگی برای کنترل پنجره
nyro-space-background = پس‌زمینه فضای کاری فعلی
nyro-pattern = بافت
nyro-pattern-none =
    .label = هیچ
nyro-pattern-grain =
    .label = دانه‌دانه
nyro-texture = شدت بافت
nyro-opacity = شفافیت رنگ پس‌زمینه
nyro-gap = حاشیه اطراف صفحه
nyro-radius = پیمانه گوشه
nyro-web-style = رنگ‌های وب‌سایت
nyro-layout-type-header = نوار کناری و زبانه‌ها
nyro-layout-type = نوار نشانی و زبانه‌ها
nyro-layout-type-single = در نوار کناری
nyro-layout-type-multiple = نشانی در بالا
nyro-layout-type-collapsed = فقط آیکون‌ها
nyro-newtab-top = وقتی نمایش داده شد، دکمه زبانه جدید را در بالای صفحه قرار دهید
nyro-clear-tabs = نمایش دکمه پاک کردن زبانه‌ها
nyro-tab-scroll = نمایش دکمه اسکرول به زبانه انتخاب شده
nyro-pin-bg = نمایش پس‌زمینه پشت آیکون‌های وب‌سایت‌های مورد علاقه
nyro-address = نوار نشانی و نمای تقسیم‌بندی شده
nyro-domain = فقط نمایش دامنه در نوار کناری
nyro-pane-bars = استفاده از نوار ابزار جداگانه برای هر پنل در نمای تقسیم‌بندی شده
nyro-full-url = نمایش URLهای کامل در این نوار ابزارها
nyro-tint = رنگ‌آمیزی نوار ابزارهای نمای تقسیم‌بندی شده
nyro-tint-description = هر نوار ابزار رنگ صفحه خود را می‌گیرد.
nyro-autohide = مخفی کردن خودکار نوار ابزارها
nyro-autohide-bar = مخفی کردن نوار ابزار بالایی
nyro-autohide-both = نمایش همزمان هر دو نوار در لبهٔ پنجره
nyro-autohide-move = انیمیشن نوار کناری
nyro-autohide-motion-note = حتی در صورت کاهش پویانمایی‌های Windows برای این نوار کناری اعمال می‌شود.
nyro-autohide-flash = نمایش موقت نوار کناری هنگام تغییر زبانه‌ها
nyro-autohide-toast = اعلان در مورد زبانه‌های پس‌زمینهٔ جدید
nyro-backdrop-note = در صورتی در دسترس است که Windows از شفافیت این پنجره پشتیبانی کند.
nyro-native-error = این بخش بارگذاری نشد. برای تلاش مجدد، آن را دوباره انتخاب کنید.
nyro-back = بازگشت
nyro-all-results = جستجو در وب‌سایت، تنظیمات امنیتی و حساب کاربری
nyro-extensions-menu-only = نمایش آیکون‌های افزونه‌ها تنها در منوی افزونه‌ها
nyro-traffic = نمایش سرعت شبکه
nyro-traffic-note = سرعت دریافت ↓ و ارسال ↑ در همهٔ پنجره‌های NYRO بر حسب Mbit/s. تنها هنگام فعال بودن این گزینه اندازه‌گیری می‌شود.
nyro-sidebar = رفتار نوار کناری
nyro-fixed =
    .label = همیشه نمایان
nyro-overlay =
    .label = روی صفحه
nyro-push =
    .label = کنار زدن صفحه
nyro-fixed-note = زبانه‌ها در کنار صفحه باقی می‌مانند.
nyro-overlay-note = در لبهٔ پنجره، زبانه‌ها روی صفحه ظاهر می‌شوند.
nyro-push-note = زبانه‌ها صفحه را به سمتی حرکت می‌دهند. نوار ابزار بالایی ثابت می‌ماند.
nyro-fonts = فونت‌ها، اندازهٔ متن و زوم
nyro-glass = استفاده از جلوهٔ شفافیت Windows در پنجره
nyro-autohide-bar-note = در دسترس است زمانی که نوار نشانی در بالای پنجره وجود دارد.

nyro-routes = باز کردن لینک‌ها در فضای‌های کاری
nyro-routes-external = لینک‌ها از برنامه‌های دیگر
nyro-routes-recent = آخرین فضای کاری
nyro-routes-add = اضافه کردن قانون
nyro-routes-contains = نشانی شامل
nyro-routes-equal = نشانی برابر است با
nyro-routes-regex = الگوی منظم
nyro-routes-match =
    .aria-label = شرط
nyro-routes-reference =
    .aria-label = نشانی یا الگو
nyro-routes-target =
    .aria-label = فضای کاری مقصد
nyro-routes-save = ذخیره
nyro-routes-remove = حذف
nyro-routes-invalid = الگوی منظم نامعتبر است.

nyro-backup = انتقال تنظیمات
nyro-backup-local = تنظیمات این نمایه را در پروندهٔ محلی JSON ذخیره یا از آن بارگیری کنید.
nyro-backup-excludes = بدون کوکی‌ها، گذرواژه‌ها، تاریخچه و نشانک‌ها.
nyro-backup-export = برون‌ریزی
nyro-backup-all = انتخاب همهٔ گروه‌ها
nyro-backup-home = صفحه‌های خانه
nyro-backup-width = پهنای نوار کناری
nyro-backup-review = تغییرات را بررسی کنید. فقط پرونده‌های قابل اعتماد را درون‌ریزی کنید.
nyro-backup-saved = تنظیمات ذخیره شد.
nyro-backup-error = انتقال انجام نشد. پرونده و انتخاب خود را بررسی کنید.
nyro-backup-skipped = موارد ردشده ({ $count })
nyro-backup-undo = واگردانی
nyro-backup-undone = درون‌ریزی واگردانی شد.
nyro-backup-optional = انتخاب جداگانه
nyro-backup-delete = ممکن است هنگام خروج داده‌های ذخیره‌شده را پاک کند.
nyro-backup-on = روشن
nyro-backup-off = خاموش
nyro-backup-import-title = درون‌ریزی تنظیمات
nyro-backup-export-title = برون‌ریزی تنظیمات
nyro-backup-incomplete = واگردانی برخی تغییرات ممکن نبود. تنظیمات را بررسی کنید.
nyro-show-tab-memory = نمایش مصرف حافظه هنگام بردن نشانگر روی زبانه
