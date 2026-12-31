# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

zen-settings-window-title = 
    .title = Einstellungen
zen-settings-window-restart-note = Wird nach einem Neustart von { -brand-short-name } wirksam

## Sidebar

zen-settings-window-pane-general = Allgemein
zen-settings-window-pane-appearance = Erscheinungsbild
zen-settings-window-pane-tabs = Tabs
zen-settings-window-pane-integrations = Integrations
zen-settings-window-pane-containers = Container
zen-settings-window-pane-links = Links
zen-settings-window-pane-search = Suche
zen-settings-window-pane-language = Sprache
zen-settings-window-pane-shortcuts = Tastenkürzel
zen-settings-window-pane-advanced = Erweitert
zen-settings-window-filter = 
    .placeholder = Suchen
zen-settings-window-filter-results = Suchergebnisse
zen-settings-window-filter-no-results = Keine passenden Einstellungen gefunden.
zen-settings-window-filter-more = In weiteren Einstellungen suchen
zen-settings-window-link-privacy = Datenschutz & Sicherheit
zen-settings-window-link-passwords = Passwörter & automatisches Ausfüllen
zen-settings-window-link-permissions = Berechtigungen
zen-settings-window-link-accessibility = Barrierefreiheit
zen-settings-window-link-mods = Mods
zen-settings-window-link-more = Weitere Einstellungen
zen-settings-window-link-donate = Spenden
zen-settings-window-link-about = Über { -brand-short-name }

## General

zen-settings-window-default-browser = { -brand-short-name } funktioniert am besten als dein Standardbrowser
zen-settings-window-default-browser-button = { -brand-short-name } als Standard festlegen
zen-settings-window-startup-header = Start
zen-settings-window-launch-on-login = { -brand-short-name } beim Hochfahren des Computers automatisch öffnen
zen-settings-window-restore-session = Vorherige Fenster und Tabs öffnen
zen-settings-window-continue-where-left-off = Dort weitermachen, wo du aufgehört hast
zen-settings-window-check-default-browser = Immer prüfen, ob { -brand-short-name } dein Standardbrowser ist
zen-settings-window-downloads-header = Downloads
zen-settings-window-download-location = Speicherort für Downloads
zen-settings-window-download-location-other = 
    .label = Andere…
zen-settings-window-download-location-ask = 
    .label = Jedes Mal fragen
zen-settings-window-download-location-picker = Download-Ordner wählen
zen-settings-window-updates-header = Updates
zen-settings-window-update-version = Version { $version }
zen-settings-window-update-check = Nach Updates suchen…
zen-settings-window-update-history = Update-Verlauf
zen-settings-window-update-history-button = Anzeigen…

## Appearance

zen-settings-window-layout-header = Layout
zen-settings-window-layout = Symbolleisten-Layout
zen-settings-window-layout-single = Eine Symbolleiste
zen-settings-window-layout-multiple = Mehrere Symbolleisten
zen-settings-window-layout-collapsed = Eingeklappte Seitenleiste
zen-settings-window-tabs-right = Tabs rechts anzeigen
zen-settings-window-newtab-button = „Neuer Tab“-Button in der Tab-Liste anzeigen
zen-settings-window-newtab-button-top = „Neuer Tab“-Button über den Tabs behalten
zen-settings-window-toolbar-tint = Tint pane toolbars with the page color
zen-settings-window-toolbar-tint-description = In split view, each pane’s toolbar takes the color of its page.
zen-settings-window-backdrop-header = Fenster
zen-settings-window-backdrop = Fensterhintergrund
zen-settings-window-backdrop-description = Das Material, das Windows hinter den Fenstern von { -brand-short-name } zeichnet
zen-settings-window-backdrop-mica = 
    .label = Mica
zen-settings-window-backdrop-mica-alt = 
    .label = Mica Alt
zen-settings-window-backdrop-acrylic = 
    .label = Acryl

## Tabs

