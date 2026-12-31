# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

zen-settings-window-title = 
    .title = Ustawienia
zen-settings-window-restart-note = Zostanie zastosowane po ponownym uruchomieniu { -brand-short-name }

## Sidebar

zen-settings-window-pane-general = Ogólne
zen-settings-window-pane-appearance = Wygląd
zen-settings-window-pane-tabs = Karty
zen-settings-window-pane-integrations = Integracje
zen-settings-window-pane-containers = Kontenery
zen-settings-window-pane-links = Linki
zen-settings-window-pane-search = Wyszukiwanie
zen-settings-window-pane-language = Język
zen-settings-window-pane-shortcuts = Skróty klawiaturowe
zen-settings-window-pane-advanced = Zaawansowane
zen-settings-window-filter = 
    .placeholder = Szukaj
zen-settings-window-filter-results = Wyniki wyszukiwania
zen-settings-window-filter-no-results = Żadne ustawienia nie pasują do Twojego wyszukiwania.
zen-settings-window-filter-more = Szukaj w sekcji „Więcej ustawień”
zen-settings-window-link-privacy = Prywatność i bezpieczeństwo
zen-settings-window-link-passwords = Hasła i autouzupełnianie
zen-settings-window-link-permissions = Uprawnienia
zen-settings-window-link-accessibility = Ułatwienia dostępu
zen-settings-window-link-mods = Modyfikacje
zen-settings-window-link-more = Więcej ustawień
zen-settings-window-link-donate = Wesprzyj
zen-settings-window-link-about = O { -brand-short-name }

## General

zen-settings-window-default-browser = { -brand-short-name } działa najlepiej jako domyślna przeglądarka
zen-settings-window-default-browser-button = Ustaw { -brand-short-name } jako domyślną przeglądarkę
zen-settings-window-startup-header = Uruchamianie
zen-settings-window-launch-on-login = Otwieraj { -brand-short-name } automatycznie po uruchomieniu komputera
zen-settings-window-restore-session = Otwieraj poprzednie okna i karty
zen-settings-window-continue-where-left-off = Kontynuuj od miejsca, w którym skończono
zen-settings-window-check-default-browser = Zawsze sprawdzaj, czy { -brand-short-name } jest domyślną przeglądarką
zen-settings-window-downloads-header = Pobrane
zen-settings-window-download-location = Miejsce pobierania plików
zen-settings-window-download-location-other = 
    .label = Inne…
zen-settings-window-download-location-ask = 
    .label = Pytaj za każdym razem
zen-settings-window-download-location-picker = Wybierz folder pobierania
zen-settings-window-updates-header = Aktualizacje
zen-settings-window-update-version = Wersja { $version }
zen-settings-window-update-check = Sprawdź dostępność aktualizacji…
zen-settings-window-update-history = Historia aktualizacji
zen-settings-window-update-history-button = Pokaż…

## Appearance

zen-settings-window-layout-header = Układ
zen-settings-window-layout = Układ paska narzędzi
zen-settings-window-layout-single = Pojedynczy pasek narzędzi
zen-settings-window-layout-multiple = Wiele pasków narzędzi
zen-settings-window-layout-collapsed = Zwinięty panel boczny
zen-settings-window-tabs-right = Pokazuj karty po prawej
zen-settings-window-newtab-button = Pokazuj przycisk nowej karty na liście kart
zen-settings-window-newtab-button-top = Utrzymuj przycisk nowej karty nad kartami
zen-settings-window-toolbar-tint = Dopasuj kolor pasków narzędzi paneli do strony
zen-settings-window-toolbar-tint-description = W widoku podzielonym pasek narzędzi każdego panelu przyjmuje kolor swojej strony.
zen-settings-window-backdrop-header = Okno
zen-settings-window-backdrop = Tło okna
zen-settings-window-backdrop-description = Materiał, który system Windows wyświetla w tle okien { -brand-short-name }
zen-settings-window-backdrop-mica = 
    .label = Mica
