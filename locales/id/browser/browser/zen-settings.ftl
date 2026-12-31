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

zen-settings-window-language = Bahasa { -brand-short-name }
zen-settings-window-language-note = Mengubah bahasa dapat memudahkan situs web melacak Anda.
zen-settings-window-language-more =
    .label = Bahasa lainnya…
zen-settings-window-website-languages = Bahasa pilihan untuk situs web
zen-settings-window-website-languages-button = Pilih…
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
nyro-dislikes = Tampilkan jumlah tidak suka di YouTube
nyro-dislikes-description = Perkiraan dari Return YouTube Dislike. Mengirim ID setiap video yang Anda buka ke returnyoutubedislikeapi.com. Nonaktif di jendela pribadi.
nyro-preview = Versi pratinjau · Pembaruan manual
nyro-import = Impor dari Zen
nyro-preload = Pramuat halaman
nyro-preload-description = Izinkan situs memuat konten yang terhubung sebelum Anda mengklik.
nyro-protection = Tampilkan perisai di bilah alamat
nyro-protection-description = Lihat pelacak mana yang diblokir dan pengecualian untuk situs web ini.
nyro-profiles = Profil & Impor
nyro-local = Profil Anda
nyro-new-profile = Profil baru
nyro-current = Aktif
nyro-switch = Jadikan bawaan
nyro-profile-details =
    .aria-label = Detail untuk "{ $name }"
    .title = Detail profil
nyro-rename = Ubah nama
nyro-launch = Buka di jendela baru
nyro-remove = Hapus…
nyro-folder-profile = Folder profil
nyro-folder-cache = Folder lokal
nyro-folder-open = Buka
nyro-profile-in-use = Profil ini sudah terbuka.
nyro-profile-protected = Profil ini masih diperlukan dan tidak dapat dihapus.
nyro-profile-error = Aksi profil tidak dapat diselesaikan.
nyro-profile-conflict = Daftar profil telah berubah. Mulai ulang NYRO untuk memperbaruinya.
nyro-restart-group = Mulai ulang
nyro-restart-nyro = Berlaku untuk semua jendela terbuka
nyro-restart-safe = Tanpa ekstensi…
nyro-restart = Mulai ulang
nyro-switched = Keluar NYRO sepenuhnya dan buka lagi untuk menggunakan "{ $name }".
nyro-source-label = Profil Zen
nyro-standard = Bawaan
nyro-target = Impor ke profil default NYRO Anda
nyro-target-description = Menambahkan data tanpa menggantikan yang Anda miliki. Cookies dan login tetap terpisah.
nyro-data = Pilih data…
nyro-instructions = Tutup Zen dan pilih apa yang akan diambil dari "{ $name }".
nyro-no-source = Tidak ada profil Zen ditemukan. Pilih folder secara manual.
nyro-choose = Jelajah…
nyro-bookmarks = Markah dan folder
nyro-history = Riwayat penjelajahan
nyro-spaces = Ruang kerja, tab yang di-pin, dan tab web yang terbuka
nyro-spaces-description = Dapat digunakan setelah restart. Alamat web dapat berisi data pribadi. Browser mungkin memuat halaman ini saat startup.
nyro-appearance = Warna, butiran, bilah alat, dan posisi tab
nyro-excluded = Anda tetap masuk ke akun Anda di NYRO. Cookies, kata sandi, data formulir, dan penyimpanan situs web dari Zen tidak pernah diimpor.
nyro-passwords = Kata sandi yang disimpan
nyro-passwords-note = Impor kata sandi secara terpisah dari file. Kata sandi dalam file CSV dapat dibaca sebagai teks biasa.
nyro-password-manager = Manajer kata sandi
nyro-cancel = Batal
nyro-start = Impor
nyro-confirm = Konfirmasi pilihan
nyro-summary = Impor data yang dipilih ke profil default Anda "{ $target }"? Entri yang ada akan tetap dipertahankan. Pengaturan yang dipilih akan menggantikan pengaturan yang sesuai di NYRO.
nyro-working = Mem impor data…
nyro-done = Impor selesai. Beberapa pengaturan berlaku setelah restart.
nyro-done-spaces = Impor siap. Keluar dari NYRO dan buka lagi untuk melihat ruang kerja dan tab Anda.
nyro-nothing = Tidak ada entri baru atau pengaturan yang cocok ditemukan.
nyro-close = Tutup
nyro-invalid = Pilih folder profil Zen lokal.
nyro-busy = Tutup Zen dan jendela profil lainnya, lalu coba lagi.
nyro-wrong-profile = Buka profil NYRO default terlebih dahulu. Jika baru saja dipilih, restart NYRO.
nyro-pending = Impor ruang kerja sedang menunggu. Restart NYRO terlebih dahulu.
nyro-missing = Profil kurang sebagian dari data yang dipilih. Ubah pilihan Anda.
nyro-failed = Impor tidak dapat diselesaikan. Entri yang sudah ditambahkan akan tetap dipertahankan. Periksa izin folder dan ruang yang tersedia.
nyro-nav-appearance = Tampilan
nyro-nav-advanced = Kontrol & kinerja
nyro-nav-links = Tautan & pratinjau
nyro-nav-home = Beranda & tab baru
nyro-nav-files = Unduhan & file
nyro-nav-privacy = Privasi & keamanan
nyro-nav-passwords = Kata sandi dan pengisian otomatis
nyro-nav-permissions = Izin & data situs
nyro-nav-accessibility = Aksesibilitas
nyro-nav-sync = Akun & sinkronisasi
nyro-tabs-browsing = Pratinjau tab, grup, dan penjelajahan
nyro-search-details = Usulan alamat dan pintasan pencarian
nyro-language-details = Bahasa browser, terjemahan, dan kamus
nyro-hardware-note = Matikan pengaturan kinerja yang disarankan untuk mengubah ini.
nyro-memory = Bebaskan memori yang tidak digunakan
nyro-memory-description = Membebaskan memori NYRO dan tab yang terbuka. Mungkin terjadi jeda singkat.
nyro-memory-release = Bebaskan memori
nyro-memory-running = Membebaskan memori…
nyro-memory-done = Selesai. Semua tab tetap terbuka.
nyro-memory-error = Tidak dapat melepaskan memori.
nyro-audio-label = Indikator audio tab
nyro-audio-note = Klik speaker untuk mematikan suara tab.
nyro-audio-wave =
    .label = Gelombang halus
