# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

zen-settings-window-title = 
    .title = 設定
zen-settings-window-restart-note = { -brand-short-name } の再起動後に反映されます

## Sidebar

zen-settings-window-pane-general = 一般
zen-settings-window-pane-appearance = 外観
zen-settings-window-pane-tabs = タブ
zen-settings-window-pane-integrations = Integrations
zen-settings-window-pane-containers = コンテナー
zen-settings-window-pane-links = リンク
zen-settings-window-pane-search = 検索
zen-settings-window-pane-language = 言語
zen-settings-window-pane-shortcuts = ショートカットキー
zen-settings-window-pane-advanced = 詳細設定
zen-settings-window-filter = 
    .placeholder = 検索
zen-settings-window-filter-results = 検索結果
zen-settings-window-filter-no-results = 検索条件に一致する設定はありません。
zen-settings-window-filter-more = その他の設定で検索する
zen-settings-window-link-privacy = プライバシーとセキュリティ
zen-settings-window-link-passwords = パスワードと自動入力
zen-settings-window-link-permissions = 権限
zen-settings-window-link-accessibility = アクセシビリティ
zen-settings-window-link-mods = Zen Mods
zen-settings-window-link-more = その他の設定
zen-settings-window-link-donate = 寄付
zen-settings-window-link-about = { -brand-short-name } について

## General

zen-settings-window-default-browser = { -brand-short-name } works best as your default browser
zen-settings-window-default-browser-button = { -brand-short-name } を既定のブラウザーに設定する
zen-settings-window-startup-header = 起動
zen-settings-window-launch-on-login = コンピュータ起動時に自動で { -brand-short-name } を開く
zen-settings-window-restore-session = アプリの起動時に前回のウィンドウとタブを開く
zen-settings-window-continue-where-left-off = 中断したところから再開する
zen-settings-window-check-default-browser = { -brand-short-name } が既定のブラウザーかどうかを常に確認する
zen-settings-window-downloads-header = ダウンロード
zen-settings-window-download-location = ダウンロードする場所
zen-settings-window-download-location-other = 
    .label = 追加…
zen-settings-window-download-location-ask = 
    .label = 毎回尋ねる
zen-settings-window-download-location-picker = ダウンロードフォルダを選択
zen-settings-window-updates-header = アップデート
zen-settings-window-update-version = バージョン { $version }
zen-settings-window-update-check = アップデートを確認…
zen-settings-window-update-history = 更新履歴
zen-settings-window-update-history-button = 表示…

## Appearance

zen-settings-window-layout-header = レイアウト
zen-settings-window-layout = ツールバーのレイアウト
zen-settings-window-layout-single = サイドバーのみ
zen-settings-window-layout-multiple = サイドバーと上部ツールバー
zen-settings-window-layout-collapsed = 折りたたまれたサイドバー
zen-settings-window-tabs-right = タブバーを右側に表示する
zen-settings-window-newtab-button = 「新しいタブ」ボタンを表示する
zen-settings-window-newtab-button-top = 「新しいタブ」ボタンを一番上に表示
zen-settings-window-toolbar-tint = Tint pane toolbars with the page color
zen-settings-window-toolbar-tint-description = In split view, each pane’s toolbar takes the color of its page.
zen-settings-window-backdrop-header = ウィンドウ
zen-settings-window-backdrop = ウィンドウの背景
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

zen-settings-window-language = { -brand-short-name } の言語
zen-settings-window-language-note = 言語を変更すると、ウェブサイトから追跡されやすくなる可能性があります。
zen-settings-window-language-more =
    .label = 他の言語…
zen-settings-window-website-languages = ウェブサイトの優先言語
zen-settings-window-website-languages-button = 選択…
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
nyro-dislikes = YouTube で低評価数を表示
nyro-dislikes-description = Return YouTube Dislike による推定値です。開いた動画の ID を returnyoutubedislikeapi.com に送信します。プライベートウィンドウでは動作しません。
nyro-preview = プレビュー版 · 手動更新
nyro-import = Zen からインポート
nyro-preload = ページをプリロード
nyro-preload-description = クリックする前に、サイトがリンクされたコンテンツをロードできるようにします。
nyro-protection = アドレスバーにシールドを表示
nyro-protection-description = ブロックされたトラッカーと、このウェブサイトの例外を確認します。
nyro-profiles = プロファイルとインポート
nyro-local = プロファイル
nyro-new-profile = 新しいプロファイル
nyro-current = アクティブ
nyro-switch = デフォルトに設定
nyro-profile-details =
    .aria-label = 「{ $name }」の詳細
    .title = プロファイル詳細