zen-settings-window-backdrop-mica-alt = 
    .label = Mica Alt
zen-settings-window-backdrop-acrylic = 
    .label = Akryl

## Tabs

zen-settings-window-tabs-header = Zachowanie
zen-settings-window-tabs-links-in-tabs = Otwieraj linki w kartach zamiast nowych okien
zen-settings-window-tabs-switch-to-new = Podczas otwierania linków lub mediów w nowej karcie przełączaj na nią natychmiast
zen-settings-window-tabs-app-links-next-to-active = Otwieraj linki z aplikacji obok aktywnej karty
zen-settings-window-tabs-recently-used-on-close = Przechodź do ostatnio używanej karty podczas zamykania karty
zen-settings-window-tabs-close-on-back = Zamykaj kartę, gdy nie można już cofnąć się do poprzedniej strony
zen-settings-window-tabs-warn-on-close = Pytaj przed zamknięciem wielu kart
zen-settings-window-tabs-warn-on-quit =
    { PLATFORM() ->
        [macos] Ostrzegaj przed zamknięciem za pomocą ⌘Q
        [windows] Ostrzegaj przed zamknięciem za pomocą Ctrl+Shift+Q
       *[other] Ostrzegaj przed zamknięciem za pomocą Ctrl+Q
    }
zen-settings-window-ctrl-tab-header = Ctrl+Tab
zen-settings-window-tabs-ctrl-tab-recent = Przełączaj karty w kolejności ostatniego użycia
zen-settings-window-tabs-ctrl-tab-ignore-pending = Pomijaj karty, które nie są załadowane
zen-settings-window-tabs-ctrl-tab-ignore-essentials = Pomijaj niezbędne karty
zen-settings-window-pinned-header = Przypięte karty
zen-settings-window-pinned-restore = Przywracaj przypięte karty do ich przypiętych stron podczas uruchamiania
zen-settings-window-pinned-separate-essentials = Używaj osobnych niezbędnych kart dla każdego kontenera
zen-settings-window-integrations-description = Najedź na przypiętą kartę lub niezbędną kartę, żeby zobaczyć, co w niej nowego. Dane są odczytywane w sesji tej karty i nigdzie nie trafiają.
zen-settings-window-integrations-enabled = Pokazuj podgląd na żywo po najechaniu na przypięte i niezbędne karty
zen-settings-window-integrations-services-header = Usługi
zen-settings-window-integrations-calendar = Dzisiejsze wydarzenia na kartach Kalendarza Google
zen-settings-window-integrations-gmail = Nieprzeczytane wiadomości na karcie Gmail
zen-settings-window-integrations-notion = Ostatnie strony na kartach Notion
zen-settings-window-integrations-figma = Ostatnie pliki na kartach Figma
zen-settings-window-spaces-header = Przestrzenie
zen-settings-window-spaces-sync-pinned-only = Synchronizuj między oknami tylko przypięte karty
zen-settings-window-spaces-force-container = Przełączaj na przestrzeń, w której kontener jest ustawiony jako domyślny, podczas otwierania kart kontenera
zen-settings-window-spaces-hide-default-container = Ukrywaj wskaźnik domyślnego kontenera przestrzeni

## Containers

zen-settings-window-containers-description = Kontenery oddzielają od siebie pliki cookie i dane logowania. Przeciągnij je, aby zmienić ich kolejność.
zen-settings-window-containers-add = Dodaj kontener…
zen-settings-window-containers-edit = 
    .title = Edytuj
zen-settings-window-containers-remove = 
    .title = Usuń
