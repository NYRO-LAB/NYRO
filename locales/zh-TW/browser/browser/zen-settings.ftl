# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

zen-settings-window-title = 
    .title = 設定
zen-settings-window-restart-note = 此設定將於重開{ -brand-short-name }後生效

## Sidebar

zen-settings-window-pane-general = 一般設定
zen-settings-window-pane-appearance = 外觀
zen-settings-window-pane-tabs = 分頁
zen-settings-window-pane-integrations = 網站整合
zen-settings-window-pane-containers = 分頁容器
zen-settings-window-pane-links = 鏈結
zen-settings-window-pane-search = 搜尋
zen-settings-window-pane-language = 語言
zen-settings-window-pane-shortcuts = 快捷鍵
zen-settings-window-pane-advanced = 進階設定
zen-settings-window-filter = 
    .placeholder = 搜尋
zen-settings-window-filter-results = 搜尋結果
zen-settings-window-filter-no-results = 找不到符合您搜尋的選項
zen-settings-window-filter-more = 在更多設定中搜尋
zen-settings-window-link-privacy = 隱私權與安全性
zen-settings-window-link-passwords = 密碼與自動填寫
zen-settings-window-link-permissions = 權限
zen-settings-window-link-accessibility = 輔助功能
zen-settings-window-link-mods = Mod
zen-settings-window-link-more = 更多設定
zen-settings-window-link-donate = 捐款
zen-settings-window-link-about = 關於 { -brand-short-name }

## General

zen-settings-window-default-browser = 將 { -brand-short-name } 作為預設瀏覽器可獲得最佳發揮
zen-settings-window-default-browser-button = 把 { -brand-short-name } 設成預設
zen-settings-window-startup-header = 啟動
zen-settings-window-launch-on-login = 系統啟動時自動開啟 { -brand-short-name }
zen-settings-window-restore-session = 開啟先前的視窗與分頁
zen-settings-window-continue-where-left-off = 從上次關閉程式前最後瀏覽的分頁接續作業
zen-settings-window-check-default-browser = 總是檢查 { -brand-short-name } 是否為您的預設瀏覽器
zen-settings-window-downloads-header = 下載
zen-settings-window-download-location = 儲存檔案到
zen-settings-window-download-location-other = 
    .label = 其它位置
zen-settings-window-download-location-ask = 
    .label = 總是詢問
zen-settings-window-download-location-picker = 選擇下載資料夾
zen-settings-window-updates-header = 更新
zen-settings-window-update-version = 版本 { $version }
zen-settings-window-update-check = 檢查更新…
zen-settings-window-update-history = 更新歷史
zen-settings-window-update-history-button = 顯示…

## Appearance

zen-settings-window-layout-header = 版面配置
zen-settings-window-layout = 工作列版面
zen-settings-window-layout-single = 單一工作列
zen-settings-window-layout-multiple = 多重工作列
zen-settings-window-layout-collapsed = 壓縮側邊欄
zen-settings-window-tabs-right = 右側分頁列
zen-settings-window-newtab-button = 在分頁列中顯示新增分頁按鈕
zen-settings-window-newtab-button-top = 將新增分頁按鈕置於一般分頁頂端
zen-settings-window-toolbar-tint = 分割畫面時，依網頁顏色為分頁工具列上色
zen-settings-window-toolbar-tint-description = 在分割畫面內，各分頁工具列將隨網頁顏色而變化
zen-settings-window-backdrop-header = 程式視窗
zen-settings-window-backdrop = 視窗背景
zen-settings-window-backdrop-description = 用於{ -brand-short-name }視窗後層的視覺效果
zen-settings-window-backdrop-mica = 
    .label = Mica
zen-settings-window-backdrop-mica-alt = 
    .label = Mica Alt
zen-settings-window-backdrop-acrylic = 
    .label = Acrylic

## Tabs

