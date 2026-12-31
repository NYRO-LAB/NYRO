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

zen-settings-window-language = ภาษาของ { -brand-short-name }
zen-settings-window-language-note = การเปลี่ยนภาษาอาจทำให้เว็บไซต์ติดตามคุณได้ง่ายขึ้น
zen-settings-window-language-more =
    .label = ภาษาเพิ่มเติม…
zen-settings-window-website-languages = ภาษาที่ต้องการสำหรับเว็บไซต์
zen-settings-window-website-languages-button = เลือก…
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
nyro-dislikes = แสดงจำนวนไม่ชอบบน YouTube
nyro-dislikes-description = ค่าประมาณจาก Return YouTube Dislike ส่งรหัสของทุกวิดีโอที่คุณเปิดไปยัง returnyoutubedislikeapi.com ปิดอยู่ในหน้าต่างส่วนตัว
nyro-preview = รุ่นทดลอง · อัปเดตด้วยตนเอง
nyro-import = นำเข้าจาก Zen
nyro-preload = โหลดหน้าเว็บล่วงหน้า
nyro-preload-description = อนุญาตให้เว็บไซต์โหลดเนื้อหาที่เชื่อมโยงก่อนที่คุณคลิก
nyro-protection = แสดงโล่ป้องกันในแถบที่อยู่
nyro-protection-description = ดูตัวติดตามที่ถูกบล็อกและข้อยกเว้นสำหรับเว็บไซต์นี้
nyro-profiles = โปรไฟล์และนำเข้า
nyro-local = โปรไฟล์ของคุณ
nyro-new-profile = โปรไฟล์ใหม่
nyro-current = ใช้งานอยู่
nyro-switch = ตั้งเป็นค่าเริ่มต้น
nyro-profile-details =
    .aria-label = รายละเอียดของ "{ $name }"
    .title = รายละเอียดโปรไฟล์