zen-settings-window-containers-remove-title = Usunąć ten kontener?
# Variables:
#   $count (Number): number of tabs that will be closed
zen-settings-window-containers-remove-body =
    { $count ->
        [one] Usunięcie tego kontenera spowoduje zamknięcie { $count } karty kontenera.
        [few] Usunięcie tego kontenera spowoduje zamknięcie { $count } kart kontenera.
        [many] Usunięcie tego kontenera spowoduje zamknięcie { $count } kart kontenera.
       *[other] Usunięcie tego kontenera spowoduje zamknięcie { $count } karty kontenera.
    }
zen-settings-window-containers-remove-confirm = Usuń
zen-settings-window-containers-remove-cancel = Anuluj

## Links

zen-settings-window-little-header = Mały { -brand-short-name }
zen-settings-window-little-description = Mały { -brand-short-name } to mniejsze, prostsze okno { -brand-short-name }, idealne do linków z innych aplikacji lub tymczasowych linków, których nie chcesz otwierać w głównym oknie { -brand-short-name }.
zen-settings-window-little-global-shortcut = Otwieraj Mały { -brand-short-name } za pomocą skrótu z dowolnej aplikacji
# Variables:
#   $shortcut (String): the keyboard shortcut, e.g. ⌥⌘N
zen-settings-window-little-global-shortcut-key = Otwieraj Mały { -brand-short-name } po naciśnięciu { $shortcut } w dowolnej aplikacji
zen-settings-window-little-external-links = Otwieraj linki z innych aplikacji w Małym { -brand-short-name }
zen-settings-window-glance-header = Szybki podgląd
zen-settings-window-glance-description = Szybki podgląd otwiera link w podglądzie nad bieżącą kartą. Idealnie nadaje się do szybkiego sprawdzania informacji.
zen-settings-window-glance-trigger = Otwieraj szybki podgląd po kliknięciu linku z przytrzymanym { $shortcut }
zen-settings-window-glance-external-links = Otwieraj szybki podgląd po kliknięciu linku do innej witryny
zen-settings-window-glance-external-links-note = Dotyczy tylko niezbędnych i przypiętych kart
zen-settings-window-space-routing = Wybierz, gdzie linki mają się otwierać w { -brand-short-name }.
zen-settings-window-space-routing-button = Przekierowywanie do przestrzeni…

## Search

zen-settings-window-search-engine = Domyślna wyszukiwarka
zen-settings-window-search-suggestions = Pokazuj sugestie wyszukiwania
zen-settings-window-search-suggestions-private = Pokazuj sugestie wyszukiwania w oknach prywatnych
zen-settings-window-site-search-key = Klawisz rozpoczynający wyszukiwanie w witrynie
zen-settings-window-site-search-key-description = Naciśnij go po wpisaniu w pasku adresu nazwy witryny lub jej słowa kluczowego.
zen-settings-window-site-search-key-tab = 
    .label = Tab
zen-settings-window-site-search-key-tab-or-space = 
    .label = Tab lub Spacja
zen-settings-window-search-engines-header = Wyszukiwarki
zen-settings-window-search-engines-description = Wpisz słowo kluczowe wyszukiwarki w pasku adresu, aby za jej pomocą wyszukiwać. Wyłącz wyszukiwarkę, aby ukryć ją w wyszukiwaniu.
zen-settings-window-search-keyword = 
    .placeholder = Słowo kluczowe
    .aria-label = Słowo kluczowe
zen-settings-window-search-engine-remove = 
    .title = Usuń
zen-settings-window-search-add = Dodaj wyszukiwarkę…
zen-settings-window-search-restore = Przywróć domyślne

## Language

zen-settings-window-language = Język { -brand-short-name }
zen-settings-window-language-note = Zmiana domyślnego języka może ułatwić stronom internetowym śledzenie Twojej aktywności.
zen-settings-window-language-more = 
    .label = Więcej języków…
