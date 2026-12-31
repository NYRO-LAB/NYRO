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

zen-settings-window-language = Язык { -brand-short-name }
zen-settings-window-language-note = Если изменить язык, сайтам будет проще отслеживать ваши действия.
zen-settings-window-language-more =
    .label = Другие языки…
zen-settings-window-website-languages = Предпочитаемые языки для сайтов
zen-settings-window-website-languages-button = Выбрать…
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
nyro-dislikes = Показывать дизлайки на YouTube
nyro-dislikes-description = Оценка сервиса Return YouTube Dislike. Отправляет идентификатор каждого открытого видео на returnyoutubedislikeapi.com. Отключено в приватных окнах.
nyro-preview = Предварительная версия · Ручные обновления
nyro-import = Импорт из Zen
nyro-preload = Предзагрузка страниц
nyro-preload-description = Разрешить сайтам загружать связанные содержимое до нажатия.
nyro-protection = Показать щит в адресной строке
nyro-protection-description = Узнать, какие трекеры были заблокированы, и исключения для этого сайта.
nyro-profiles = Профили и импорт
nyro-local = Ваши профили
nyro-new-profile = Новый профиль
nyro-current = Активен
nyro-switch = Установить по умолчанию
nyro-profile-details =
    .aria-label = Детали для «{ $name }»
    .title = Детали профиля
nyro-rename = Переименовать
nyro-launch = Открыть в новом окне
nyro-remove = Удалить…
nyro-folder-profile = Папка профиля
nyro-folder-cache = Локальная папка
nyro-folder-open = Открыть
nyro-profile-in-use = Этот профиль уже открыт.
nyro-profile-protected = Этот профиль всё ещё необходим и не может быть удалён.
nyro-profile-error = Действие с профилем не было выполнено.
nyro-profile-conflict = Список профилей изменился. Перезапустите NYRO, чтобы обновить его.
nyro-restart-group = Перезапуск
nyro-restart-nyro = Применяется ко всем открытым окнам
nyro-restart-safe = Без расширений…
nyro-restart = Перезапуск
nyro-switched = Полностью завершите работу в NYRO и откройте его снова, чтобы использовать «{ $name }».
nyro-source-label = Профиль Zen
nyro-standard = По умолчанию
nyro-target = Импорт в ваш стандартный профиль NYRO
nyro-target-description = Добавляет данные без замены ваших. Куки и авторизации остаются отдельными.
nyro-data = Выбрать данные…
nyro-instructions = Закрыть Zen и выбрать, что перенести из «{ $name }».
nyro-no-source = Профиль Zen не найден. Выберите папку вручную.
nyro-choose = Обзор…
nyro-bookmarks = Закладки и папки
nyro-history = Журнал посещений
nyro-spaces = Рабочие пространства, закрепленные вкладки и открытые веб-вкладки
nyro-spaces-description = Доступно после перезапуска. Веб-адреса могут содержать персональные данные. Браузер может загружать эти страницы при запуске.
nyro-appearance = Цвета, зернистость, панели инструментов и положение вкладок
nyro-excluded = Вы остаётесь авторизованным в своих аккаунтах в NYRO. Cookies, пароли, данные форм и веб-хранилища из Zen никогда не импортируются.
nyro-passwords = Сохранённые пароли
nyro-passwords-note = Импортируйте пароли отдельно из файла. Пароли в CSV-файлах читаются как обычный текст.
nyro-password-manager = Управление паролями
nyro-cancel = Отмена
nyro-start = Импортировать
nyro-confirm = Подтвердить выбор
nyro-summary = Импортировать выбранные данные в ваш профиль по умолчанию «{ $target }»? Существующие записи будут сохранены. Выбранные настройки заменят соответствующие настройки в NYRO.
nyro-working = Импорт данных…
nyro-done = Импорт завершен. Некоторые настройки вступают в силу после перезапуска.
nyro-done-spaces = Импорт готов. Завершите работу в NYRO и откройте его снова, чтобы увидеть ваши рабочие пространства и вкладки.
nyro-nothing = Новые записи или совпадающие настройки не найдены.
nyro-close = Закрыть
nyro-invalid = Выберите локальную папку профиля Zen.
nyro-busy = Завершите работу в Zen и других окнах профиля, затем попробуйте снова.
nyro-wrong-profile = Сначала откройте ваш профиль NYRO по умолчанию. Если вы только что выбрали его, перезапустите NYRO.
nyro-pending = Импорт рабочих пространств находится в ожидании. Сначала перезапустите NYRO.
nyro-missing = Профиль не содержит некоторых выбранных данных. Измените свой выбор.
nyro-failed = Импорт не был завершен. Уже добавленные записи сохраняются. Проверьте права доступа к папке и свободное место.
nyro-nav-appearance = Внешний вид
nyro-nav-advanced = Управление и производительность
nyro-nav-links = Ссылки и превью
nyro-nav-home = Главная страница и новые вкладки
nyro-nav-files = Скачивания и файлы
nyro-nav-privacy = Конфиденциальность и безопасность
nyro-nav-passwords = Пароли и автозаполнение
nyro-nav-permissions = Разрешения и данные сайтов
nyro-nav-accessibility = Доступность
nyro-nav-sync = Аккаунт и синхронизация
nyro-tabs-browsing = Превью вкладок, группы и навигация
nyro-search-details = Предложения адресов и горячие клавиши поиска
nyro-language-details = Язык браузера, переводы и словари
nyro-hardware-note = Отключите рекомендуемые настройки производительности, чтобы изменить это.
nyro-memory = Освободить неиспользуемую память
nyro-memory-description = Освобождает память в NYRO и открытых вкладках. Возможна короткая пауза.
nyro-memory-release = Освободить память
nyro-memory-running = Свобождаем память…
nyro-memory-done = Завершено. Все вкладки остаются открытыми.
nyro-memory-error = Не удалось освободить память.
nyro-audio-label = Индикатор звука вкладки
nyro-audio-note = Нажмите на значок динамика, чтобы отключить звук на вкладке.
nyro-audio-wave =
    .label = Тонкая волна