nyro-rename = เปลี่ยนชื่อ
nyro-launch = เปิดในหน้าต่างใหม่
nyro-remove = ลบ…
nyro-folder-profile = โฟลเดอร์โปรไฟล์
nyro-folder-cache = โฟลเดอร์ท้องถิ่น
nyro-folder-open = เปิด
nyro-profile-in-use = โปรไฟล์นี้เปิดอยู่แล้ว
nyro-profile-protected = โปรไฟล์นี้ยังจำเป็นและไม่สามารถลบได้
nyro-profile-error = ไม่สามารถดำเนินการกับโปรไฟล์ได้
nyro-profile-conflict = รายการโปรไฟล์มีการเปลี่ยนแปลง โปรดเริ่ม NYRO ใหม่เพื่อรีเฟรช
nyro-restart-group = เริ่มใหม่
nyro-restart-nyro = ใช้กับหน้าต่างที่เปิดอยู่ทั้งหมด
nyro-restart-safe = โดยไม่ใช้ส่วนขยาย…
nyro-restart = เริ่มใหม่
nyro-switched = ออกจากระบบ NYRO ทั้งหมดและเปิดอีกครั้งเพื่อใช้ "{ $name }"
nyro-source-label = โปรไฟล์ Zen
nyro-standard = ค่าเริ่มต้น
nyro-target = นำเข้าโปรไฟล์ค่าเริ่มต้นของ NYRO ของคุณ
nyro-target-description = เพิ่มข้อมูลโดยไม่แทนที่ข้อมูลของคุณ โค้กี้และการเข้าสู่ระบบยังคงแยกกัน
nyro-data = เลือกข้อมูล…
nyro-instructions = ปิด Zen และเลือกสิ่งที่ต้องการนำมาจาก "{ $name }"
nyro-no-source = ไม่พบโปรไฟล์ Zen โปรดเลือกโฟลเดอร์ด้วยตนเอง
nyro-choose = เลือกโฟลเดอร์…
nyro-bookmarks = ที่คั่นหน้าและโฟลเดอร์
nyro-history = ประวัติการเรียกดู
nyro-spaces = พื้นที่ทำงาน แท็บที่ปักหมุด และแท็บเว็บที่เปิดอยู่
nyro-spaces-description = ใช้งานได้หลังจากรีสตาร์ทแล้ว ที่อยู่เว็บอาจมีข้อมูลส่วนตัว เบราว์เซอร์อาจโหลดหน้าเหล่านี้เมื่อเริ่มต้นใช้งาน
nyro-appearance = สี เกรน แถบเครื่องมือ และตำแหน่งแท็บ
nyro-excluded = คุณยังคงเข้าสู่ระบบบัญชีของคุณใน NYRO โค้กกี้ รหัสผ่าน ข้อมูลแบบฟอร์ม และที่เก็บข้อมูลจากเว็บไซต์ใน Zen จะไม่ถูกนำเข้า
nyro-passwords = รหัสผ่านที่บันทึกไว้
nyro-passwords-note = นำเข้ารหัสผ่านแยกต่างหากจากไฟล์ รหัสผ่านในไฟล์ CSV สามารถอ่านเป็นข้อความธรรมดาได้
nyro-password-manager = จัดการรหัสผ่าน
nyro-cancel = ยกเลิก
nyro-start = นำเข้า
nyro-confirm = ยืนยันการเลือก
nyro-summary = ต้องการนำเข้าข้อมูลที่เลือกเข้าสู่โปรไฟล์เริ่มต้นของคุณ "{ $target }" หรือไม่ รายการที่มีอยู่จะคงไว้ การตั้งค่าที่เลือกจะแทนที่การตั้งค่าที่สอดคล้องกันใน NYRO
nyro-working = กำลังนำเข้าข้อมูล…
nyro-done = นำเข้าเสร็จสมบูรณ์ บางการตั้งค่าจะมีผลหลังจากรีสตาร์ท
nyro-done-spaces = เตรียมการนำเข้าแล้ว ปิด NYRO แล้วเปิดใหม่เพื่อดูพื้นที่ทำงานและแท็บของคุณ
nyro-nothing = ไม่พบรายการใหม่หรือการตั้งค่าที่ตรงกัน
nyro-close = ปิด
nyro-invalid = เลือกโฟลเดอร์โปรไฟล์ Zen แบบท้องถิ่น
nyro-busy = ปิด Zen และหน้าต่างโปรไฟล์อื่น แล้วลองอีกครั้ง
nyro-wrong-profile = เปิดโปรไฟล์ NYRO เริ่มต้นของคุณก่อน หากคุณเพิ่งเลือกแล้ว ให้รีสตาร์ท NYRO
nyro-pending = การนำเข้าพื้นที่ทำงานกำลังรออยู่ กรุณารีสตาร์ท NYRO ก่อน
nyro-missing = โปรไฟล์ขาดข้อมูลบางส่วนที่เลือกไว้ เปลี่ยนการเลือกของคุณ
nyro-failed = ไม่สามารถนำเข้าข้อมูลได้ รายการที่เพิ่มไว้แล้วจะคงไว้ ตรวจสอบสิทธิ์การเข้าถึงโฟลเดอร์และพื้นที่ว่าง
nyro-nav-appearance = รูปลักษณ์
nyro-nav-advanced = การควบคุมและประสิทธิภาพ
nyro-nav-links = ลิงก์และตัวอย่าง
nyro-nav-home = หน้าแรกและแท็บใหม่
nyro-nav-files = การดาวน์โหลดและไฟล์
nyro-nav-privacy = ความเป็นส่วนตัวและความปลอดภัย
nyro-nav-passwords = รหัสผ่านและการเติมอัตโนมัติ
nyro-nav-permissions = สิทธิ์และข้อมูลเว็บไซต์
nyro-nav-accessibility = การเข้าถึงได้
nyro-nav-sync = บัญชีและการซิงค์
nyro-tabs-browsing = ตัวอย่างแท็บ กลุ่ม และการเรียกดู
nyro-search-details = คำแนะนำที่อยู่และลัดค้นหา
nyro-language-details = ภาษาเบราว์เซอร์ การแปลและพจนานุกรม
nyro-hardware-note = ปิดการตั้งค่าประสิทธิภาพที่แนะนำเพื่อแก้ไขสิ่งนี้
nyro-memory = คืนหน่วยความจำที่ไม่ได้ใช้
nyro-memory-description = คืนหน่วยความจำของ NYRO และแท็บที่เปิดอยู่ อาจทำให้หยุดชั่วครู่
nyro-memory-release = คืนหน่วยความจำ
nyro-memory-running = กำลังปล่อยหน่วยความจำ…
nyro-memory-done = เสร็จสิ้น แท็บทั้งหมดยังคงเปิดอยู่
nyro-memory-error = ไม่สามารถปล่อยหน่วยความจำได้
nyro-audio-label = ตัวบ่งชี้เสียงแท็บ
nyro-audio-note = คลิกลำโพงเพื่อปิดเสียงแท็บ
nyro-audio-wave =
    .label = คลื่นบาง