zen-settings-window-website-languages = Preferowane języki dla stron internetowych
zen-settings-window-website-languages-button = Wybierz…
zen-settings-window-translations-header = Tłumaczenia
zen-settings-window-translations-enabled = Tłumacz strony internetowe
zen-settings-window-translations-offer = Proponuj tłumaczenie stron w innych językach
zen-settings-window-translations-languages = Wybierz, które języki tłumaczyć zawsze, a których nigdy
zen-settings-window-translations-button = Ustawienia tłumaczenia…
zen-settings-window-spelling-header = Sprawdzanie pisowni
zen-settings-window-spellcheck = Sprawdzaj pisownię podczas pisania
zen-settings-window-dictionaries = Słowniki
zen-settings-window-dictionaries-download = Pobierz słowniki…

## Shortcuts

zen-settings-window-shortcuts-search = 
    .placeholder = Wpisz nazwę funkcji lub skrót
zen-settings-window-shortcuts-header = Skróty klawiaturowe
zen-settings-window-shortcuts-description = Wybierz skrót i kliknij jego klawisze, aby ustawić nowe. Naciśnij Delete, aby usunąć skrót, lub Escape, aby anulować.
zen-settings-window-shortcuts-customized = Twoje skróty
zen-settings-window-shortcuts-conflict = 
    .aria-label = Gdy strona internetowa używa tego samego skrótu
zen-settings-window-shortcuts-conflict-both = 
    .label = Użyj obu
zen-settings-window-shortcuts-conflict-zen = 
    .label = Preferuj { -brand-short-name }
zen-settings-window-shortcuts-conflict-website = 
    .label = Preferuj stronę internetową
zen-settings-window-shortcuts-conflict-both-description = Naciśnij skrót raz, aby użyć skrótu strony internetowej. Naciśnij go dwa razy, aby użyć skrótu { -brand-short-name }.
zen-settings-window-shortcuts-conflict-zen-description = Gdy strona internetowa używa tego samego skrótu, zawsze działa skrót { -brand-short-name }.
zen-settings-window-shortcuts-conflict-website-description = Gdy strona internetowa używa tego samego skrótu, zawsze działa skrót strony internetowej.
zen-settings-window-shortcuts-conflict-reserved-description = { -brand-short-name } zawsze wykonuje ten skrót, więc strony internetowe nie mogą go przejąć.
zen-settings-window-shortcuts-reset-one = Przywróć domyślny skrót
zen-settings-window-shortcuts-more = •••
    .title = Więcej
zen-settings-window-shortcuts-menu-remove = 
    .label = Usuń skrót
zen-settings-window-shortcuts-menu-reset-all = 
    .label = Zresetuj wszystkie skróty
zen-settings-window-shortcuts-menu-extensions = 
    .label = Skróty rozszerzeń…
zen-settings-window-shortcuts-unassigned = ---
zen-settings-window-shortcuts-recording = Naciśnij klawisze…
zen-settings-window-shortcuts-no-window = Otwórz okno { -brand-short-name }, aby zobaczyć i zmienić jego skróty.
zen-settings-window-shortcuts-no-results = Żadne skróty nie pasują do Twojego wyszukiwania.

## Sync

zen-settings-window-sync-signed-out = Zabierz { -brand-short-name } ze sobą
zen-settings-window-sync-signed-out-description = Zaloguj się, aby synchronizować przestrzenie, zakładki, hasła i inne dane między urządzeniami.
zen-settings-window-sync-sign-in = Zaloguj się…
zen-settings-window-sync-account-header = Konto
zen-settings-window-sync-manage-account = Zarządzaj kontem
zen-settings-window-sync-not-verified = To konto musi zostać zweryfikowane
zen-settings-window-sync-login-failed = Zaloguj się ponownie, aby kontynuować synchronizację
zen-settings-window-sync-sign-in-again = Zaloguj się ponownie…
zen-settings-window-sync-header = Synchronizacja
zen-settings-window-sync-settings = Ustawienia synchronizacji…
zen-settings-window-dialog-done = Gotowe
zen-settings-window-dialog-close = 
    .title = Zamknij
    .aria-label = Zamknij