zen-settings-window-tabs-header = Verhalten
zen-settings-window-tabs-links-in-tabs = Links in Tabs statt in neuen Fenstern öffnen
zen-settings-window-tabs-switch-to-new = Beim Öffnen von Links oder Medien in einem neuen Tab sofort zu diesem wechseln
zen-settings-window-tabs-app-links-next-to-active = Links aus Apps neben dem aktiven Tab öffnen
zen-settings-window-tabs-recently-used-on-close = Beim Schließen eines Tabs zum zuletzt genutzten Tab wechseln
zen-settings-window-tabs-close-on-back = Tab schließen, wenn es beim Zurückgehen keinen Verlauf gibt
zen-settings-window-tabs-warn-on-close = Vor dem Schließen mehrerer Tabs fragen
zen-settings-window-tabs-warn-on-quit =
    { PLATFORM() ->
        [macos] Vor dem Beenden mit ⌘Q warnen
        [windows] Vor dem Beenden mit Strg+Umschalt+Q warnen
       *[other] Vor dem Beenden mit Strg+Q warnen
    }
zen-settings-window-ctrl-tab-header = Strg+Tab
zen-settings-window-tabs-ctrl-tab-recent = Tabs in der Reihenfolge der letzten Nutzung durchlaufen
zen-settings-window-tabs-ctrl-tab-ignore-pending = Nicht geladene Tabs überspringen
zen-settings-window-tabs-ctrl-tab-ignore-essentials = Essentials überspringen
zen-settings-window-pinned-header = Angeheftete Tabs
zen-settings-window-pinned-restore = Angeheftete Tabs beim Start auf ihre angeheftete Seite zurücksetzen
zen-settings-window-pinned-separate-essentials = Eigene Essentials für jeden Container
zen-settings-window-integrations-description = Hover a pinned tab or an Essential to see what is new on it, read with that tab’s own session. Nothing is sent anywhere else.
zen-settings-window-integrations-enabled = Show live previews when hovering pinned tabs and Essentials
zen-settings-window-integrations-services-header = Services
zen-settings-window-integrations-calendar = Today’s events on Google Calendar tabs
zen-settings-window-integrations-gmail = Unread mail on Gmail tabs
zen-settings-window-integrations-notion = Recent pages on Notion tabs
zen-settings-window-integrations-figma = Recent files on Figma tabs
zen-settings-window-spaces-header = Arbeitsbereiche
zen-settings-window-spaces-sync-pinned-only = Nur angeheftete Tabs zwischen Fenstern synchronisieren
zen-settings-window-spaces-force-container = Beim Öffnen von Container-Tabs zum Arbeitsbereich wechseln, in dem der Container als Standard festgelegt ist
zen-settings-window-spaces-hide-default-container = Container-Indikator für den Standard-Container eines Arbeitsbereichs ausblenden

## Containers

zen-settings-window-containers-description = Container halten Cookies und Anmeldungen getrennt. Ziehe sie, um die Reihenfolge zu ändern.
zen-settings-window-containers-add = Container hinzufügen…
zen-settings-window-containers-edit = 
    .title = Bearbeiten
zen-settings-window-containers-remove = 
    .title = Entfernen
zen-settings-window-containers-remove-title = Diesen Container entfernen?
# Variables:
#   $count (Number): number of tabs that will be closed
zen-settings-window-containers-remove-body =
    { $count ->
        [one] Wenn du diesen Container entfernst, wird { $count } Container-Tab geschlossen.
       *[other] Wenn du diesen Container entfernst, werden { $count } Container-Tabs geschlossen.
    }
zen-settings-window-containers-remove-confirm = Entfernen
zen-settings-window-containers-remove-cancel = Abbrechen

## Links

zen-settings-window-little-header = Little { -brand-short-name }
zen-settings-window-little-description = Little { -brand-short-name } ist ein kleineres, schlichteres { -brand-short-name }-Fenster, ideal für Links aus anderen Apps oder für kurzlebige Links, die du nicht im { -brand-short-name }-Hauptfenster haben willst.
zen-settings-window-little-global-shortcut = Little { -brand-short-name } aus jeder App per Tastenkürzel öffnen
# Variables:
#   $shortcut (String): the keyboard shortcut, e.g. ⌥⌘N
zen-settings-window-little-global-shortcut-key = Little { -brand-short-name } öffnen, wenn ich in einer beliebigen App { $shortcut } drücke
zen-settings-window-little-external-links = Links aus anderen Apps in Little { -brand-short-name } öffnen
zen-settings-window-glance-header = Schnellansicht
zen-settings-window-glance-description = Die Schnellansicht öffnet einen Link als Vorschau über dem aktuellen Tab. Ideal zum schnellen Nachschlagen.
zen-settings-window-glance-trigger = Schnellansicht öffnen, wenn beim Klick auf Links { $shortcut } gedrückt ist
zen-settings-window-glance-external-links = Links zu anderen Websites in der Schnellansicht öffnen
zen-settings-window-glance-external-links-note = Gilt nur für Essentials und angeheftete Tabs
zen-settings-window-space-routing = Lege fest, wo Links in { -brand-short-name } geöffnet werden.
zen-settings-window-space-routing-button = Arbeitsbereich-Routing…

