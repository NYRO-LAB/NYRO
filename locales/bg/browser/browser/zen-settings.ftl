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

zen-settings-window-language = Език на { -brand-short-name }
zen-settings-window-language-note = Промяната на езика може да улесни проследяването ви от сайтовете.
zen-settings-window-language-more =
    .label = Още езици…
zen-settings-window-website-languages = Предпочитани езици за сайтовете
zen-settings-window-website-languages-button = Избор…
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
nyro-dislikes = Показвай нехаресванията в YouTube
nyro-dislikes-description = Оценка от Return YouTube Dislike. Изпраща идентификатора на всяко отворено видео до returnyoutubedislikeapi.com. Не работи в поверителни прозорци.
nyro-preview = Предварителна версия · Ръчни обновявания
nyro-import = Импортиране от Zen
nyro-preload = Предварително зареждане на страници
nyro-preload-description = Разрешете на сайтовете да заредят свързаното съдържание преди клик.
nyro-protection = Показване на щита в адресната лента
nyro-protection-description = Вижте кои следители са блокирани и изключенията за този сайт.
nyro-profiles = Профили и импортиране
nyro-local = Ваши профили
nyro-new-profile = Нов профил
nyro-current = Активен
nyro-switch = Задаване като стандартен
nyro-profile-details =
    .aria-label = Подробности за „{ $name }"
    .title = Подробности за профила
nyro-rename = Преименуване
nyro-launch = Отваряне в ново прозорец
nyro-remove = Изтриване…
nyro-folder-profile = Папка на профила
nyro-folder-cache = Локална папка
nyro-folder-open = Отваряне
nyro-profile-in-use = Този профил вече е отворен.
nyro-profile-protected = Този профил все още е необходим и не може да бъде изтрит.
nyro-profile-error = Действието върху профила не може да бъде изпълнено.
nyro-profile-conflict = Списъкът с профили е променен. Рестартирайте NYRO, за да го обновите.
nyro-restart-group = Рестарт
nyro-restart-nyro = Прилага се за всички отворени прозорци
nyro-restart-safe = Без разширения…
nyro-restart = Рестарт
nyro-switched = Напълно излезте от NYRO и го отворете отново, за да използвате „{ $name }".
nyro-source-label = Профил Zen
nyro-standard = Стандартен
nyro-target = Импортиране във вашия стандартен профил на NYRO
nyro-target-description = Добавя данни без заместване на вашите. Кукиите и влизанията остават отделни.
nyro-data = Избор на данни…
nyro-instructions = Затваряне на Zen и избор на това какво да се прехвърли от „{ $name }".
nyro-no-source = Не е намерен профил Zen. Изберете папка ръчно.
nyro-choose = Преглеждане…
nyro-bookmarks = Отметки и папки
nyro-history = История на сърфирането
nyro-spaces = Работни пространства, зафиксирани табове и отворени уеб табове
nyro-spaces-description = Достъпни след рестарта. Уеб адресите могат да съдържат лични данни. Браузърът може да зарежда тези страници при стартиране.
nyro-appearance = Цветове, зърнистост, ленти с инструменти и позиция на табове
nyro-excluded = Оставате влезли в свои сметки в NYRO. Кукиите, паролите, данните от формуляри и съхранението на уебсайтове от Zen никога не се импортират.
nyro-passwords = Запазени паролы
nyro-passwords-note = Импортиране на паролы отделно от файл. Паролы в CSV файлове се четат като обикновен текст.
nyro-password-manager = Управление на пароли
nyro-cancel = Отказ
nyro-start = Внасяне
nyro-confirm = Потвърждаване на избора
nyro-summary = Импортиране на избраните данни в вашия стандартен профил „{ $target }"? Съществуващите записи ще бъдат запазени. Избраните настройки ще заменят съответните настройки в NYRO.
nyro-working = Импортиране на данни…
nyro-done = Импортирането е приключило. Някои настройки действат след рестарта.
nyro-done-spaces = Импортирането е готово. Излезте от NYRO и го отворете отново, за да видите вашите работни пространства и табове.
nyro-nothing = Не са намерени нови записи или съвпадащи настройки.
nyro-close = Затваряне
nyro-invalid = Изберете локална папка на профил Zen.
nyro-busy = Затворете Zen и други прозорци на профила и опитайте отново.
nyro-wrong-profile = Отворете първо вашия стандартен профил на NYRO. Ако сте го избрали само сега, рестартирайте NYRO.
nyro-pending = Импортиране на работни пространства е в чакане. Рестартирайте NYRO първо.
nyro-missing = Профилът липсва някои от избраните данни. Променете избора си.
nyro-failed = Импортирането не може да приключи. Записите, които вече са добавени, се запазват. Проверете правата за достъп до папката и наличното място.
nyro-nav-appearance = Външен вид
nyro-nav-advanced = Управление и производителност
nyro-nav-links = Връзки и превьюта
nyro-nav-home = Начален екран и нови табове
nyro-nav-files = Изтегляния и файлове
nyro-nav-privacy = Конфиденциалност и сигурност
nyro-nav-passwords = Пароли и автоматично попълване
nyro-nav-permissions = Разрешения и данни на сайта
nyro-nav-accessibility = Достъпност
nyro-nav-sync = Акаунт и синхронизация
nyro-tabs-browsing = Превьюта на табове, групи и сърфиране
nyro-search-details = Предложения за адрес и бързи клавиши за търсене
nyro-language-details = Език на браузъра, превод и речници
nyro-hardware-note = Изключване на препоръчителните настройки за производителност, за да се промени това.
nyro-memory = Освобождаване на неизползваната памет
nyro-memory-description = Освобождава памет в NYRO и отворените раздели. Възможна е кратка пауза.
nyro-memory-release = Освободи памет
nyro-memory-running = Освобождаване на паметта…
nyro-memory-done = Готово. Всички раздели остават отворени.
nyro-memory-error = Не е възможно освобождаване на паметта.
nyro-audio-label = Индикатор за аудио на таб
nyro-audio-note = Щракнете върху високоговорителя, за да заглушите раздела.
nyro-audio-wave =
    .label = Фина вълна