zen-settings-window-sync-off = Synchronizacja jest wyłączona
zen-settings-window-sync-turn-on = Włącz synchronizację…
zen-settings-window-sync-status = Stan
zen-settings-window-sync-status-syncing = Synchronizowanie…
zen-settings-window-sync-status-never = Jeszcze nie zsynchronizowano
zen-settings-window-sync-status-just-now = Właśnie zaktualizowano
# Variables:
#   $date (Date): when the last sync finished
zen-settings-window-sync-status-date = Zaktualizowano { DATETIME($date, dateStyle: "medium", timeStyle: "short") }
zen-settings-window-sync-now = Synchronizuj teraz
zen-settings-window-sync-engine-spaces = Przestrzenie
zen-settings-window-sync-spaces-unpinned = Uwzględnij nieprzypięte karty
zen-settings-window-sync-spaces-unpinned-description = Synchronizuj również zwykłe karty każdej przestrzeni, a nie tylko przypięte karty i foldery.
zen-settings-window-sync-engine-bookmarks = Zakładki
zen-settings-window-sync-engine-history = Historia
zen-settings-window-sync-engine-tabs = Otwarte karty
zen-settings-window-sync-engine-passwords = Hasła
zen-settings-window-sync-engine-addons = Dodatki
zen-settings-window-sync-engine-prefs = Ustawienia
zen-settings-window-sync-note = Synchronizowane dane są w pełni szyfrowane (end-to-end).
zen-settings-window-sync-connect-device = Połącz inne urządzenie…
zen-settings-window-sync-sign-out = Wyloguj się…
zen-settings-window-sync-more = Więcej ustawień synchronizacji…

## Advanced

zen-settings-window-browsing-header = Przeglądanie
zen-settings-window-smooth-scroll = Używaj płynnego przewijania
zen-settings-window-autoscroll = Używaj automatycznego przewijania
zen-settings-window-caret-browsing = Zawsze używaj klawiszy kursora do poruszania się w obrębie stron
zen-settings-window-find-as-you-type = Wyszukuj tekst po rozpoczęciu pisania
zen-settings-window-media-header = Multimedia
zen-settings-window-drm = Odtwarzaj treści chronione przez DRM
zen-settings-window-pip-toggle = Pokazuj elementy sterujące trybu „Obraz w obrazie” w filmach
zen-settings-window-pip-auto = Włączaj tryb „Obraz w obrazie” po opuszczeniu karty z filmem
zen-settings-window-window-header = Okno
zen-settings-window-haptic-feedback = Wibracje przy zmianie kolejności kart
zen-settings-window-drag-from-content = Przeciągaj okno za górną część strony
zen-settings-window-compact-flash-popup = Wyświetlaj na krótko pasek narzędzi podczas przełączania kart w trybie kompaktowym
zen-settings-window-performance-header = Wydajność
zen-settings-window-more-settings = Więcej ustawień…

## NYRO
nyro-dislikes = Pokazuj liczbę „Nie podoba mi się” w YouTube
nyro-dislikes-description = Szacunek serwisu Return YouTube Dislike. Wysyła identyfikator każdego otwartego filmu do returnyoutubedislikeapi.com. Wyłączone w oknach prywatnych.
nyro-preview = Wersja testowa · Aktualizacje ręczne
nyro-import = Import z Zen
nyro-preload = Wczytuj strony z wyprzedzeniem
nyro-preload-description = Zezwalaj witrynom na wczytywanie treści z odnośników przed kliknięciem.
nyro-protection = Pokaż tarczę w pasku adresu
nyro-protection-description = Zobacz zablokowane elementy śledzące i wyjątki dla tej witryny.
nyro-profiles = Profil i import
nyro-local = Twoje profile
nyro-new-profile = Nowy profil
nyro-current = Aktywny
nyro-switch = Ustaw jako domyślny
nyro-profile-details =
    .aria-label = Szczegóły dla „{ $name }"
    .title = Szczegóły profilu