zen-settings-window-tabs-header = 分頁行為
zen-settings-window-tabs-links-in-tabs = 以分頁開啟鏈結，而不使用新視窗
zen-settings-window-tabs-switch-to-new = 用新分頁開啟鏈結或媒體內容後，自動切換至該分頁
zen-settings-window-tabs-app-links-next-to-active = 將應用程式開啟的分頁，開啟於目前瀏覽分頁旁
zen-settings-window-tabs-recently-used-on-close = 關閉分頁後，切換至前一個瀏覽的分頁
zen-settings-window-tabs-close-on-back = 若沒有上一頁紀錄，以快捷鍵回到上一頁時轉為關閉當前分頁
zen-settings-window-tabs-warn-on-close = 關閉多個分頁前先問我
zen-settings-window-tabs-warn-on-quit =
    { PLATFORM() ->
        [macos] 以 ⌘Q 關閉程式前先警示我
        [windows] 以 Ctrl+Shift+Q 關閉程式前先警示我
       *[other] 以 Ctrl+Q 關閉程式前先警示我
    }
zen-settings-window-ctrl-tab-header = Ctrl+Tab
zen-settings-window-tabs-ctrl-tab-recent = 依最後瀏覽的順序切換分頁
zen-settings-window-tabs-ctrl-tab-ignore-pending = 忽略未載入的分頁
zen-settings-window-tabs-ctrl-tab-ignore-essentials = 忽略Essential分頁
zen-settings-window-pinned-header = 釘選分頁
zen-settings-window-pinned-restore = 程式開啟時將釘選分頁還原至原釘選網址
zen-settings-window-pinned-separate-essentials = 容器化的Essential分頁僅在已指定該容器的工作區出現
zen-settings-window-integrations-description = 將滑鼠懸停在釘選分頁或Essential分頁上，可顯示該頁面的狀態。這只會讀取該分頁的內容，而不會向外傳送資料。
zen-settings-window-integrations-enabled = 當滑鼠懸停在釘選分頁或Essential分頁上時，顯示即時預覽
zen-settings-window-integrations-services-header = 網站服務
zen-settings-window-integrations-calendar = Google日曆：今日行程
zen-settings-window-integrations-gmail = Gmail：未讀郵件
zen-settings-window-integrations-notion = Notion：近期頁面
zen-settings-window-integrations-figma = Figma：近期檔案
zen-settings-window-spaces-header = 工作區
zen-settings-window-spaces-sync-pinned-only = 只對釘選分頁進行視窗間同步
zen-settings-window-spaces-force-container = 將新容器分頁開啟於已指定該容器的工作區，並切換過去
zen-settings-window-spaces-hide-default-container = 若容器已被工作區指定，不顯示該容器分頁的指標

## Containers

zen-settings-window-containers-description = 容器可分隔cookies及登入狀態。您可以拖曳它們來重排順序
zen-settings-window-containers-add = 新增容器
zen-settings-window-containers-edit = 
    .title = 設定
zen-settings-window-containers-remove = 
    .title = 移除
zen-settings-window-containers-remove-title = 確定要移除此容器？
# Variables:
#   $count (Number): number of tabs that will be closed
zen-settings-window-containers-remove-body =
    { $count ->
        [one] 移除此容器將關閉 { $count } 個容器分頁
       *[other] 移除此容器將關閉 { $count } 個容器分頁
    }
zen-settings-window-containers-remove-confirm = 移除
zen-settings-window-containers-remove-cancel = 取消

## Links