nyro-audio-strong =
    .label = Изразена вълна
nyro-audio-badge =
    .label = Заоблена икона
nyro-audio-standard =
    .label = Стандартен
nyro-audio-animate = Анимация на аудио вълната
nyro-audio-animate-note = Вълната се движи дори когато анимациите на Windows са намалени.
nyro-window-style = Цветове, прозорци и разстояние
nyro-scheme = Цветова схема на браузъра
nyro-system =
    .label = Система
nyro-light =
    .label = Светла
nyro-dark =
    .label = Тъмна
nyro-auto =
    .label = Автоматично
nyro-raised = Сенки под страницата и активния раздел
nyro-dots = Три цветни бутона за прозореца
nyro-space-background = Фон на текущото работно пространство
nyro-pattern = Текстура
nyro-pattern-none =
    .label = Няма
nyro-pattern-grain =
    .label = Зърнистост
nyro-texture = Интензитет на текстурата
nyro-opacity = Прозрачност на фона
nyro-gap = Маргин около страницата
nyro-radius = Радиус на ъгъла
nyro-web-style = Цветове на уебсайтовете
nyro-layout-type-header = Странична лента и раздели
nyro-layout-type = Адресна лента и раздели
nyro-layout-type-single = В страничната лента
nyro-layout-type-multiple = Адрес нагоре
nyro-layout-type-collapsed = Само икони
nyro-newtab-top = Поставете бутона за нов раздел нагоре при показване
nyro-clear-tabs = Показване на бутона за изчистване на разделите
nyro-tab-scroll = Показване на бутона за скролване до избрания раздел
nyro-pin-bg = Показване на фон зад иконите на предпочитани сайтове
nyro-address = Адресна лента и разделен изглед
nyro-domain = Показване само на домейна в страничната лента
nyro-pane-bars = Използване на отделна лента с инструменти за всеки панел в разделения изглед
nyro-full-url = Показване на пълните URL в тези ленти с инструменти
nyro-tint = Оцветяване на лентите с инструменти в разделения изглед
nyro-tint-description = Всеки инструмент взема цвета на своя страница
nyro-autohide = Автоматично скриване на лентите с инструменти
nyro-autohide-bar = Скрий горната лента с инструменти
nyro-autohide-both = Покажи двете ленти заедно по ръба на прозореца
nyro-autohide-move = Анимирай страничната лента
nyro-autohide-motion-note = Прилага се към тази странична лента дори когато анимациите на Windows са намалени.
nyro-autohide-flash = Покажи страничната лента кратко при преключване на табове
nyro-autohide-toast = Уведомявай за нови фонови табове
nyro-backdrop-note = Достъпно, когато Windows поддържа прозрачност за този прозорец.
nyro-native-error = Този раздел не може да бъде зареден. Избери го отново, за да опиташ пак.
nyro-back = Назад
nyro-all-results = Търси в сайта, настройките за сигурност и за сметка също
nyro-extensions-menu-only = Покавай иконите на разширенията само в менюто на разширенията
nyro-traffic = Покавай скоростта на мрежата
nyro-traffic-note = ↓ Скорост на изтегляне и ↑ скорост на качване през всички прозорци NYRO (Mbit/s). Измерва се само когато е активирано.
nyro-sidebar = Поведение на страничната лента
nyro-fixed =
    .label = Винаги видима