nyro-rename = Zmień nazwę
nyro-launch = Otwórz w nowej oknie
nyro-remove = Usuń…
nyro-folder-profile = Folder profilu
nyro-folder-cache = Lokalny folder
nyro-folder-open = Otwórz
nyro-profile-in-use = Ten profil jest już otwarty.
nyro-profile-protected = Ten profil jest nadal potrzebny i nie może zostać usunięty.
nyro-profile-error = Nie można było zakończyć akcji profilu.
nyro-profile-conflict = Lista profili uległa zmianie. Uruchom ponownie NYRO, aby odświeżyć ją.
nyro-restart-group = Uruchom ponownie
nyro-restart-nyro = Stosuje się do wszystkich otwartych okien
nyro-restart-safe = Bez rozszerzeń…
nyro-restart = Uruchom ponownie
nyro-switched = Zakończ całkowicie NYRO i otwórz ponownie, aby użyć „{ $name }".
nyro-source-label = Profil Zen
nyro-standard = Domyślny
nyro-target = Importuj do Twojego domyślnego profilu NYRO
nyro-target-description = Dane zostaną dodane do obecnych. Ciasteczka i sesje pozostaną oddzielne.
nyro-data = Wybierz dane…
nyro-instructions = Zakończ Zen i wybierz, co przynieść z „{ $name }".
nyro-no-source = Nie znaleziono profilu Zen. Wybierz folder ręcznie.
nyro-choose = Przeglądaj…
nyro-bookmarks = Zakładki i foldery
nyro-history = Historia przeglądania
nyro-spaces = Przestrzenie robocze, przypięte karty i otwarte karty przeglądarki
nyro-spaces-description = Dostępne po restarcie. Adresy URL mogą zawierać dane osobowe. Przeglądarka może ładować te strony przy starcie.
nyro-appearance = Kolory, ziarno, paski narzędzi i pozycja kart
nyro-excluded = Zostajesz zalogowany do swoich kont w NYRO. Cookies, hasła, dane formularzy i przechowywanie danych ze strony internetowej z Zen nigdy nie są importowane.
nyro-passwords = Zapisane hasła
nyro-passwords-note = Importuj hasła osobno z pliku. Hasła w plikach CSV są czytelne jako zwykły tekst.
nyro-password-manager = Zarządzanie hasłami
nyro-cancel = Anuluj
nyro-start = Importuj
nyro-confirm = Potwierdź wybór
nyro-summary = Importuj wybrane dane do domyślnego profilu „{ $target }"? Istniejące pozostaną bez zmian. Wybrane ustawienia zastąpią odpowiadające ustawienia w NYRO.
nyro-working = Importowanie danych…
nyro-done = Import zakończony. Niektóre ustawienia mają zastosowanie po restarcie.
nyro-done-spaces = Import przygotowany. Zamknij NYRO i otwórz go ponownie, aby zobaczyć swoje przestrzenie robocze i karty.
nyro-nothing = Nie znaleziono nowych pozycji ani dopasowanych ustawień.
nyro-close = Zamknij
nyro-invalid = Wybierz lokalny folder profilu Zen.
nyro-busy = Zamknij Zen i inne okna profilu, a następnie spróbuj ponownie.
nyro-wrong-profile = Otwórz najpierw swój domyślny profil NYRO. Jeśli go właśnie wybrałeś, uruchom ponownie NYRO.
nyro-pending = Import przestrzeni roboczych oczekuje na ukończenie. Najpierw uruchom ponownie NYRO.
nyro-missing = Profil brakuje niektórych wybranych danych. Zmień swój wybór.
nyro-failed = Import nie mógł się zakończyć. Pozycje już dodane zostają zachowane. Sprawdź uprawnienia do folderu i wolną przestrzeń.
nyro-nav-appearance = Wygląd
nyro-nav-advanced = Sterowanie i wydajność
nyro-nav-links = Linki i podglądy
nyro-nav-home = Strona główna i nowe karty
nyro-nav-files = Pobierania i pliki
nyro-nav-privacy = Prywatność i bezpieczeństwo
nyro-nav-passwords = Hasła i automatyczne uzupełnianie
nyro-nav-permissions = Zezwolenia i dane stron
nyro-nav-accessibility = Dostępność
nyro-nav-sync = Konto i synchronizacja
nyro-tabs-browsing = Podglądy kart, grupy i przeglądanie
nyro-search-details = Propozycje adresu i skróty wyszukiwania
nyro-language-details = Język przeglądarki, tłumaczenia i słowniki
nyro-hardware-note = Wyłączaj zalecane ustawienia wydajności, aby zmienić to.
nyro-memory = Zwolnij nieużywaną pamięć
nyro-memory-description = Zwalnia pamięć zajmowaną przez NYRO i otwarte karty. Może to spowodować krótką przerwę.
nyro-memory-release = Zwolnij pamięć
nyro-memory-running = Zwalnianie pamięci…
nyro-memory-done = Zakończono. Wszystkie karty pozostają otwarte.
nyro-memory-error = Nie udało się uwolnić pamięci.
nyro-audio-label = Wskaźnik audio karty
nyro-audio-note = Kliknij głośnik, aby wyciszyć kartę.
nyro-audio-wave =
    .label = Subtelna fala