zen-settings-window-little-header = Little { -brand-short-name }
zen-settings-window-little-description = Little { -brand-short-name } 是一個小型並簡化的 { -brand-short-name } 視窗，最適合顯示其它程式傳來的鍵結或是您不想開啟在主視窗內的臨時頁面
zen-settings-window-little-global-shortcut = 以快捷鍵在任何程式中開啟Little { -brand-short-name }
# Variables:
#   $shortcut (String): the keyboard shortcut, e.g. ⌥⌘N
zen-settings-window-little-global-shortcut-key = 在任何程式都可以使用 { $shortcut } 來開啟Little { -brand-short-name }
zen-settings-window-little-external-links = 用Little { -brand-short-name }開啟其它程式傳來的鍵結
zen-settings-window-glance-header = Glance
zen-settings-window-glance-description = Glance功能可讓您在當前頁面先行預覽鏈結，最適合用來快速確認頁面內容
zen-settings-window-glance-trigger = 按住 { $shortcut } 的同時點擊鏈結以使用Glance功能
zen-settings-window-glance-external-links = 以Glance開啟連向其它網站的鏈結
zen-settings-window-glance-external-links-note = 此功能只在Essential分頁及釘選分頁上生效
zen-settings-window-space-routing = 選擇將鏈結開啟在 { -brand-short-name } 的哪個位置
zen-settings-window-space-routing-button = 網址導向設定

## Search

zen-settings-window-search-engine = 預設搜尋引擎
zen-settings-window-search-suggestions = 顯示搜尋建議
zen-settings-window-search-suggestions-private = 在隱私瀏覽視窗中顯示搜尋建議
zen-settings-window-site-search-key = Key that starts searching a site
zen-settings-window-site-search-key-description = Press it after typing a site or its keyword in the address bar.
zen-settings-window-site-search-key-tab = 
    .label = Tab
zen-settings-window-site-search-key-tab-or-space = 
    .label = Tab or Space
zen-settings-window-search-engines-header = 搜尋引擎
zen-settings-window-search-engines-description = 在網址欄中輸入搜尋引擎的關鍵字可直接使用該引擎來搜尋。也可以關掉搜尋引擎而不使用
zen-settings-window-search-keyword = 
    .placeholder = 關鍵字
    .aria-label = 關鍵字
zen-settings-window-search-engine-remove = 
    .title = 移除
zen-settings-window-search-add = 新增搜尋引擎
zen-settings-window-search-restore = 復原預設

## Language

zen-settings-window-language = { -brand-short-name } 介面語言
zen-settings-window-language-note = 這項改動可能會讓網站更容易追蹤你
zen-settings-window-language-more = 
    .label = 更多語言…
zen-settings-window-website-languages = 偏好的網站語言
zen-settings-window-website-languages-button = 選擇…
zen-settings-window-translations-header = 翻譯
zen-settings-window-translations-enabled = 翻譯網頁
zen-settings-window-translations-offer = 提供將網頁翻譯為其它語言
zen-settings-window-translations-languages = 總是翻譯或永不翻譯的語言
zen-settings-window-translations-button = 翻譯設定
zen-settings-window-spelling-header = 拼字檢查
zen-settings-window-spellcheck = 打字時即時檢查拼字
zen-settings-window-dictionaries = 字典
zen-settings-window-dictionaries-download = 下載字典套件

## Shortcuts

zen-settings-window-shortcuts-search = 
    .placeholder = 輸入功能名稱或快捷鍵以搜尋
zen-settings-window-shortcuts-header = 鍵盤快捷鍵
zen-settings-window-shortcuts-description = 找一個功能並點擊快捷鍵欄位來錄製新快捷鍵。您可按下Delete鍵來移除它，或是使用Esc鍵來取消更動
zen-settings-window-shortcuts-customized = 您的快捷鍵設定
zen-settings-window-shortcuts-conflict = 
    .aria-label = 當網站也使用該快捷鍵時
zen-settings-window-shortcuts-conflict-both = 
    .label = 兩者兼顧
zen-settings-window-shortcuts-conflict-zen = 
    .label = { -brand-short-name } 優先
zen-settings-window-shortcuts-conflict-website = 
    .label = 網站優先