nyro-audio-strong =
    .label = Яркая волна
nyro-audio-badge =
    .label = Круглая иконка
nyro-audio-standard =
    .label = По умолчанию
nyro-audio-animate = Анимация звуковой волны
nyro-audio-animate-note = Волна движется даже при снижении анимации Windows.
nyro-window-style = Цвета, окна и отступы
nyro-scheme = Цветовая схема браузера
nyro-system =
    .label = Система
nyro-light =
    .label = Светлая
nyro-dark =
    .label = Тёмная
nyro-auto =
    .label = Автоматически
nyro-raised = Тени под страницей и активной вкладкой
nyro-dots = Три цветные кнопки окна
nyro-space-background = Фон текущего рабочего пространства
nyro-pattern = Текстура
nyro-pattern-none =
    .label = Отсутствует
nyro-pattern-grain =
    .label = Зернистость
nyro-texture = Интенсивность текстуры
nyro-opacity = Прозрачность фона
nyro-gap = Отступы вокруг страницы
nyro-radius = Радиус скругления углов
nyro-web-style = Цвета веб-сайта
nyro-layout-type-header = Боковая панель и вкладки
nyro-layout-type = Адресная строка и вкладки
nyro-layout-type-single = В боковой панели
nyro-layout-type-multiple = Адрес сверху
nyro-layout-type-collapsed = Только иконки
nyro-newtab-top = Разместить кнопку новой вкладки сверху при отображении
nyro-clear-tabs = Показать кнопку очистки вкладок
nyro-tab-scroll = Показать кнопку для прокрутки к выбранной вкладке
nyro-pin-bg = Показать фон за иконками избранных сайтов
nyro-address = Адресная строка и разделенный просмотр
nyro-domain = Показывать только домен в боковой панели
nyro-pane-bars = Использовать отдельную панель инструментов для каждой области в разделенном просмотре
nyro-full-url = Показывать полные URL в этих панелях инструментов
nyro-tint = Окрашивать панели инструментов разделенного просмотра
nyro-tint-description = Каждая панель инструментов принимает цвет своей страницы
nyro-autohide = Скрывать панели инструментов автоматически
nyro-autohide-bar = Скрыть верхнюю панель инструментов
nyro-autohide-both = Показать обе панели вместе у края окна
nyro-autohide-move = Анимировать боковую панель
nyro-autohide-motion-note = Применяется к этой боковой панели даже при снижении анимации Windows.
nyro-autohide-flash = Кратковременно показывать боковую панель при переключении вкладок
nyro-autohide-toast = Уведомлять о новых фоновых вкладках
nyro-backdrop-note = Доступно, если Windows поддерживает прозрачность для этого окна.
nyro-native-error = Этот раздел не удалось загрузить. Выберите его снова, чтобы повторить попытку.
nyro-back = Назад
nyro-all-results = Искать в веб-сайтах, настройках безопасности и аккаунтов
nyro-extensions-menu-only = Показывать иконки расширений только в меню расширений
nyro-traffic = Показывать скорость сети
nyro-traffic-note = Скорость приёма ↓ и передачи ↑ данных во всех окнах NYRO (Mbit/s). Измеряется, только когда функция включена.
nyro-sidebar = Поведение боковой панели
nyro-fixed =
    .label = Всегда видна