## Search

zen-settings-window-search-engine = Standardsuchmaschine
zen-settings-window-search-suggestions = Suchvorschläge anzeigen
zen-settings-window-search-suggestions-private = Suchvorschläge in privaten Fenstern anzeigen
zen-settings-window-site-search-key = Key that starts searching a site
zen-settings-window-site-search-key-description = Press it after typing a site or its keyword in the address bar.
zen-settings-window-site-search-key-tab = 
    .label = Tab
zen-settings-window-site-search-key-tab-or-space = 
    .label = Tab or Space
zen-settings-window-search-engines-header = Suchmaschinen
zen-settings-window-search-engines-description = Gib das Schlüsselwort einer Suchmaschine in die Adressleiste ein, um mit ihr zu suchen. Schalte eine Suchmaschine aus, um sie in der Suche auszublenden.
zen-settings-window-search-keyword = 
    .placeholder = Schlüsselwort
    .aria-label = Schlüsselwort
zen-settings-window-search-engine-remove = 
    .title = Entfernen
zen-settings-window-search-add = Suchmaschine hinzufügen…
zen-settings-window-search-restore = Standard wiederherstellen

## Language

zen-settings-window-language = Sprache von { -brand-short-name }
zen-settings-window-language-note = Eine Änderung kann es Websites erleichtern, dich zu verfolgen.
zen-settings-window-language-more = 
    .label = Weitere Sprachen…
zen-settings-window-website-languages = Bevorzugte Sprachen für Websites
zen-settings-window-website-languages-button = Auswählen…
zen-settings-window-translations-header = Übersetzungen
zen-settings-window-translations-enabled = Webseiten übersetzen
zen-settings-window-translations-offer = Übersetzung von Seiten in anderen Sprachen anbieten
zen-settings-window-translations-languages = Sprachen, die immer oder nie übersetzt werden
zen-settings-window-translations-button = Übersetzungseinstellungen…
zen-settings-window-spelling-header = Rechtschreibprüfung
zen-settings-window-spellcheck = Rechtschreibung während der Eingabe prüfen
zen-settings-window-dictionaries = Wörterbücher
zen-settings-window-dictionaries-download = Wörterbücher herunterladen…

## Shortcuts

zen-settings-window-shortcuts-search = 
    .placeholder = Funktionsname oder Tastenkürzel eingeben
zen-settings-window-shortcuts-header = Tastenkürzel
zen-settings-window-shortcuts-description = Wähle ein Tastenkürzel und klicke auf seine Tasten, um neue aufzunehmen. Drücke Entf zum Entfernen oder Esc zum Abbrechen.
zen-settings-window-shortcuts-customized = Deine Tastenkürzel
zen-settings-window-shortcuts-conflict = 
    .aria-label = Wenn eine Website dasselbe Tastenkürzel verwendet
zen-settings-window-shortcuts-conflict-both = 
    .label = Beide verwenden
zen-settings-window-shortcuts-conflict-zen = 
    .label = { -brand-short-name } bevorzugen
zen-settings-window-shortcuts-conflict-website = 
    .label = Website bevorzugen
zen-settings-window-shortcuts-conflict-both-description = Drück ein Tastenkürzel einmal, um das der Website zu nutzen. Drück es zweimal, um das von { -brand-short-name } zu nutzen.
zen-settings-window-shortcuts-conflict-zen-description = Wenn eine Website dasselbe Tastenkürzel verwendet, wird immer das von { -brand-short-name } ausgeführt.
zen-settings-window-shortcuts-conflict-website-description = Wenn eine Website dasselbe Tastenkürzel verwendet, wird immer das der Website ausgeführt.
zen-settings-window-shortcuts-conflict-reserved-description = { -brand-short-name } führt dieses Tastenkürzel immer aus, Websites können es nicht übernehmen.
zen-settings-window-shortcuts-reset-one = Tastenkürzel auf Standard zurücksetzen
zen-settings-window-shortcuts-more = •••
    .title = Mehr