zen-settings-window-shortcuts-conflict-both-description = 使用快捷鍵一次將套用網站本身的功能，使用第二次時則套用 { -brand-short-name }的功能
zen-settings-window-shortcuts-conflict-zen-description = 當網站也使用該快捷鍵時，總是套用{ -brand-short-name }的功能
zen-settings-window-shortcuts-conflict-website-description = 當網站也使用該快捷鍵時，總是套用網站本身的功能
zen-settings-window-shortcuts-conflict-reserved-description = 該快捷鍵永遠保留給{ -brand-short-name }，網站無法使用
zen-settings-window-shortcuts-reset-one = 重置快捷鍵為預設值
zen-settings-window-shortcuts-more = •••
    .title = 更多
zen-settings-window-shortcuts-menu-remove = 
    .label = 移除快捷鍵
zen-settings-window-shortcuts-menu-reset-all = 
    .label = 重置所有快捷鍵
zen-settings-window-shortcuts-menu-extensions = 
    .label = 擴充功能快捷鍵
zen-settings-window-shortcuts-unassigned = ---
zen-settings-window-shortcuts-recording = 按下按鍵…
zen-settings-window-shortcuts-no-window = 開啟 { -brand-short-name } 視窗來確認並改變其快捷鍵
zen-settings-window-shortcuts-no-results = 找不到符合您搜尋的快捷鍵

## Sync

zen-settings-window-sync-signed-out = 讓 { -brand-short-name } 與您伴隨
zen-settings-window-sync-signed-out-description = 請登入，好讓您的工作區、書籤、密碼以及其它習慣在各裝置間保持同步
zen-settings-window-sync-sign-in = 登入
zen-settings-window-sync-account-header = 帳號
zen-settings-window-sync-manage-account = 管理帳號
zen-settings-window-sync-not-verified = 此帳號需要驗證
zen-settings-window-sync-login-failed = 再次登入以保持同步狀態
zen-settings-window-sync-sign-in-again = 再次登入
zen-settings-window-sync-header = 同步
zen-settings-window-sync-settings = 同步設定
zen-settings-window-dialog-done = 完成
zen-settings-window-dialog-close = 
    .title = 關閉
    .aria-label = 關閉
zen-settings-window-sync-off = 已關閉同步
zen-settings-window-sync-turn-on = 開啟同步
zen-settings-window-sync-status = 同步狀態
zen-settings-window-sync-status-syncing = 同步中…
zen-settings-window-sync-status-never = 尚未完成同步
zen-settings-window-sync-status-just-now = 不久前已更新
# Variables:
#   $date (Date): when the last sync finished
zen-settings-window-sync-status-date = 更新完成 { DATETIME($date, dateStyle: "medium", timeStyle: "short") }
zen-settings-window-sync-now = 開始同步
zen-settings-window-sync-engine-spaces = 工作區
zen-settings-window-sync-spaces-unpinned = 包括非釘選分頁
zen-settings-window-sync-spaces-unpinned-description = 除了釘選分頁及分頁夾外，也將各工作區的一般分頁進行同步
zen-settings-window-sync-engine-bookmarks = 書籤
zen-settings-window-sync-engine-history = 歷史
zen-settings-window-sync-engine-tabs = 開啟的分頁
zen-settings-window-sync-engine-passwords = 密碼
zen-settings-window-sync-engine-addons = 擴充套件
zen-settings-window-sync-engine-prefs = 設定
zen-settings-window-sync-note = 同步資料將以端到端加密方式傳送
zen-settings-window-sync-connect-device = 連結另一裝置
zen-settings-window-sync-sign-out = 登出
zen-settings-window-sync-more = 更多同步設定

## Advanced