nyro-audio-strong =
    .label = Gelombang tegas
nyro-audio-badge =
    .label = Ikon bulat
nyro-audio-standard =
    .label = Bawaan
nyro-audio-animate = Animasikan gelombang audio
nyro-audio-animate-note = Gelombang bergerak bahkan ketika animasi Windows dikurangi.
nyro-window-style = Warna, jendela, dan jarak antar elemen
nyro-scheme = Skema warna browser
nyro-system =
    .label = Sistem
nyro-light =
    .label = Terang
nyro-dark =
    .label = Gelap
nyro-auto =
    .label = Otomatis
nyro-raised = Bayangan di bawah halaman dan tab aktif
nyro-dots = Tiga tombol jendela berwarna
nyro-space-background = Latar belakang ruang kerja saat ini
nyro-pattern = Tekstur
nyro-pattern-none =
    .label = Tidak ada
nyro-pattern-grain =
    .label = Butiran
nyro-texture = Intensitas tekstur
nyro-opacity = Opasitas warna latar belakang
nyro-gap = Margin di sekitar halaman
nyro-radius = Jari-jari sudut
nyro-web-style = Warna website
nyro-layout-type-header = Bilah samping dan tab
nyro-layout-type = Bilah alamat dan tab
nyro-layout-type-single = Di bilah samping
nyro-layout-type-multiple = Alamat di bagian atas
nyro-layout-type-collapsed = Hanya ikon
nyro-newtab-top = Letakkan tombol tab baru di bagian atas saat ditampilkan
nyro-clear-tabs = Tampilkan tombol hapus tab
nyro-tab-scroll = Tampilkan tombol untuk menggulir ke tab yang dipilih
nyro-pin-bg = Tampilkan latar belakang di belakang ikon situs favorit
nyro-address = Bilah alamat dan tampilan terbagi
nyro-domain = Hanya tampilkan domain di bilah samping
nyro-pane-bars = Gunakan bilah alat terpisah untuk setiap panel dalam tampilan terbagi
nyro-full-url = Tampilkan URL lengkap di bilah alat ini
nyro-tint = Warnai bilah alat tampilan terbagi
nyro-tint-description = Setiap bilah alat mengambil warna dari halamannya
nyro-autohide = Sembunyikan bilah alat secara otomatis
nyro-autohide-bar = Sembunyikan bilah alat atas
nyro-autohide-both = Tampilkan kedua bilah bersama di tepi jendela
nyro-autohide-move = Animasikan bilah samping
nyro-autohide-motion-note = Terapkan pada bilah samping ini bahkan ketika animasi Windows dikurangi.
nyro-autohide-flash = Tampilkan bilah samping sebentar saat mengganti tab
nyro-autohide-toast = Beritahu tentang tab latar belakang baru
nyro-backdrop-note = Tersedia ketika Windows mendukung transparansi untuk jendela ini.
nyro-native-error = Bagian ini tidak dapat dimuat. Pilih lagi untuk mencoba ulang.
nyro-back = Kembali
nyro-all-results = Cari situs web, pengaturan keamanan dan akun juga
nyro-extensions-menu-only = Tampilkan ikon ekstensi hanya di menu ekstensi
nyro-traffic = Tampilkan kecepatan jaringan
nyro-traffic-note = ↓ Unduh dan ↑ kecepatan unggah di semua jendela NYRO (Mbit/s). Diukur hanya ketika diaktifkan.
nyro-sidebar = Perilaku bilah samping
nyro-fixed =
    .label = Selalu terlihat