zen-settings-window-shortcuts-menu-remove = 
    .label = Tastenkürzel entfernen
zen-settings-window-shortcuts-menu-reset-all = 
    .label = Alle Tastenkürzel zurücksetzen
zen-settings-window-shortcuts-menu-extensions = 
    .label = Tastenkürzel für Erweiterungen…
zen-settings-window-shortcuts-unassigned = ---
zen-settings-window-shortcuts-recording = Tasten drücken…
zen-settings-window-shortcuts-no-window = Öffne ein { -brand-short-name }-Fenster, um seine Tastenkürzel zu sehen und zu ändern.
zen-settings-window-shortcuts-no-results = Keine passenden Tastenkürzel gefunden.

## Sync

zen-settings-window-sync-signed-out = Nimm { -brand-short-name } überallhin mit
zen-settings-window-sync-signed-out-description = Melde dich an, um deine Arbeitsbereiche, Lesezeichen, Passwörter und mehr geräteübergreifend zu synchronisieren.
zen-settings-window-sync-sign-in = Anmelden…
zen-settings-window-sync-account-header = Konto
zen-settings-window-sync-manage-account = Konto verwalten
zen-settings-window-sync-not-verified = Dieses Konto muss noch bestätigt werden
zen-settings-window-sync-login-failed = Melde dich erneut an, um weiter zu synchronisieren
zen-settings-window-sync-sign-in-again = Erneut anmelden…
zen-settings-window-sync-header = Synchronisation
zen-settings-window-sync-settings = Sync-Einstellungen…
zen-settings-window-dialog-done = Fertig
zen-settings-window-dialog-close = 
    .title = Schließen
    .aria-label = Schließen
zen-settings-window-sync-off = Die Synchronisation ist ausgeschaltet
zen-settings-window-sync-turn-on = Synchronisation einschalten…
zen-settings-window-sync-status = Status
zen-settings-window-sync-status-syncing = Wird synchronisiert…
zen-settings-window-sync-status-never = Noch nicht synchronisiert
zen-settings-window-sync-status-just-now = Gerade eben aktualisiert
# Variables:
#   $date (Date): when the last sync finished
zen-settings-window-sync-status-date = Aktualisiert am { DATETIME($date, dateStyle: "medium", timeStyle: "short") }
zen-settings-window-sync-now = Jetzt synchronisieren
zen-settings-window-sync-engine-spaces = Arbeitsbereiche
zen-settings-window-sync-spaces-unpinned = Nicht angeheftete Tabs einbeziehen
zen-settings-window-sync-spaces-unpinned-description = Auch die normalen Tabs jedes Arbeitsbereichs synchronisieren, nicht nur angeheftete Tabs und Ordner.
zen-settings-window-sync-engine-bookmarks = Lesezeichen
zen-settings-window-sync-engine-history = Verlauf
zen-settings-window-sync-engine-tabs = Offene Tabs
zen-settings-window-sync-engine-passwords = Passwörter
zen-settings-window-sync-engine-addons = Add-ons
zen-settings-window-sync-engine-prefs = Einstellungen
zen-settings-window-sync-note = Synchronisierte Daten sind Ende-zu-Ende-verschlüsselt.
zen-settings-window-sync-connect-device = Weiteres Gerät verbinden…
zen-settings-window-sync-sign-out = Abmelden…
zen-settings-window-sync-more = Weitere Sync-Einstellungen…

## Advanced

zen-settings-window-browsing-header = Surfen
zen-settings-window-smooth-scroll = Sanften Bildlauf verwenden
zen-settings-window-autoscroll = Automatischen Bildlauf verwenden
zen-settings-window-caret-browsing = Immer die Pfeiltasten zum Navigieren innerhalb von Seiten verwenden
zen-settings-window-find-as-you-type = Bei Tastatureingabe sofort nach Text suchen
zen-settings-window-media-header = Medien
zen-settings-window-drm = DRM-kontrollierte Inhalte wiedergeben
zen-settings-window-pip-toggle = Bild-im-Bild-Steuerung für Videos anzeigen
zen-settings-window-pip-auto = Bild-im-Bild aktivieren, wenn du einen Video-Tab verlässt
zen-settings-window-window-header = Fenster
zen-settings-window-haptic-feedback = Haptisches Feedback beim Neuanordnen von Tabs
zen-settings-window-drag-from-content = Fenster am oberen Seitenrand ziehen
zen-settings-window-compact-flash-popup = Im Kompaktmodus beim Tab-Wechsel kurz die Symbolleiste anzeigen
zen-settings-window-performance-header = Leistung
zen-settings-window-more-settings = Weitere Einstellungen…