zen-settings-window-browsing-header = 瀏覽
zen-settings-window-smooth-scroll = 使用平滑捲動
zen-settings-window-autoscroll = 使用自動捲動
zen-settings-window-caret-browsing = 總是使用鍵盤方向鍵瀏覽網頁（鍵盤瀏覽）
zen-settings-window-find-as-you-type = 打字時直接搜尋頁面文字（隨打即找）
zen-settings-window-media-header = 媒體
zen-settings-window-drm = 播放 DRM 內容
zen-settings-window-pip-toggle = 使用子母畫面
zen-settings-window-pip-auto = 切換分頁時，於子母畫面中繼續播放影片
zen-settings-window-window-header = 視窗
zen-settings-window-haptic-feedback = 重排分頁時給予觸覺回饋
zen-settings-window-drag-from-content = 按住網頁上端來拖曳視窗
zen-settings-window-compact-flash-popup = 在緊湊模式下切換分頁時，短暫顯示工具列
zen-settings-window-performance-header = 效能
zen-settings-window-more-settings = 更多設定

## NYRO
nyro-dislikes = 在 YouTube 上顯示不喜歡數
nyro-dislikes-description = 由 Return YouTube Dislike 估算。會將您開啟的每部影片的 ID 傳送至 returnyoutubedislikeapi.com。隱私視窗中不啟用。
nyro-preview = 預覽版 · 手動更新
nyro-import = 從 Zen 匯入
nyro-preload = 預載頁面
nyro-preload-description = 允許網站在您點擊前載入連結內容。
nyro-protection = 在網址列顯示護盾圖示
nyro-protection-description = 查看已阻擋的追蹤器以及該網站的例外設定。
nyro-profiles = 設定檔與匯入
nyro-local = 您的設定檔
nyro-new-profile = 新設定檔
nyro-current = 使用中
nyro-switch = 設為預設
nyro-profile-details =
    .aria-label = 「{ $name }」的詳細資料
    .title = 設定檔詳細資料