nyro-audio-strong =
    .label = Wyraźna fala
nyro-audio-badge =
    .label = Okrągła ikona
nyro-audio-standard =
    .label = Domyślny
nyro-audio-animate = Animuj falę audio
nyro-audio-animate-note = Fala porusza się nawet gdy animacje Windows są zmniejszone.
nyro-window-style = Kolory, okna i odstępy
nyro-scheme = Schemat kolorów przeglądarki
nyro-system =
    .label = System
nyro-light =
    .label = Jasny
nyro-dark =
    .label = Ciemny
nyro-auto =
    .label = Automatycznie
nyro-raised = Cienie pod stroną i aktywną kartą
nyro-dots = Trzy kolorowe przyciski okna
nyro-space-background = Tło bieżącej przestrzeni roboczej
nyro-pattern = Tekstura
nyro-pattern-none =
    .label = Brak
nyro-pattern-grain =
    .label = Ziarno
nyro-texture = Intensywność tekstury
nyro-opacity = Przezroczystość koloru tła
nyro-gap = Margines wokół strony
nyro-radius = Promień zaokrąglenia rogów
nyro-web-style = Kolor strony internetowej
nyro-layout-type-header = Panel boczny i karty
nyro-layout-type = Pasek adresu i karty
nyro-layout-type-single = W panelu bocznym
nyro-layout-type-multiple = Adres na górze
nyro-layout-type-collapsed = Tylko ikony
nyro-newtab-top = Umieść przycisk nowej karty na górze, gdy jest wyświetlany
nyro-clear-tabs = Pokaż przycisk usuwania kart
nyro-tab-scroll = Pokaż przycisk przewijania do zaznaczonej karty
nyro-pin-bg = Pokaż tło za ikonami ulubionych stron
nyro-address = Pasek adresu i podział widoku
nyro-domain = Pokazuj tylko domenę w panelu bocznym
nyro-pane-bars = Użyj osobnego paska narzędzi dla każdej części w podziale widoku
nyro-full-url = Pokazuj pełne adresy URL w tych pasekach narzędzi
nyro-tint = Odcień pasek narzędzi podziału widoku
nyro-tint-description = Każdy pasek narzędzi przyjmuje kolor swojej strony
nyro-autohide = Automatycznie ukrywaj paski narzędzi
nyro-autohide-bar = Ukryj górny pasek narzędzi
nyro-autohide-both = Pokaż obie paski razem przy krawędzi okna
nyro-autohide-move = Animuj panel boczny
nyro-autohide-motion-note = Zastosowane do tego panelu bocznego nawet gdy animacje Windows są zmniejszone
nyro-autohide-flash = Krótko pokazuj panel boczny przy przełączaniu kart
nyro-autohide-toast = Powiadomienia o nowych kartach tła
nyro-backdrop-note = Dostępne, gdy Windows obsługuje przezroczystość dla tego okna
nyro-native-error = Ten rozdział nie mógł zostać załadowany. Wybierz go ponownie, aby spróbować ponownie
nyro-back = Wstecz
nyro-all-results = Szukaj również w serwisie, ustawieniach bezpieczeństwa i konta
nyro-extensions-menu-only = Pokaż ikony rozszerzeń tylko w menu rozszerzeń
nyro-traffic = Pokaż prędkość sieci
nyro-traffic-note = Prędkość pobierania ↓ i wysyłania ↑ we wszystkich oknach NYRO (Mbit/s). Pomiar odbywa się tylko po włączeniu tej opcji.
nyro-sidebar = Zachowanie panelu bocznego
nyro-fixed =
    .label = Zawsze widoczny