nyro-rename = 名前を変更
nyro-launch = 新しいウィンドウで開く
nyro-remove = 削除…
nyro-folder-profile = プロファイルフォルダー
nyro-folder-cache = ローカルフォルダー
nyro-folder-open = 開く
nyro-profile-in-use = このプロファイルは既に開かれています。
nyro-profile-protected = このプロファイルは引き続き必要であり、削除できません。
nyro-profile-error = プロファイルの操作が完了できませんでした。
nyro-profile-conflict = プロファイルリストが変更されました。NYRO を再起動して更新してください。
nyro-restart-group = 再起動
nyro-restart-nyro = すべての開いているウィンドウに適用されます
nyro-restart-safe = 拡張機能なし…
nyro-restart = 再起動
nyro-switched = 「{ $name }」を使用するには、NYRO を完全に終了し、再度開いてください。
nyro-source-label = Zen プロファイル
nyro-standard = デフォルト
nyro-target = デフォルトの NYRO プロファイルにインポート
nyro-target-description = データを追加し、既存のデータを置換しません。クッキーとサインインは別々に保持されます。
nyro-data = データを選択…
nyro-instructions = Zen を終了し、「{ $name }」からインポートする項目を選択してください。
nyro-no-source = Zen プロファイルが見つかりません。手動でフォルダーを選択してください。
nyro-choose = 閲覧…
nyro-bookmarks = ブックマークとフォルダー
nyro-history = 閲覧履歴
nyro-spaces = ワークスペース、ピン留めタブ、および開いているウェブタブ
nyro-spaces-description = 再起動後に利用可能です。ウェブアドレスには個人情報が含まれており、起動時に読み込まれる可能性があります。
nyro-appearance = 色、粒状感、ツールバー、およびタブの位置
nyro-excluded = あなたの NYRO サインインはそのまま残ります。このインポートは常に Zen クッキー、パスワード、フォームデータ、およびウェブサイトのストレージを除外します。
nyro-passwords = 保存されたパスワード
nyro-passwords-note = ファイルから別々にインポートします。CSV ファイルには明記されたパスワードが含まれています。
nyro-password-manager = パスワードマネージャー
nyro-cancel = キャンセル
nyro-start = インポート
nyro-confirm = 選択を確認します
nyro-summary = デフォルトのプロファイル「{ $target }」にこの選択をインポートしますか？既存の項目は保持されます。選択された設定は対応する NYRO 値を置き換えます。
nyro-working = データのインポート中…
nyro-done = インポート完了。一部の設定は再起動後に有効になります。
nyro-done-spaces = インポート準備完了。ワークスペースとタブを確認するには、NYRO を閉じて再度開いてください。
nyro-nothing = 新しい項目や一致する設定は見つかりませんでした。
nyro-close = 閉じる
nyro-invalid = ローカルの Zen プロファイルフォルダーを選択します。
nyro-busy = Zen および他のプロファイルウィンドウを閉じて、再度お試しください。
nyro-wrong-profile = まずデフォルトの NYRO プロファイルを開いてください。もし今選択した場合は、NYRO を再起動してください。
nyro-pending = ワークスペースのインポートが待機中です。まず NYRO を再起動してください。
nyro-missing = プロファイルには選択されたデータの一部が不足しています。選択を変更してください。
nyro-failed = インポートが完了できませんでした。既に追加された項目は保持されます。フォルダーの権限と利用可能なスペースを確認してください。
nyro-nav-appearance = 外観
nyro-nav-advanced = コントロールとパフォーマンス
nyro-nav-links = リンクとプレビュー
nyro-nav-home = ホームと新しいタブ
nyro-nav-files = ダウンロードとファイル
nyro-nav-privacy = プライバシーとセキュリティ
nyro-nav-passwords = パスワードと自動入力
nyro-nav-permissions = 権限とサイトデータ
nyro-nav-accessibility = アクセシビリティ
nyro-nav-sync = アカウントと同期
nyro-tabs-browsing = タブプレビュー、グループ化、閲覧
nyro-search-details = アドレス提案と検索ショートカット
nyro-language-details = ブラウザ言語、翻訳と辞書
nyro-hardware-note = 推奨パフォーマンス設定をオフにして変更します。
nyro-memory = 未使用のメモリーを解放
nyro-memory-description = NYRO と開いているタブのメモリーを解放します。動作が一時的に止まることがあります。
nyro-memory-release = メモリーを解放
nyro-memory-running = メモリーを解放しています…
nyro-memory-done = 完了しました。すべてのタブが保持されます。
nyro-memory-error = メモリーを解放できませんでした。
nyro-audio-label = タブオーディオインジケーター
nyro-audio-note = スピーカーをクリックしてタブをミュートします。
nyro-audio-wave =
    .label = 細い波形
nyro-audio-strong =
    .label = 太い波形
nyro-audio-badge =
    .label = 丸いアイコン
nyro-audio-standard =
    .label = デフォルト
nyro-audio-animate = オーディオ波形をアニメーション化
nyro-audio-animate-note = Windows アニメーションが軽減されていても波形が動きます。
nyro-window-style = カラー、ウィンドウと間隔
nyro-scheme = ブラウザカラーテーマ
nyro-system =
    .label = システム
nyro-light =
    .label = ライト
nyro-dark =
    .label = ダーク
nyro-auto =
    .label = 自動