nyro-overlay =
    .label = Поверх страницы
nyro-push =
    .label = Сдвигать страницу
nyro-fixed-note = Вкладки остаются рядом со страницей.
nyro-overlay-note = У края окна вкладки появляются поверх страницы.
nyro-push-note = Вкладки перемещают страницу на сторону. Верхняя панель инструментов остаётся закреплённой.
nyro-fonts = Шрифты, размер текста и масштаб
nyro-glass = Использовать прозрачность Windows в окне
nyro-autohide-bar-note = Доступно с адресной строкой сверху.

nyro-routes = Открывать ссылки в рабочих пространствах
nyro-routes-external = Ссылки из других приложений
nyro-routes-recent = Самое последнее рабочее пространство
nyro-routes-add = Добавить правило
nyro-routes-contains = URL содержит
nyro-routes-equal = URL равен
nyro-routes-regex = Регулярное выражение
nyro-routes-match =
    .aria-label = Условие
nyro-routes-reference =
    .aria-label = Адрес или шаблон
nyro-routes-target =
    .aria-label = Целевое рабочее пространство
nyro-routes-save = Сохранить
nyro-routes-remove = Удалить
nyro-routes-invalid = Регулярное выражение некорректно.

nyro-backup = Перенос настроек
nyro-backup-local = Сохраните настройки профиля в локальный файл JSON или загрузите их из него.
nyro-backup-excludes = Без куки, паролей, истории и закладок.
nyro-backup-export = Экспортировать
nyro-backup-all = Выбрать все группы
nyro-backup-home = Домашние страницы
nyro-backup-width = Ширина боковой панели
nyro-backup-review = Проверьте изменения. Импортируйте только файлы, которым доверяете.
nyro-backup-saved = Настройки сохранены.
nyro-backup-error = Сбой переноса. Проверьте файл и выбранные параметры.
nyro-backup-skipped = Пропущенные записи ({ $count })
nyro-backup-undo = Отменить
nyro-backup-undone = Импорт отменён.
nyro-backup-optional = Выбрать отдельно
nyro-backup-delete = При выходе сохранённые данные могут быть удалены.
nyro-backup-on = Вкл.
nyro-backup-off = Выкл.
nyro-backup-import-title = Импорт настроек
nyro-backup-export-title = Экспорт настроек
nyro-backup-incomplete = Не удалось отменить некоторые изменения. Проверьте настройки.
nyro-show-tab-memory = Показывать расход памяти при наведении на вкладку
