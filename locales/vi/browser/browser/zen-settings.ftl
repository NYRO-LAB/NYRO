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

zen-settings-window-language = Ngôn ngữ của { -brand-short-name }
zen-settings-window-language-note = Việc đổi ngôn ngữ có thể giúp các trang web dễ dàng theo dõi bạn hơn.
zen-settings-window-language-more =
    .label = Ngôn ngữ khác…
zen-settings-window-website-languages = Ngôn ngữ ưu tiên cho trang web
zen-settings-window-website-languages-button = Chọn…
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
nyro-dislikes = Hiện số lượt không thích trên YouTube
nyro-dislikes-description = Ước tính của Return YouTube Dislike. Gửi ID của mỗi video bạn mở đến returnyoutubedislikeapi.com. Tắt trong cửa sổ riêng tư.
nyro-preview = Phiên bản xem trước · Cập nhật thủ công
nyro-import = Nhập từ Zen
nyro-preload = Tải trước trang
nyro-preload-description = Cho phép các trang tải nội dung liên kết trước khi bạn nhấp.
nyro-protection = Hiển thị biểu tượng khiên trong thanh địa chỉ
nyro-protection-description = Xem các bộ theo dõi đã bị chặn và ngoại lệ cho trang web này.
nyro-profiles = Hồ sơ & Nhập
nyro-local = Hồ sơ của bạn
nyro-new-profile = Hồ sơ mới
nyro-current = Hoạt động
nyro-switch = Đặt làm mặc định
nyro-profile-details =
    .aria-label = Chi tiết cho "{ $name }"
    .title = Chi tiết hồ sơ
nyro-rename = Đổi tên
nyro-launch = Mở trong cửa sổ mới
nyro-remove = Xóa…
nyro-folder-profile = Thư mục hồ sơ
nyro-folder-cache = Thư mục địa phương
nyro-folder-open = Mở
nyro-profile-in-use = Hồ sơ này đã được mở.
nyro-profile-protected = Hồ sơ này vẫn cần thiết và không thể xóa.
nyro-profile-error = Hành động hồ sơ không thể hoàn thành.
nyro-profile-conflict = Danh sách hồ sơ đã thay đổi. Khởi động lại NYRO để làm mới.
nyro-restart-group = Khởi động lại
nyro-restart-nyro = Áp dụng cho tất cả cửa sổ đang mở
nyro-restart-safe = Không có tiện ích mở rộng…
nyro-restart = Khởi động lại
nyro-switched = Chốt NYRO hoàn toàn và mở lại để sử dụng "{ $name }".
nyro-source-label = Hồ sơ Zen
nyro-standard = Mặc định
nyro-target = Nhập vào hồ sơ mặc định của NYRO của bạn
nyro-target-description = Thêm dữ liệu mà không thay thế của bạn. Cookie và đăng nhập vẫn tách biệt.
nyro-data = Chọn dữ liệu…
nyro-instructions = Đóng Zen và chọn điều gì đó để mang từ "{ $name }".
nyro-no-source = Không tìm thấy hồ sơ Zen. Chọn thư mục thủ công.
nyro-choose = Duyệt…
nyro-bookmarks = Dấu trang và thư mục
nyro-history = Lịch sử duyệt web
nyro-spaces = Không gian làm việc, thẻ được ghim và thẻ trình duyệt đang mở
nyro-spaces-description = Sử dụng sau khi khởi động lại. Địa chỉ web có thể chứa dữ liệu cá nhân. Trình duyệt có thể tải các trang này khi khởi động.
nyro-appearance = Màu sắc, hạt nhiễu, thanh công cụ và vị trí thẻ
nyro-excluded = Bạn vẫn đăng nhập vào tài khoản của mình trên NYRO. Cookie, mật khẩu, dữ liệu biểu mẫu và bộ nhớ web từ Zen sẽ không bao giờ được nhập.
nyro-passwords = Mật khẩu đã lưu
nyro-passwords-note = Nhập mật khẩu từ một file riêng biệt. Mật khẩu trong file CSV có thể đọc như văn bản thuần túy.
nyro-password-manager = Quản lý mật khẩu
nyro-cancel = Hủy
nyro-start = Nhập
nyro-confirm = Xác nhận lựa chọn
nyro-summary = Nhập dữ liệu đã chọn vào hồ sơ mặc định "{ $target }"? Các mục hiện có sẽ được giữ lại. Các cài đặt đã chọn sẽ thay thế các cài đặt tương ứng trên NYRO.
nyro-working = Đang nhập dữ liệu…
nyro-done = Nhập xong. Một số cài đặt sẽ có hiệu lực sau khi khởi động lại.
nyro-done-spaces = Đã chuẩn bị nhập. Đóng NYRO và mở lại để xem các không gian làm việc và thẻ của bạn.
nyro-nothing = Không tìm thấy mục mới hoặc cài đặt trùng khớp.
nyro-close = Đóng
nyro-invalid = Chọn thư mục hồ sơ Zen địa phương.
nyro-busy = Đóng Zen và các cửa sổ hồ sơ khác, sau đó thử lại.
nyro-wrong-profile = Mở hồ sơ NYRO mặc định trước. Nếu bạn vừa chọn nó, hãy khởi động lại NYRO.
nyro-pending = Có một quá trình nhập không gian làm việc đang chờ. Khởi động lại NYRO trước.
nyro-missing = Hồ sơ thiếu một số dữ liệu đã chọn. Thay đổi lựa chọn của bạn.
nyro-failed = Không thể hoàn thành nhập. Các mục đã được thêm trước đó sẽ được giữ lại. Kiểm tra quyền truy cập thư mục và dung lượng trống.
nyro-nav-appearance = Giao diện
nyro-nav-advanced = Điều khiển và hiệu suất
nyro-nav-links = Liên kết và tiền xem
nyro-nav-home = Trang chủ và thẻ mới
nyro-nav-files = Tải xuống và tệp
nyro-nav-privacy = Bảo mật và quyền riêng tư
nyro-nav-passwords = Mật khẩu và tự điền
nyro-nav-permissions = Quyền và dữ liệu trang web
nyro-nav-accessibility = Trợ năng
nyro-nav-sync = Tài khoản và đồng bộ hóa
nyro-tabs-browsing = Tiền xem thẻ, nhóm và duyệt web
nyro-search-details = Đề xuất địa chỉ và phím tắt tìm kiếm
nyro-language-details = Ngôn ngữ trình duyệt, bản dịch và từ điển
nyro-hardware-note = Tắt cài đặt hiệu suất được đề xuất để thay đổi điều này.
nyro-memory = Giải phóng bộ nhớ không dùng đến
nyro-memory-description = Giải phóng bộ nhớ của NYRO và các thẻ đang mở. Trình duyệt có thể tạm dừng trong giây lát.
nyro-memory-release = Giải phóng bộ nhớ
nyro-memory-running = Đang giải phóng bộ nhớ…
nyro-memory-done = Hoàn thành. Tất cả các thẻ vẫn mở.
nyro-memory-error = Không thể giải phóng bộ nhớ.
nyro-audio-label = Chỉ báo âm thanh thẻ
nyro-audio-note = Bấm loa để tắt âm thanh thẻ.
nyro-audio-wave =
    .label = Sóng nhẹ
