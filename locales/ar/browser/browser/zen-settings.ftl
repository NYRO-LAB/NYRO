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

zen-settings-window-language = لغة { -brand-short-name }
zen-settings-window-language-note = قد يؤدي تغيير اللغة إلى تسهيل تتبّع المواقع لنشاطك.
zen-settings-window-language-more =
    .label = لغات أخرى…
zen-settings-window-website-languages = اللغات المفضلة للمواقع
zen-settings-window-website-languages-button = اختر…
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
nyro-dislikes = إظهار عدد عدم الإعجاب على YouTube
nyro-dislikes-description = تقدير من Return YouTube Dislike. يرسل معرّف كل فيديو تفتحه إلى returnyoutubedislikeapi.com. لا يعمل في النوافذ الخاصة.
nyro-preview = نسخة تجريبية · تحديثات يدوية
nyro-import = استيراد من Zen
nyro-preload = تحميل الصفحات مسبقاً
nyro-preload-description = السماح للمواقع بتحميل المحتوى المرتبط قبل النقر عليها.
nyro-protection = إظهار الدرع في شريط العنوان
nyro-protection-description = عرض المتعقبين الذين تم حظرهم والاستثناءات الخاصة بهذا الموقع.
nyro-profiles = الملفات الشخصية و الاستيراد
nyro-local = ملفاتك الشخصية
nyro-new-profile = ملف شخصي جديد
nyro-current = نشط
nyro-switch = إعداده كافتراضي
nyro-profile-details =
    .aria-label = تفاصيل لـ "{ $name }"
    .title = تفاصيل الملف الشخصي
nyro-rename = تغيير الاسم
nyro-launch = فتح في نافذة جديدة
nyro-remove = حذف…
nyro-folder-profile = مجلد الملف الشخصي
nyro-folder-cache = مجلد محلي
nyro-folder-open = فتح
nyro-profile-in-use = هذا الملف الشخصي مفتوح بالفعل.
nyro-profile-protected = هذا الملف الشخصي لا يزال مطلوباً ولا يمكن حذفه.
nyro-profile-error = لم يتم إكمال إجراء الملف الشخصي.
nyro-profile-conflict = تغيرت قائمة الملفات الشخصية. أعد تشغيل NYRO لتحديثها.
nyro-restart-group = إعادة التشغيل
nyro-restart-nyro = ينطبق على جميع النوافذ المفتوحة
nyro-restart-safe = بدون الإضافات…
nyro-restart = إعادة التشغيل
nyro-switched = انتهج NYRO بالكامل وافتحه مرة أخرى لاستخدام "{ $name }".
nyro-source-label = ملف شخصي Zen
nyro-standard = افتراضي
nyro-target = استيراد بياناتك إلى ملفك الشخصي الافتراضي لـ NYRO
nyro-target-description = تضيف البيانات دون استبدال بياناتك. تظل ملفات تعريف الارتباط وتسجيل الدخول منفصلة.
nyro-data = اختر البيانات…
nyro-instructions = غلق Zen واختر ما تريد نقله من "{ $name }".
nyro-no-source = لم يتم العثور على ملف شخصي Zen. اختر مجلداً يدوياً.
nyro-choose = تصفح…
nyro-bookmarks = العلامات والمجلدات
nyro-history = تأريخ التصفح
nyro-spaces = مساحات العمل والألسنة المثبتة وألسنة الويب المفتوحة
nyro-spaces-description = متاحة بعد إعادة التشغيل. قد تحتوي عناوين الويب على بيانات شخصية. قد يقوم المتصفح بتحميل هذه الصفحات عند بدء التشغيل.
nyro-appearance = الألوان والتحبّب وأشرطة الأدوات وموضع الألسنة
nyro-excluded = تظل متصلًا بحساباتك في NYRO. لا يتم استيراد ملفات تعريف الارتباط، كلمات المرور، بيانات النماذج، وتخزين المواقع من Zen أبدًا.
nyro-passwords = كلمات المرور المحفوظة
nyro-passwords-note = استيراد كلمات المرور بشكل منفصل من ملف. يمكن قراءة كلمات المرور في ملفات CSV كنص عادي.
nyro-password-manager = مدير كلمات المرور
nyro-cancel = إلغاء
nyro-start = استيراد
nyro-confirm = تأكيد الاختيار
nyro-summary = هل تريد استيراد البيانات المحددة إلى ملفك الشخصي الافتراضي "{ $target }"؟ سيتم الاحتفاظ بالدخول الموجود. سيتم استبدال الإعدادات المحددة بالإعدادات المقابلة في NYRO.
nyro-working = جاري استيراد البيانات…
nyro-done = اكتمل الاستيراد. بعض الإعدادات تصبح سارية المفعول بعد إعادة التشغيل.
nyro-done-spaces = أصبح الاستيراد جاهزًا. أغلق NYRO وافتحه مجددًا لعرض مساحات العمل والألسنة.
nyro-nothing = لم يتم العثور على إدخال جديد أو إعدادات مطابقة.
nyro-close = إغلاق
nyro-invalid = اختر مجلد ملف تعريف Zen المحلي.
nyro-busy = أغلق Zen والنوافذ الأخرى للملفات وقم مرة أخرى.
nyro-wrong-profile = افتح ملفك الشخصي الافتراضي لـ NYRO أولاً. إذا اخترته فقط، أعد تشغيل NYRO.
nyro-pending = يوجد استيراد مساحات قيد الانتظار. قم بإعادة تشغيل NYRO أولاً.
nyro-missing = يفتقر الملف الشخصي إلى بعض البيانات المحددة. قم بتغيير اختيارك.
nyro-failed = لم يكتمل الاستيراد. تم الاحتفاظ بالدخول المضاف مسبقًا. تحقق من صلاحيات المجلد والمساحة المتاحة.
nyro-nav-appearance = المظهر
nyro-nav-advanced = التحكم والأداء
nyro-nav-links = روابط ومعاينة
nyro-nav-home = الصفحة الرئيسية والألسنة الجديدة
nyro-nav-files = التنزيلات والملفات
nyro-nav-privacy = الخصوصية والأمان
nyro-nav-passwords = كلمات المرور والملء التلقائي
nyro-nav-permissions = الأذونات وبيانات الموقع
nyro-nav-accessibility = إمكانية الوصول
nyro-nav-sync = الحساب والمزامنة
nyro-tabs-browsing = معاينات الألسنة والمجموعات والتصفح
nyro-search-details = اقتراحات العنوان وإختصارات البحث
nyro-language-details = لغة المتصفح، الترجمات والقواميس
nyro-hardware-note = إيقاف إعدادات الأداء المقترحة لتغيير هذا الإعداد.
nyro-memory = تحرير الذاكرة غير المستخدمة
nyro-memory-description = يحرّر الذاكرة في NYRO والألسنة المفتوحة. قد يتسبب ذلك في توقّف قصير.
nyro-memory-release = تحرير الذاكرة
nyro-memory-running = جارٍ تحرير الذاكرة…
nyro-memory-done = تم. تبقى جميع الألسنة مفتوحة.
nyro-memory-error = تعذّر تحرير الذاكرة.
nyro-audio-label = مؤشر صوت اللسان
nyro-audio-note = انقر على مكبّر الصوت لكتم صوت اللسان.
nyro-audio-wave =
    .label = موجة خفيفة