## NYRO
nyro-dislikes = Dislikes auf YouTube anzeigen
nyro-dislikes-description = Schätzung von Return YouTube Dislike. Sendet die ID jedes geöffneten Videos an returnyoutubedislikeapi.com. In privaten Fenstern aus.
nyro-preview = Vorschau · Updates manuell einspielen
nyro-import = Aus Zen importieren
nyro-preload = Seiten vorab laden
nyro-preload-description = Erlaubt Websites, verlinkte Inhalte schon vor dem Klick zu laden.
nyro-protection = Schutzschild in der Adressleiste
nyro-protection-description = Zeigt blockierte Tracker und Ausnahmen für diese Seite an.
nyro-profiles = Profile & Import
nyro-local = Deine Profile
nyro-new-profile = Neues Profil
nyro-current = Aktiv
nyro-switch = Als Standard festlegen
nyro-profile-details =
    .aria-label = Details zu „{ $name }“
    .title = Profildetails
nyro-rename = Umbenennen
nyro-launch = In neuem Fenster öffnen
nyro-remove = Löschen…
nyro-folder-profile = Profilordner
nyro-folder-cache = Lokaler Ordner
nyro-folder-open = Öffnen
nyro-profile-in-use = Dieses Profil ist bereits geöffnet.
nyro-profile-protected = Dieses Profil wird noch benötigt und kann nicht gelöscht werden.
nyro-profile-error = Die Profilaktion konnte nicht abgeschlossen werden.
nyro-profile-conflict = Die Profilliste hat sich geändert. Starte NYRO neu, um sie zu aktualisieren.
nyro-restart-group = Neustart
nyro-restart-nyro = Gilt für alle geöffneten Fenster
nyro-restart-safe = Ohne Erweiterungen…
nyro-restart = Neu starten
nyro-switched = Beende NYRO vollständig und öffne es erneut, um „{ $name }“ zu verwenden.
nyro-source-label = Zen-Profil
nyro-standard = Standard
nyro-target = Ins NYRO-Standardprofil importieren
nyro-target-description = Ergänzt deine Daten. Cookies und Anmeldungen bleiben getrennt.
nyro-data = Daten auswählen…
nyro-instructions = Schließe Zen und wähle aus, was du aus „{ $name }“ übernehmen möchtest.
nyro-no-source = Kein Zen-Profil gefunden. Wähle den Ordner manuell.
nyro-choose = Durchsuchen…
nyro-bookmarks = Lesezeichen und Ordner
nyro-history = Chronik
nyro-spaces = Spaces, Pins und offene Web-Tabs
nyro-spaces-description = Erscheinen nach dem Neustart. Webadressen können persönliche Angaben enthalten und beim Start geladen werden.
nyro-appearance = Farben, Körnung, Leisten und Tabposition
nyro-excluded = Deine NYRO-Anmeldungen bleiben erhalten. Cookies, Passwörter, Formulardaten und Website-Speicher aus Zen werden hier nie übernommen.
nyro-passwords = Gespeicherte Passwörter
nyro-passwords-note = Separater Dateiimport. CSV-Dateien enthalten Passwörter im Klartext.
nyro-password-manager = Passwortverwaltung
nyro-cancel = Abbrechen
nyro-start = Importieren
nyro-confirm = Auswahl bestätigen
nyro-summary = Diese Auswahl ins Standardprofil „{ $target }“ importieren? Vorhandene Einträge bleiben erhalten. Gewählte Einstellungen ersetzen die entsprechenden NYRO-Werte.
nyro-working = Daten werden importiert…
nyro-done = Import abgeschlossen. Einige Einstellungen werden erst nach einem Neustart sichtbar.
nyro-done-spaces = Import vorbereitet. Beende NYRO vollständig und öffne es erneut, um die Spaces und Tabs zu sehen.
nyro-nothing = Keine neuen Einträge oder passenden Einstellungen gefunden.
nyro-close = Schließen
nyro-invalid = Wähle einen lokalen Zen-Profilordner.
nyro-busy = Schließe Zen und andere Profilfenster vollständig und versuche es erneut.
nyro-wrong-profile = Öffne zuerst dein NYRO-Standardprofil. Wenn du es gerade gewählt hast, starte NYRO neu.
nyro-pending = Für Spaces steht noch ein Import aus. Starte NYRO zuerst neu.
nyro-missing = Im Profil fehlen ausgewählte Daten. Passe die Auswahl an.
nyro-failed = Der Import konnte nicht abgeschlossen werden. Bereits hinzugefügte Einträge bleiben erhalten. Prüfe den Ordner und den freien Speicherplatz.
nyro-nav-appearance = Aussehen
nyro-nav-advanced = Bedienung & Leistung
nyro-nav-links = Links & Vorschau
nyro-nav-home = Startseite & neue Tabs
nyro-nav-files = Downloads & Dateien
nyro-nav-privacy = Datenschutz & Sicherheit
nyro-nav-passwords = Passwörter & Autofill
nyro-nav-permissions = Rechte & Website-Daten
nyro-nav-accessibility = Barrierefreiheit
nyro-nav-sync = Konto & Synchronisierung
nyro-tabs-browsing = Tab-Vorschau, Tab-Gruppen und Surfverhalten
nyro-search-details = Adressvorschläge und Suchkürzel
nyro-language-details = Browsersprache, Übersetzungen und Wörterbücher
nyro-hardware-note = Zum Ändern zuerst die empfohlenen Leistungseinstellungen ausschalten.
nyro-memory = Ungenutzten Arbeitsspeicher freigeben
nyro-memory-description = Räumt den Speicher von NYRO und offenen Tabs auf. Das kann kurz ruckeln.
nyro-memory-release = Jetzt freigeben
nyro-memory-running = Speicher wird aufgeräumt …
nyro-memory-done = Fertig. Alle Tabs bleiben geöffnet.
nyro-memory-error = Der Speicher konnte nicht aufgeräumt werden.
nyro-audio-label = Tonanzeige in Tabs
nyro-audio-note = Klicke auf den Lautsprecher, um den Tab stummzuschalten.
nyro-audio-wave =
    .label = Welle · dezent