nyro-audio-strong =
    .label = คลื่นเด่นชัด
nyro-audio-badge =
    .label = ไอคอนกลม
nyro-audio-standard =
    .label = ค่าเริ่มต้น
nyro-audio-animate = ทำให้คลื่นเสียงเคลื่อนไหว
nyro-audio-animate-note = คลื่นจะเคลื่อนไหวแม้ว่าภาพเคลื่อนไหวของ Windows จะลดลง
nyro-window-style = สี หน้าต่าง และระยะห่าง
nyro-scheme = ชุดสีของเบราว์เซอร์
nyro-system =
    .label = ระบบ
nyro-light =
    .label = สว่าง
nyro-dark =
    .label = มืด
nyro-auto =
    .label = อัตโนมัติ
nyro-raised = เงาใต้หน้าเว็บและแท็บที่ใช้งานอยู่
nyro-dots = ปุ่มควบคุมหน้าต่างสามสี
nyro-space-background = พื้นหลังของพื้นที่ทำงานปัจจุบัน
nyro-pattern = พื้นผิว
nyro-pattern-none =
    .label = ไม่มี
nyro-pattern-grain =
    .label = เกรน
nyro-texture = ความเข้มข้นของพื้นผิว
nyro-opacity = ความโปร่งใสของสีพื้นหลัง
nyro-gap = ขอบรอบหน้าเว็บ
nyro-radius = รัศมีมุม
nyro-web-style = สีของเว็บไซต์
nyro-layout-type-header = แถบด้านข้างและแท็บ
nyro-layout-type = แถบที่อยู่และแท็บ
nyro-layout-type-single = ในแถบด้านข้าง
nyro-layout-type-multiple = ที่อยู่ด้านบนสุด
nyro-layout-type-collapsed = เฉพาะไอคอน
nyro-newtab-top = วางปุ่มแท็บใหม่ไว้ด้านบนเมื่อแสดง
nyro-clear-tabs = แสดงปุ่มล้างแท็บ
nyro-tab-scroll = แสดงปุ่มสำหรับเลื่อนไปยังแท็บที่เลือก
nyro-pin-bg = แสดงพื้นหลังด้านหลังไอคอนของเว็บไซต์โปรด
nyro-address = แถบที่อยู่และมุมมองแบ่งครึ่ง
nyro-domain = แสดงเฉพาะโดเมนในแถบด้านข้าง
nyro-pane-bars = ใช้แถบเครื่องมือแยกต่างหากสำหรับแต่ละส่วนในมุมมองแบ่งครึ่ง
nyro-full-url = แสดง URL เต็มรูปแบบในแถบเครื่องมือเหล่านี้
nyro-tint = ปรับสีแถบเครื่องมือในมุมมองแบ่งครึ่ง
nyro-tint-description = แต่ละแถบเครื่องมือใช้สีของหน้าเว็บของมัน
nyro-autohide = ซ่อนแถบเครื่องมืออัตโนมัติ
nyro-autohide-bar = ซ่อนแถบเครื่องมือด้านบน
nyro-autohide-both = แสดงแถบทั้งสองพร้อมกันที่ขอบหน้าต่าง
nyro-autohide-move = ทำให้แถบด้านข้างเคลื่อนไหว
nyro-autohide-motion-note = ใช้กับแถบด้านข้างนี้แม้จะลดการเคลื่อนไหวของ Windows
nyro-autohide-flash = แสดงแถบด้านข้างชั่วคราวเมื่อสลับแท็บ
nyro-autohide-toast = แจ้งเตือนเกี่ยวกับแท็บพื้นหลังใหม่
nyro-backdrop-note = ใช้ได้เมื่อ Windows รองรับความโปร่งใสสำหรับหน้าต่างนี้
nyro-native-error = ไม่สามารถโหลดส่วนนี้ได้ โปรดเลือกอีกครั้งเพื่อลองใหม่
nyro-back = ย้อนกลับ
nyro-all-results = ค้นหาเว็บไซต์ การตั้งค่าความปลอดภัยและบัญชีด้วย
nyro-extensions-menu-only = แสดงไอคอนส่วนขยายเฉพาะในเมนูส่วนขยาย
nyro-traffic = แสดงความเร็วเครือข่าย
nyro-traffic-note = ↓ ดาวน์โหลดและ ↑ อัปโหลดความเร็วผ่านหน้าต่าง NYRO ทั้งหมด (Mbit/s) วัดเฉพาะเมื่อเปิดใช้งาน
nyro-sidebar = พฤติกรรมแถบด้านข้าง
nyro-fixed =
    .label = แสดงเสมอ