nyro-overlay =
    .label = Върху страницата
nyro-push =
    .label = Изместване на страницата
nyro-fixed-note = Табовете остават до страницата.
nyro-overlay-note = По ръба на прозореца табовете се появяват върху страницата.
nyro-push-note = Табовете преместват страницата настрани. Горната лента с инструменти остава фиксирана.
nyro-fonts = Шрифтове, размер на текста и зум
nyro-glass = Използвай прозрачността на Windows в прозореца
nyro-autohide-bar-note = Достъпно с адресната лента в горната част.

nyro-routes = Отваряй връзките в работни пространства
nyro-routes-external = Връзки от други приложения
nyro-routes-recent = Най-новото работно пространство
nyro-routes-add = Добави правило
nyro-routes-contains = URL съдържа
nyro-routes-equal = URL е равен на
nyro-routes-regex = Регулярен израз
nyro-routes-match =
    .aria-label = Условие
nyro-routes-reference =
    .aria-label = Адрес или шаблон
nyro-routes-target =
    .aria-label = Целево работно пространство
nyro-routes-save = Запазване
nyro-routes-remove = Премахване
nyro-routes-invalid = Регулярният израз е невалиден.

nyro-backup = Прехвърляне на настройки
nyro-backup-local = Запазете или заредете настройките на профила чрез местен JSON файл.
nyro-backup-excludes = Без бисквитки, пароли, история и отметки.
nyro-backup-export = Изнасяне
nyro-backup-all = Избиране на всички групи
nyro-backup-home = Начални страници
nyro-backup-width = Ширина на страничната лента
nyro-backup-review = Прегледайте промените. Внасяйте само доверени файлове.
nyro-backup-saved = Настройките са запазени.
nyro-backup-error = Неуспешно прехвърляне. Проверете файла и избора си.
nyro-backup-skipped = Пропуснати записи ({ $count })
nyro-backup-undo = Отмяна
nyro-backup-undone = Внасянето е отменено.
nyro-backup-optional = Избиране поотделно
nyro-backup-delete = Може да изтрие запазени данни при изход.
nyro-backup-on = Вкл.
nyro-backup-off = Изкл.
nyro-backup-import-title = Внасяне на настройки
nyro-backup-export-title = Изнасяне на настройки
nyro-backup-incomplete = Някои промени не бяха отменени. Проверете настройките.
nyro-show-tab-memory = Показване на използваната памет при посочване на раздел