nyro-audio-strong =
    .label = موجة بارزة
nyro-audio-badge =
    .label = أيقونة دائرية
nyro-audio-standard =
    .label = افتراضي
nyro-audio-animate = تحريك موجة الصوت
nyro-audio-animate-note = تتحرك الموجة حتى عند تقليل الحركة في Windows.
nyro-window-style = الألوان والنوافذ والمسافات
nyro-scheme = مخطط ألوان المتصفح
nyro-system =
    .label = النظام
nyro-light =
    .label = فاتح
nyro-dark =
    .label = داكن
nyro-auto =
    .label = تلقائي
nyro-raised = ظلال أسفل الصفحة والسان النشط
nyro-dots = ثلاثة أزرار ملوّنة للتحكم بالنافذة
nyro-space-background = خلفية المساحة الحالية
nyro-pattern = الملمس
nyro-pattern-none =
    .label = لا شيء
nyro-pattern-grain =
    .label = تحبّب
nyro-texture = شدة الملمس
nyro-opacity = شفافية لون الخلفية
nyro-gap = هامش حول الصفحة
nyro-radius = نصف قطر الزاوية
nyro-web-style = ألوان الموقع
nyro-layout-type-header = الشريط الجانبي والألسنة
nyro-layout-type = شريط العنوان والألسنة
nyro-layout-type-single = في الشريط الجانبي
nyro-layout-type-multiple = العنوان في الأعلى
nyro-layout-type-collapsed = الأيقونات فقط
nyro-newtab-top = وضع زر اللسان الجديد في الأعلى عند ظهوره
nyro-clear-tabs = إظهار زر تنظيف الألسنة
nyro-tab-scroll = إظهار زر التمرير إلى اللسان المحدد
nyro-pin-bg = إظهار خلفية خلف أيقونات المواقع المفضلة
nyro-address = شريط العنوان والعرض المنقسم
nyro-domain = إظهار الدومين فقط في الشريط الجانبي
nyro-pane-bars = استخدام شريط أدوات منفصل لكل قسم في العرض المنقسم
nyro-full-url = إظهار عناوين URL كاملة في هذه الشرائط
nyro-tint = تلوين شرائط العرض المنقسمة
nyro-tint-description = يتخذ كل شريط أدوات لون صفحته.
nyro-autohide = إخفاء الشرائط تلقائياً
nyro-autohide-bar = إخفاء شريط الأدوات العلوي
nyro-autohide-both = إظهار الشريطين معًا عند حافة النافذة
nyro-autohide-move = تحريك الشريط الجانبي
nyro-autohide-motion-note = ينطبق هذا على الشريط الجانبي حتى عند تقليل تحريك Windows.
nyro-autohide-flash = إظهار الشريط الجانبي لفترة وجيزة عند تبديل الألسنة
nyro-autohide-toast = الإشعار بالألسنة الجديدة في الخلفية
nyro-backdrop-note = متوفر عندما يدعم Windows الشفافية لهذه النافذة.
nyro-native-error = لم يتم تحميل هذا القسم. اخترته مرة أخرى لإعادة المحاولة.
nyro-back = رجوع
nyro-all-results = ابحث في الموقع وإعدادات الأمان والحساب أيضًا
nyro-extensions-menu-only = إظهار أيقونات الإضافات فقط في قائمة الإضافات
nyro-traffic = إظهار سرعة الشبكة
nyro-traffic-note = سرعة التنزيل ↓ والرفع ↑ في جميع نوافذ NYRO بوحدة Mbit/s. تُقاس فقط عند تفعيل هذا الخيار.
nyro-sidebar = سلوك الشريط الجانبي
nyro-fixed =
    .label = ظاهر دائمًا