nyro-overlay =
    .label = แสดงทับหน้าเว็บ
nyro-push =
    .label = เลื่อนหน้าเว็บไปด้านข้าง
nyro-fixed-note = แท็บยังคงอยู่ถัดจากหน้าเว็บ
nyro-overlay-note = ที่ขอบหน้าต่าง แท็บปรากฏทับหน้าเว็บ
nyro-push-note = แท็บเลื่อนหน้าเว็บไปด้านข้าง แถบเครื่องมือด้านบนคงที่
nyro-fonts = ฟอนต์ ขนาดตัวอักษร และการซูม
nyro-glass = ใช้ความโปร่งใสของ Windows ในหน้าต่าง
nyro-autohide-bar-note = ใช้ได้เมื่อมีแถบที่อยู่ด้านบน

nyro-routes = เปิดลิงก์ใน Space
nyro-routes-external = ลิงก์จากแอปอื่น
nyro-routes-recent = Space ล่าสุด
nyro-routes-add = เพิ่มกฎ
nyro-routes-contains = URL มี
nyro-routes-equal = URL เท่ากับ
nyro-routes-regex = นิพจน์ปกติ
nyro-routes-match =
    .aria-label = เงื่อนไข
nyro-routes-reference =
    .aria-label = ที่อยู่หรือรูปแบบ
nyro-routes-target =
    .aria-label = พื้นที่ทำงานปลายทาง
nyro-routes-save = บันทึก
nyro-routes-remove = เอาออก
nyro-routes-invalid = นิพจน์ปกติไม่ถูกต้อง

nyro-backup = โอนการตั้งค่า
nyro-backup-local = บันทึกหรือโหลดการตั้งค่าของโปรไฟล์นี้ด้วยไฟล์ JSON ในเครื่อง
nyro-backup-excludes = ไม่รวมคุกกี้ รหัสผ่าน ประวัติ และที่คั่นหน้า
nyro-backup-export = ส่งออก
nyro-backup-all = เลือกทุกกลุ่ม
nyro-backup-home = หน้าแรก
nyro-backup-width = ความกว้างของแถบด้านข้าง
nyro-backup-review = ตรวจสอบการเปลี่ยนแปลง นำเข้าเฉพาะไฟล์ที่คุณเชื่อถือ
nyro-backup-saved = บันทึกการตั้งค่าแล้ว
nyro-backup-error = โอนไม่สำเร็จ โปรดตรวจสอบไฟล์และรายการที่เลือก
nyro-backup-skipped = รายการที่ข้าม ({ $count })
nyro-backup-undo = เลิกทำ
nyro-backup-undone = เลิกทำการนำเข้าแล้ว
nyro-backup-optional = เลือกทีละรายการ
nyro-backup-delete = อาจลบข้อมูลที่บันทึกไว้เมื่อออก
nyro-backup-on = เปิด
nyro-backup-off = ปิด
nyro-backup-import-title = นำเข้าการตั้งค่า
nyro-backup-export-title = ส่งออกการตั้งค่า
nyro-backup-incomplete = เลิกทำการเปลี่ยนแปลงบางรายการไม่ได้ โปรดตรวจสอบการตั้งค่า
nyro-show-tab-memory = แสดงการใช้หน่วยความจำเมื่อวางเมาส์เหนือแท็บ