nyro-audio-strong =
    .label = Sóng đậm
nyro-audio-badge =
    .label = Biểu tượng tròn
nyro-audio-standard =
    .label = Mặc định
nyro-audio-animate = Hoạt động sóng âm thanh
nyro-audio-animate-note = Sóng di chuyển ngay cả khi các hoạt động của Windows được giảm xuống.
nyro-window-style = Màu sắc, cửa sổ và khoảng cách
nyro-scheme = Giao diện màu sắc trình duyệt
nyro-system =
    .label = Hệ thống
nyro-light =
    .label = Sáng
nyro-dark =
    .label = Tối
nyro-auto =
    .label = Tự động
nyro-raised = Bóng đổ dưới trang và thẻ đang hoạt động
nyro-dots = Ba nút màu điều khiển cửa sổ
nyro-space-background = Màu nền không gian làm việc hiện tại
nyro-pattern = Kết cấu
nyro-pattern-none =
    .label = Không có
nyro-pattern-grain =
    .label = Hạt nhiễu
nyro-texture = Mức độ kết cấu
nyro-opacity = Độ mờ màu nền
nyro-gap = Lề xung quanh trang
nyro-radius = Bán kính góc
nyro-web-style = Màu sắc trang web
nyro-layout-type-header = Thanh bên và thẻ
nyro-layout-type = Thanh địa chỉ và thẻ
nyro-layout-type-single = Trong thanh bên
nyro-layout-type-multiple = Địa chỉ ở trên cùng
nyro-layout-type-collapsed = Chỉ hiển thị biểu tượng
nyro-newtab-top = Đặt nút thẻ mới ở trên cùng khi hiển thị
nyro-clear-tabs = Hiển thị nút xóa thẻ
nyro-tab-scroll = Hiển thị nút cuộn đến thẻ được chọn
nyro-pin-bg = Hiển thị nền phía sau biểu tượng của các trang yêu thích
nyro-address = Thanh địa chỉ và chế độ chia đôi
nyro-domain = Chỉ hiển thị tên miền trong thanh bên
nyro-pane-bars = Sử dụng thanh công cụ riêng biệt cho mỗi ngăn trong chế độ chia đôi
nyro-full-url = Hiển thị URL đầy đủ trong các thanh công cụ này
nyro-tint = Sáp màu thanh công cụ chế độ chia đôi
nyro-tint-description = Mỗi thanh công cụ lấy màu của trang của nó
nyro-autohide = Ẩn thanh công cụ tự động
nyro-autohide-bar = Ẩn thanh công cụ trên cùng
nyro-autohide-both = Hiển thị cả hai thanh cùng lúc ở mép cửa sổ
nyro-autohide-move = Phóng động thanh bên
nyro-autohide-motion-note = Áp dụng cho thanh bên này ngay cả khi hiệu ứng chuyển động của Windows được giảm xuống.
nyro-autohide-flash = Hiển thị tạm thời thanh bên khi chuyển thẻ
nyro-autohide-toast = Thông báo về các thẻ nền mới
nyro-backdrop-note = Có sẵn khi Windows hỗ trợ độ trong suốt cho cửa sổ này.
nyro-native-error = Mục này không thể được tải. Chọn lại để thử lại.
nyro-back = Quay lại
nyro-all-results = Tìm kiếm trên trang web, cài đặt bảo mật và tài khoản
nyro-extensions-menu-only = Chỉ hiển thị biểu tượng mở rộng trong menu mở rộng
nyro-traffic = Hiển thị tốc độ mạng
nyro-traffic-note = ↓ Tải xuống và ↑ tải lên trên tất cả cửa sổ NYRO (Mbit/s). Chỉ được đo khi đã bật.
nyro-sidebar = Hành vi thanh bên
nyro-fixed =
    .label = Luôn hiển thị