nyro-overlay =
    .label = العرض فوق الصفحة
nyro-push =
    .label = إزاحة الصفحة
nyro-fixed-note = تبقى الألسنة بجانب الصفحة.
nyro-overlay-note = عند حافة النافذة تظهر الألسنة فوق الصفحة.
nyro-push-note = تدفع الألسنة الصفحة جانبًا. يظل شريط الأدوات العلوي ثابتًا.
nyro-fonts = الخطوط، حجم النص، والتكبير
nyro-glass = استخدام شفافية Windows في النافذة
nyro-autohide-bar-note = متوفر مع شريط العنوان في الأعلى.

nyro-routes = فتح الروابط في المساحات
nyro-routes-external = الروابط من تطبيقات أخرى
nyro-routes-recent = آخر مساحة
nyro-routes-add = إضافة قاعدة
nyro-routes-contains = يحتوي على عنوان
nyro-routes-equal = يساوي العنوان
nyro-routes-regex = تعبير نمطي
nyro-routes-match =
    .aria-label = شرط
nyro-routes-reference =
    .aria-label = عنوان أو نمط
nyro-routes-target =
    .aria-label = مساحة العمل المستهدفة
nyro-routes-save = حفظ
nyro-routes-remove = إزالة
nyro-routes-invalid = التعبير النمطي غير صالح.

nyro-backup = نقل الإعدادات
nyro-backup-local = احفظ إعدادات هذا الملف الشخصي في ملف JSON محلي أو حمّلها منه.
nyro-backup-excludes = لا يشمل ملفات تعريف الارتباط أو كلمات المرور أو السجل أو العلامات.
nyro-backup-export = تصدير
nyro-backup-all = تحديد كل المجموعات
nyro-backup-home = الصفحات الرئيسية
nyro-backup-width = عرض الشريط الجانبي
nyro-backup-review = راجع التغييرات. استورد الملفات الموثوقة فقط.
nyro-backup-saved = حُفظت الإعدادات.
nyro-backup-error = تعذّر النقل. تحقّق من الملف واختياراتك.
nyro-backup-skipped = العناصر المتخطاة ({ $count })
nyro-backup-undo = تراجع
nyro-backup-undone = تم التراجع عن الاستيراد.
nyro-backup-optional = تحديد فردي
nyro-backup-delete = قد يحذف البيانات المحفوظة عند الخروج.
nyro-backup-on = مفعّل
nyro-backup-off = معطّل
nyro-backup-import-title = استيراد الإعدادات
nyro-backup-export-title = تصدير الإعدادات
nyro-backup-incomplete = تعذّر التراجع عن بعض التغييرات. راجع الإعدادات.
nyro-show-tab-memory = إظهار استهلاك الذاكرة عند تمرير المؤشر فوق لسان