nyro-audio-strong =
    .label = Welle · kräftig
nyro-audio-badge =
    .label = Rundes Symbol
nyro-audio-standard =
    .label = Standard
nyro-audio-animate = Tonwelle animieren
nyro-audio-animate-note = Die Welle bewegt sich auch bei reduzierten Windows-Animationen.
nyro-window-style = Farben, Fenster und Abstände
nyro-scheme = Farbschema des Browsers
nyro-system =
    .label = System
nyro-light =
    .label = Hell
nyro-dark =
    .label = Dunkel
nyro-auto =
    .label = Automatisch
nyro-raised = Schatten unter der Webseite und dem aktiven Tab
nyro-dots = Fensterknöpfe als drei farbige Punkte
nyro-space-background = Hintergrund des aktuellen Arbeitsbereichs
nyro-pattern = Struktur
nyro-pattern-none =
    .label = Keine
nyro-pattern-grain =
    .label = Körnung
nyro-texture = Stärke der Körnung
nyro-opacity = Deckkraft der Hintergrundfarbe
nyro-gap = Abstand zwischen Webseite und Fensterrand
nyro-radius = Rundung der Ecken
nyro-web-style = Farben von Webseiten
nyro-layout-type-header = Seitenleiste und Tabs
nyro-layout-type = Adressleiste und Tabs
nyro-layout-type-single = Adresse bei Tabs
nyro-layout-type-multiple = Adresse oben
nyro-layout-type-collapsed = Nur Symbole
nyro-newtab-top = „Neuer Tab“ oberhalb der Tabs platzieren, wenn die Taste sichtbar ist
nyro-clear-tabs = Taste zum Schließen aller Tabs anzeigen
nyro-tab-scroll = Taste zum aktiven Tab anzeigen
nyro-pin-bg = Hintergrund hinter Favoritensymbolen anzeigen
nyro-address = Adressleiste und geteilte Ansicht
nyro-domain = In der Seitenleiste nur die Domain anzeigen
nyro-pane-bars = Eigene Symbolleiste für jede geteilte Ansicht
nyro-full-url = Vollständige Adresse in diesen Symbolleisten anzeigen
nyro-tint = Symbolleisten der geteilten Ansicht einfärben
nyro-tint-description = Jede Symbolleiste übernimmt die Farbe ihrer Webseite.
nyro-autohide = Leisten automatisch ausblenden
nyro-autohide-bar = Obere Symbolleiste ausblenden
nyro-autohide-both = Am Fensterrand beide Leisten zusammen einblenden
nyro-autohide-move = Seitenleiste animieren
nyro-autohide-motion-note = Gilt für diese Leiste auch bei reduzierten Windows-Animationen.
nyro-autohide-flash = Beim Tabwechsel kurz die Seitenleiste zeigen
nyro-autohide-toast = Hinweis für neue Hintergrund-Tabs anzeigen
nyro-backdrop-note = Verfügbar, wenn Windows Transparenzeffekte für das Fenster unterstützt.
nyro-native-error = Dieser Bereich konnte nicht geladen werden. Wähle ihn erneut aus.
nyro-back = Zurück
nyro-all-results = Auch in Website-, Sicherheits- und Kontoeinstellungen suchen
nyro-extensions-menu-only = Erweiterungssymbole nur im Puzzle-Menü zeigen
nyro-traffic = Netzwerkgeschwindigkeit anzeigen
nyro-traffic-note = ↓ Empfang und ↑ Versand aller NYRO-Fenster in Mbit/s. Messung nur bei aktiver Anzeige.
nyro-sidebar = Verhalten der Seitenleiste
nyro-fixed =
    .label = Immer anzeigen