nyro-overlay =
    .label = Tampilkan di atas halaman
nyro-push =
    .label = Geser halaman
nyro-fixed-note = Tab tetap berada di samping halaman.
nyro-overlay-note = Di tepi jendela, tab muncul di atas halaman.
nyro-push-note = Tab memindahkan halaman ke samping. Bilah alat atas tetap tetap.
nyro-fonts = Font, ukuran teks dan perbesaran
nyro-glass = Gunakan transparansi Windows di jendela
nyro-autohide-bar-note = Tersedia dengan bilah alamat di atas.

nyro-routes = Buka tautan di Ruang Kerja
nyro-routes-external = Tautan dari aplikasi lain
nyro-routes-recent = Ruang Kerja terbaru
nyro-routes-add = Tambah aturan
nyro-routes-contains = URL berisi
nyro-routes-equal = URL sama dengan
nyro-routes-regex = Ekspresi reguler
nyro-routes-match =
    .aria-label = Kondisi
nyro-routes-reference =
    .aria-label = Alamat atau pola
nyro-routes-target =
    .aria-label = Ruang kerja tujuan
nyro-routes-save = Simpan
nyro-routes-remove = Hapus
nyro-routes-invalid = Ekspresi reguler tidak valid.

nyro-backup = Transfer pengaturan
nyro-backup-local = Simpan atau muat pengaturan profil ini sebagai berkas JSON lokal.
nyro-backup-excludes = Tanpa kuki, kata sandi, riwayat, dan markah.
nyro-backup-export = Ekspor
nyro-backup-all = Pilih semua grup
nyro-backup-home = Beranda
nyro-backup-width = Lebar bilah samping
nyro-backup-review = Tinjau perubahan. Impor hanya berkas yang Anda percayai.
nyro-backup-saved = Pengaturan disimpan.
nyro-backup-error = Transfer gagal. Periksa berkas dan pilihan Anda.
nyro-backup-skipped = Entri yang dilewati ({ $count })
nyro-backup-undo = Urungkan
nyro-backup-undone = Impor diurungkan.
nyro-backup-optional = Pilih satu per satu
nyro-backup-delete = Dapat menghapus data tersimpan saat keluar.
nyro-backup-on = Aktif
nyro-backup-off = Nonaktif
nyro-backup-import-title = Impor pengaturan
nyro-backup-export-title = Ekspor pengaturan
nyro-backup-incomplete = Beberapa perubahan tidak dapat diurungkan. Periksa pengaturan.
nyro-show-tab-memory = Tampilkan penggunaan memori saat penunjuk berada di atas tab