nyro-overlay =
    .label = Nałóż na stronę
nyro-push =
    .label = Przesuń stronę
nyro-fixed-note = Karty pozostają obok strony
nyro-overlay-note = Przy krawędzi okna karty pojawiają się nad stroną
nyro-push-note = Karty przesuwną stronę na bok. Górny pasek narzędzi pozostaje stały
nyro-fonts = Czcionki, rozmiar tekstu i powiększanie
nyro-glass = Użyj przezroczystości Windows w oknie
nyro-autohide-bar-note = Dostępne z paskiem adresu na górze

nyro-routes = Otwórz linki w przestrzeniach roboczych
nyro-routes-external = Linki z innych aplikacji
nyro-routes-recent = Najnowsza przestrzeń robocza
nyro-routes-add = Dodaj regułę
nyro-routes-contains = URL zawiera
nyro-routes-equal = URL jest równy
nyro-routes-regex = Wyrażenie regularne
nyro-routes-match =
    .aria-label = Warunek
nyro-routes-reference =
    .aria-label = Adres lub wzorzec
nyro-routes-target =
    .aria-label = Przestrzeń docelowa
nyro-routes-save = Zapisz
nyro-routes-remove = Usuń
nyro-routes-invalid = Wyrażenie regularne jest nieprawidłowe.

nyro-backup = Przenoszenie ustawień
nyro-backup-local = Zapisz lub wczytaj ustawienia profilu w lokalnym pliku JSON.
nyro-backup-excludes = Bez ciasteczek, haseł, historii i zakładek.
nyro-backup-export = Eksportuj
nyro-backup-all = Zaznacz wszystkie grupy
nyro-backup-home = Strony startowe
nyro-backup-width = Szerokość panelu bocznego
nyro-backup-review = Sprawdź zmiany. Importuj tylko zaufane pliki.
nyro-backup-saved = Zapisano ustawienia.
nyro-backup-error = Nie udało się przenieść ustawień. Sprawdź plik i wybór.
nyro-backup-skipped = Pominięte wpisy ({ $count })
nyro-backup-undo = Cofnij
nyro-backup-undone = Cofnięto import.
nyro-backup-optional = Wybierz osobno
nyro-backup-delete = Może usunąć zapisane dane przy zamykaniu.
nyro-backup-on = Włączone
nyro-backup-off = Wyłączone
nyro-backup-import-title = Importuj ustawienia
nyro-backup-export-title = Eksportuj ustawienia
nyro-backup-incomplete = Nie udało się cofnąć niektórych zmian. Sprawdź ustawienia.
nyro-show-tab-memory = Pokazuj użycie pamięci po najechaniu na kartę