nyro-overlay =
    .label = Über der Seite
nyro-push =
    .label = Seite verschieben
nyro-fixed-note = Die Tabs bleiben neben der Webseite.
nyro-overlay-note = Am Fensterrand öffnen sich die Tabs über der Webseite.
nyro-push-note = Die Tabs schieben die Webseite zur Seite. Die obere Leiste bleibt stehen.
nyro-fonts = Schriftarten, Textgröße und Zoom
nyro-glass = Windows-Transparenz im Fenster verwenden
nyro-autohide-bar-note = Verfügbar, wenn die Adressleiste oben liegt.

nyro-routes = Links in Spaces öffnen
nyro-routes-external = Links aus anderen Apps
nyro-routes-recent = Zuletzt genutzter Space
nyro-routes-add = Regel hinzufügen
nyro-routes-contains = Adresse enthält
nyro-routes-equal = Adresse ist
nyro-routes-regex = Regulärer Ausdruck
nyro-routes-match =
    .aria-label = Bedingung
nyro-routes-reference =
    .aria-label = Adresse oder Suchmuster
nyro-routes-target =
    .aria-label = Ziel-Space
nyro-routes-save = Speichern
nyro-routes-remove = Entfernen
nyro-routes-invalid = Der reguläre Ausdruck ist ungültig.

nyro-backup = Einstellungen übertragen
nyro-backup-local = Einstellungen dieses Profils als lokale JSON-Datei sichern oder laden.
nyro-backup-excludes = Ohne Cookies, Passwörter, Chronik und Lesezeichen.
nyro-backup-export = Exportieren
nyro-backup-all = Alle Gruppen auswählen
nyro-backup-home = Startseiten
nyro-backup-width = Breite der Seitenleiste
nyro-backup-review = Prüfe die Änderungen. Importiere nur Dateien, denen du vertraust.
nyro-backup-saved = Einstellungen gespeichert.
nyro-backup-error = Übertragung fehlgeschlagen. Prüfe die Datei und deine Auswahl.
nyro-backup-skipped = Übersprungene Einträge ({ $count })
nyro-backup-undo = Rückgängig
nyro-backup-undone = Import rückgängig gemacht.
nyro-backup-optional = Einzeln auswählen
nyro-backup-delete = Kann beim Beenden gespeicherte Daten löschen.
nyro-backup-on = Ein
nyro-backup-off = Aus
nyro-backup-import-title = Einstellungen importieren
nyro-backup-export-title = Einstellungen exportieren
nyro-backup-incomplete = Einige Änderungen konnten nicht rückgängig gemacht werden. Prüfe die Einstellungen.
nyro-show-tab-memory = RAM-Verbrauch anzeigen, wenn der Mauszeiger über einem Tab ist