nyro-raised = ページとアクティブなタブの下の影
nyro-dots = 3 色のウィンドウ操作ボタン
nyro-space-background = 現在のワークスペースの背景
nyro-pattern = テクスチャ
nyro-pattern-none =
    .label = なし
nyro-pattern-grain =
    .label = 粒状感
nyro-texture = テクスチャの強度
nyro-opacity = 背景色の不透明度
nyro-gap = ページの周りの余白
nyro-radius = 角の半径
nyro-web-style = ウェブサイトの色
nyro-layout-type-header = サイドバーとタブ
nyro-layout-type = アドレスバーとタブ
nyro-layout-type-single = サイドバー内
nyro-layout-type-multiple = 上部にアドレスを表示
nyro-layout-type-collapsed = アイコンのみ
nyro-newtab-top = 表示されたときに新しいタブボタンを上部に配置
nyro-clear-tabs = タブをクリアするボタンを表示
nyro-tab-scroll = 選択されたタブへスクロールするボタンを表示
nyro-pin-bg = アイコンの背後に背景を表示
nyro-address = アドレスバーと分割表示
nyro-domain = サイドバーにドメインのみを表示
nyro-pane-bars = 分割表示の各パネルに別々のツールバーを使用
nyro-full-url = これらのツールバーに完全な URL を表示
nyro-tint = 分割表示のツールバーを着色
nyro-tint-description = 各ツールバーは、そのページの色を取得します
nyro-autohide = ツールバーを自動的に非表示にする
nyro-autohide-bar = トップのツールバーを隠す
nyro-autohide-both = ウィンドウの端で両方のバーを同時に表示
nyro-autohide-move = サイドバーをアニメーション化
nyro-autohide-motion-note = Windows のアニメーションが軽減されていても、このサイドバーには適用されます
nyro-autohide-flash = タブを切り替える際に、サイドバーを一時的に表示
nyro-autohide-toast = 新しいバックグラウンドタブについて通知
nyro-backdrop-note = このウィンドウに対して Windows が透過性をサポートしている場合のみ利用可能
nyro-native-error = このセクションは読み込めませんでした。もう一度選択して再試行してください
nyro-back = 戻る
nyro-all-results = ウェブサイト、セキュリティ、アカウント設定も検索
nyro-extensions-menu-only = 拡張機能アイコンは拡張機能メニュー内のみ表示
nyro-traffic = ネットワーク速度を表示
nyro-traffic-note = ↓ダウンロードと↑アップロード速度をすべての NYRO ウィンドウで表示（Mbit/s）。有効になっている場合のみ測定されます
nyro-sidebar = サイドバーの動作
nyro-fixed =
    .label = 常に表示
nyro-overlay =
    .label = ページに重ねる
nyro-push =
    .label = ページを横にずらす
nyro-fixed-note = タブはページに隣接して表示されます
nyro-overlay-note = ウィンドウの端では、タブはページの上に表示されます
nyro-push-note = タブはページを横に移動させます。トップのツールバーは固定されます
nyro-fonts = フォント、文字サイズ、ズーム
nyro-glass = ウィンドウに Windows の透過性を適用
nyro-autohide-bar-note = トップのアドレスバーがある場合のみ利用可能

nyro-routes = リンクを Spaces で開く
nyro-routes-external = 他のアプリからのリンク
nyro-routes-recent = 最新の Space
nyro-routes-add = ルールを追加
nyro-routes-contains = URL に含まれる
nyro-routes-equal = URL が等しい
nyro-routes-regex = 正規表現
nyro-routes-match =
    .aria-label = 条件
nyro-routes-reference =
    .aria-label = アドレスまたはパターン
nyro-routes-target =
    .aria-label = 宛先のワークスペース
nyro-routes-save = 保存
nyro-routes-remove = 削除
nyro-routes-invalid = 正規表現が無効です。

nyro-backup = 設定の移行
nyro-backup-local = このプロファイルの設定をローカルの JSON ファイルに保存したり、ファイルから読み込んだりできます。
nyro-backup-excludes = Cookie、パスワード、履歴、ブックマークは含まれません。
nyro-backup-export = エクスポート
nyro-backup-all = すべてのグループを選択
nyro-backup-home = ホームページ
nyro-backup-width = サイドバーの幅
nyro-backup-review = 変更内容を確認してください。信頼できるファイルのみインポートしてください。
nyro-backup-saved = 設定を保存しました。
nyro-backup-error = 移行に失敗しました。ファイルと選択内容を確認してください。
nyro-backup-skipped = スキップした項目 ({ $count })
nyro-backup-undo = 元に戻す
nyro-backup-undone = インポートを取り消しました。
nyro-backup-optional = 個別に選択
nyro-backup-delete = 終了時に保存済みデータが削除される場合があります。
nyro-backup-on = オン
nyro-backup-off = オフ
nyro-backup-import-title = 設定をインポート
nyro-backup-export-title = 設定をエクスポート
nyro-backup-incomplete = 一部の変更を元に戻せませんでした。設定を確認してください。
nyro-show-tab-memory = タブにマウスポインターを合わせたときにメモリ使用量を表示する