nyro-rename = 重新命名
nyro-launch = 在新視窗中開啟
nyro-remove = 刪除…
nyro-folder-profile = 設定資料夾
nyro-folder-cache = 本地資料夾
nyro-folder-open = 開啟
nyro-profile-in-use = 此設定檔已開啟。
nyro-profile-protected = 此設定檔仍在使用中，無法刪除。
nyro-profile-error = 無法完成設定檔操作。
nyro-profile-conflict = 設定檔清單已變更。請重新啟動 NYRO 以更新。
nyro-restart-group = 重新啟動
nyro-restart-nyro = 適用於所有開啟視窗
nyro-restart-safe = 未安裝擴充功能…
nyro-restart = 重新啟動
nyro-switched = 完全關閉 NYRO 並重新開啟以使用「{ $name }」。
nyro-source-label = Zen 設定檔
nyro-standard = 預設
nyro-target = 匯入您的預設 NYRO 設定檔
nyro-target-description = 新增資料而不替換您的資料。Cookie 與登入狀態保持獨立。
nyro-data = 選擇資料…
nyro-instructions = 關閉 Zen 並選擇從「{ $name }」匯入的內容。
nyro-no-source = 未找到 Zen 設定檔。請手動選擇資料夾。
nyro-choose = 瀏覽…
nyro-bookmarks = 書籤與資料夾
nyro-history = 瀏覽紀錄
nyro-spaces = 工作區、固定分頁與開啟的網頁分頁
nyro-spaces-description = 重新啟動後才可用。網址可能包含個人資料。瀏覽器可能會在啟動時載入這些頁面。
nyro-appearance = 顏色、顆粒、工具列與分頁位置
nyro-excluded = 您將繼續登入於 NYRO 中的帳號。Zen 的 Cookie、密碼、表單資料與網站儲存資料絕不會被匯入。
nyro-passwords = 已儲存密碼
nyro-passwords-note = 從檔案單獨匯入密碼。CSV 檔案中的密碼可讀取為純文字。
nyro-password-manager = 密碼管理員
nyro-cancel = 取消
nyro-start = 匯入
nyro-confirm = 確認選擇
nyro-summary = 是否將選取資料匯入您的預設設定檔「{ $target }」？現有項目將保留。選取的設定將取代 NYRO 中對應的設定。
nyro-working = 匯入資料中…
nyro-done = 匯入完成。部分設定需重新啟動後才生效。
nyro-done-spaces = 匯入準備完成。請關閉 NYRO 並重新開啟以檢視您的工作區與分頁。
nyro-nothing = 未找到任何新項目或相符設定。
nyro-close = 關閉
nyro-invalid = 選取一個當地的 Zen 設定檔資料夾。
nyro-busy = 關閉 Zen 及其他設定檔視窗，然後再試一次。
nyro-wrong-profile = 先開啟您的預設 NYRO 設定檔。若您剛剛選取了它，請重新啟動 NYRO。
nyro-pending = 工作區匯入中。請先重新啟動 NYRO。
nyro-missing = 設定檔缺少部分選取資料。請更改您的選擇。
nyro-failed = 匯入無法完成。已加入的項目將保留。請檢查資料夾權限與可用空間。
nyro-nav-appearance = 外觀
nyro-nav-advanced = 控制與效能
nyro-nav-links = 連結與預覽
nyro-nav-home = 首頁與新分頁
nyro-nav-files = 下載與檔案
nyro-nav-privacy = 隱私權與安全性
nyro-nav-passwords = 密碼與自動填充
nyro-nav-permissions = 權限與網站資料
nyro-nav-accessibility = 無障礙功能
nyro-nav-sync = 帳戶與同步
nyro-tabs-browsing = 分頁預覽、分組與瀏覽
nyro-search-details = 網址建議與搜尋捷徑
nyro-language-details = 瀏覽器語言、翻譯與字典
nyro-hardware-note = 關閉推薦的效能設定以變更此項。
nyro-memory = 釋放未使用的記憶體
nyro-memory-description = 清理 NYRO 與已開啟分頁佔用的記憶體。此操作可能會導致短暫停頓。
nyro-memory-release = 釋放記憶體
nyro-memory-running = 正在釋放記憶體…
nyro-memory-done = 完成。所有分頁保持開啟。
nyro-memory-error = 無法釋放記憶體。
nyro-audio-label = 分頁音訊指示器
nyro-audio-note = 點擊喇叭圖示以靜音該分頁。
nyro-audio-wave =
    .label = 細線波形
nyro-audio-strong =
    .label = 粗線波形
nyro-audio-badge =
    .label = 圓形圖示
nyro-audio-standard =
    .label = 預設
nyro-audio-animate = 動畫音訊波紋
nyro-audio-animate-note = 即使 Windows 動畫已降低，波紋仍會移動。
nyro-window-style = 顏色、視窗與間距
nyro-scheme = 瀏覽器配色方案
nyro-system =
    .label = 系統
nyro-light =
    .label = 淺色
nyro-dark =
    .label = 深色
nyro-auto =
    .label = 自動
nyro-raised = 頁面與分頁下方的陰影
nyro-dots = 三個彩色視窗控制按鈕
nyro-space-background = 目前工作區背景
nyro-pattern = 紋理
nyro-pattern-none =
    .label = 無
nyro-pattern-grain =
    .label = 顆粒