nyro-overlay =
    .label = Phủ lên trang
nyro-push =
    .label = Đẩy trang sang bên
nyro-fixed-note = Thẻ vẫn nằm bên cạnh trang.
nyro-overlay-note = Ở mép cửa sổ, thẻ xuất hiện trên trang.
nyro-push-note = Thẻ di chuyển trang sang bên. Thanh công cụ trên cùng vẫn cố định.
nyro-fonts = Font chữ, kích thước chữ và phóng to
nyro-glass = Sử dụng độ trong suốt của Windows trong cửa sổ
nyro-autohide-bar-note = Có sẵn với thanh địa chỉ ở trên cùng.

nyro-routes = Mở liên kết trong Không gian làm việc
nyro-routes-external = Liên kết từ các ứng dụng khác
nyro-routes-recent = Không gian làm việc gần nhất
nyro-routes-add = Thêm quy tắc
nyro-routes-contains = URL chứa
nyro-routes-equal = URL bằng
nyro-routes-regex = Biểu thức chính quy
nyro-routes-match =
    .aria-label = Điều kiện
nyro-routes-reference =
    .aria-label = Địa chỉ hoặc mẫu
nyro-routes-target =
    .aria-label = Không gian làm việc đích
nyro-routes-save = Lưu
nyro-routes-remove = Xóa
nyro-routes-invalid = Biểu thức chính quy không hợp lệ.

nyro-backup = Chuyển cài đặt
nyro-backup-local = Lưu hoặc tải cài đặt của hồ sơ này bằng tệp JSON cục bộ.
nyro-backup-excludes = Không bao gồm cookie, mật khẩu, lịch sử và dấu trang.
nyro-backup-export = Xuất
nyro-backup-all = Chọn tất cả các nhóm
nyro-backup-home = Trang chủ
nyro-backup-width = Chiều rộng thanh bên
nyro-backup-review = Xem lại các thay đổi. Chỉ nhập tệp bạn tin cậy.
nyro-backup-saved = Đã lưu cài đặt.
nyro-backup-error = Chuyển không thành công. Hãy kiểm tra tệp và lựa chọn của bạn.
nyro-backup-skipped = Mục bị bỏ qua ({ $count })
nyro-backup-undo = Hoàn tác
nyro-backup-undone = Đã hoàn tác thao tác nhập.
nyro-backup-optional = Chọn riêng từng mục
nyro-backup-delete = Có thể xóa dữ liệu đã lưu khi thoát.
nyro-backup-on = Bật
nyro-backup-off = Tắt
nyro-backup-import-title = Nhập cài đặt
nyro-backup-export-title = Xuất cài đặt
nyro-backup-incomplete = Không thể hoàn tác một số thay đổi. Hãy kiểm tra cài đặt.
nyro-show-tab-memory = Hiển thị mức sử dụng bộ nhớ khi di chuột lên thẻ