nyro-texture = 紋理強度
nyro-opacity = 背景顏色透明度
nyro-gap = 頁面周圍的邊距
nyro-radius = 圓角半徑
nyro-web-style = 網站顏色
nyro-layout-type-header = 側邊欄與分頁
nyro-layout-type = 網址列與分頁
nyro-layout-type-single = 在側邊欄中
nyro-layout-type-multiple = 網址置於頂部
nyro-layout-type-collapsed = 僅顯示圖示
nyro-newtab-top = 顯示時將新分頁按鈕置於頂部
nyro-clear-tabs = 顯示清除分頁按鈕
nyro-tab-scroll = 顯示滾動至選取分頁的按鈕
nyro-pin-bg = 在圖示後方顯示背景
nyro-address = 網址列與分割視圖
nyro-domain = 側邊欄中僅顯示網域
nyro-pane-bars = 為分割視圖中的每個分區使用獨立的工具列
nyro-full-url = 在這些工具列中顯示完整網址
nyro-tint = 著色分割視圖工具列
nyro-tint-description = 每個工具列採用其頁面顏色
nyro-autohide = 自動隱藏工具列
nyro-autohide-bar = 隱藏頂部工具列
nyro-autohide-both = 在視窗邊緣同時顯示兩列
nyro-autohide-move = 動畫側邊欄
nyro-autohide-motion-note = 即使縮減 Windows 動畫效果，此側邊欄仍會適用。
nyro-autohide-flash = 切換分頁時短暫顯示側邊欄
nyro-autohide-toast = 通知新背景分頁
nyro-backdrop-note = 僅在 Windows 支援此視窗的透明效果時可用。
nyro-native-error = 無法載入此區塊。請重新選擇以再次嘗試。
nyro-back = 返回
nyro-all-results = 搜尋網站、安全與帳號設定
nyro-extensions-menu-only = 僅在擴充功能選單中顯示擴充功能圖示
nyro-traffic = 顯示網路速度
nyro-traffic-note = ↓ 下載與 ↑ 上傳速度（所有 NYRO 視窗，單位 Mbit/s）。僅在啟用時測量。
nyro-sidebar = 側邊欄行為
nyro-fixed =
    .label = 一律顯示
nyro-overlay =
    .label = 覆蓋網頁
nyro-push =
    .label = 推開網頁
nyro-fixed-note = 分頁保持位於頁面旁側。
nyro-overlay-note = 在視窗邊緣，分頁會覆蓋頁面顯示。
nyro-push-note = 分頁將頁面移至側邊。頂部工具列保持固定。
nyro-fonts = 字體、文字大小與縮放
nyro-glass = 在視窗中使用 Windows 透明效果
nyro-autohide-bar-note = 僅在頂部網址列可用。

nyro-routes = 在 Spaces 中開啟連結
nyro-routes-external = 來自其他應用程式的連結
nyro-routes-recent = 最近的 Space
nyro-routes-add = 新增規則
nyro-routes-contains = 網址包含
nyro-routes-equal = 網址等於
nyro-routes-regex = 正規表示式
nyro-routes-match =
    .aria-label = 條件
nyro-routes-reference =
    .aria-label = 網址或模式
nyro-routes-target =
    .aria-label = 目標工作區
nyro-routes-save = 儲存
nyro-routes-remove = 移除
nyro-routes-invalid = 正規表示式無效。

nyro-backup = 移轉設定
nyro-backup-local = 將此設定檔的設定存為本機 JSON 檔案，或從檔案載入。
nyro-backup-excludes = 不含 Cookie、密碼、瀏覽紀錄與書籤。
nyro-backup-export = 匯出
nyro-backup-all = 選取所有群組
nyro-backup-home = 首頁
nyro-backup-width = 側邊欄寬度
nyro-backup-review = 請檢查變更，僅匯入信任的檔案。
nyro-backup-saved = 已儲存設定。
nyro-backup-error = 移轉失敗，請檢查檔案與所選項目。
nyro-backup-skipped = 已略過的項目（{ $count }）
nyro-backup-undo = 復原
nyro-backup-undone = 已復原匯入操作。
nyro-backup-optional = 個別選取
nyro-backup-delete = 結束時可能會刪除已儲存的資料。
nyro-backup-on = 開啟
nyro-backup-off = 關閉
nyro-backup-import-title = 匯入設定
nyro-backup-export-title = 匯出設定
nyro-backup-incomplete = 無法復原部分變更，請檢查設定。
nyro-show-tab-memory = 將滑鼠移到分頁上時顯示記憶體用量
