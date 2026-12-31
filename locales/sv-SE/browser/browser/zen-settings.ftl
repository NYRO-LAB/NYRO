# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

zen-settings-window-title = 
    .title = Inställningar
zen-settings-window-restart-note = Tar effekt efter att { -brand-short-name } startats om

## Sidebar

zen-settings-window-pane-general = Allmänna
zen-settings-window-pane-appearance = Utseende
zen-settings-window-pane-tabs = Flikar
zen-settings-window-pane-integrations = Integrationer
zen-settings-window-pane-containers = Behållare
zen-settings-window-pane-links = Länkar
zen-settings-window-pane-search = Sök
zen-settings-window-pane-language = Språk
zen-settings-window-pane-shortcuts = Genvägar
zen-settings-window-pane-advanced = Avancerade
zen-settings-window-filter = 
    .placeholder = Sök
zen-settings-window-filter-results = Sökresultat
zen-settings-window-filter-no-results = Inga inställningar matchar din sökning.
zen-settings-window-filter-more = Sök efter fler inställningar
zen-settings-window-link-privacy = Integritet & Säkerhet
zen-settings-window-link-passwords = Lösenord & Autofyll
zen-settings-window-link-permissions = Behörigheter
zen-settings-window-link-accessibility = Tillgänglighet
zen-settings-window-link-mods = Moddar
zen-settings-window-link-more = Mer inställningar
zen-settings-window-link-donate = Donera
zen-settings-window-link-about = Om { -brand-short-name }

## General

zen-settings-window-default-browser = { -brand-short-name } fungerar bäst som din standardwebbläsare
zen-settings-window-default-browser-button = Ställ in { -brand-short-name } som standard
zen-settings-window-startup-header = Uppstart
zen-settings-window-launch-on-login = Öppna { -brand-short-name } automatiskt när datorn startar
zen-settings-window-restore-session = Öppna tidigare fönster och flikar
zen-settings-window-continue-where-left-off = Fortsätt där du slutade
zen-settings-window-check-default-browser = Kontrollera alltid om { -brand-short-name } är din standardwebbläsare
zen-settings-window-downloads-header = Nedladdningar
zen-settings-window-download-location = Nedladdningsplats
zen-settings-window-download-location-other = 
    .label = Annat…
zen-settings-window-download-location-ask = 
    .label = Fråga varje gång
zen-settings-window-download-location-picker = Välj nedladdningsmapp
zen-settings-window-updates-header = Uppdateringar
zen-settings-window-update-version = Version { $version }
zen-settings-window-update-check = Sök efter uppdateringar…
zen-settings-window-update-history = Uppdateringshistorik
zen-settings-window-update-history-button = Visa…

## Appearance

zen-settings-window-layout-header = Layout
zen-settings-window-layout = Verktygsfälts layout
zen-settings-window-layout-single = Enstaka verktygsfält
zen-settings-window-layout-multiple = Flera verktygsfält
zen-settings-window-layout-collapsed = Hopfällt sidofält
zen-settings-window-tabs-right = Visa flikar till höger
zen-settings-window-newtab-button = Visa den nya fliken knappen i fliklistan
zen-settings-window-newtab-button-top = Behåll den nya flikknappen ovanför flikarna
zen-settings-window-toolbar-tint = Färga verktygsfält med sidfärg
zen-settings-window-toolbar-tint-description = I delad vy, varje ruta verktygsfält tar färgen på sin sida.
zen-settings-window-backdrop-header = Fönster
zen-settings-window-backdrop = Fönsterbakgrund
zen-settings-window-backdrop-description = Det material som Windows ritar bakom { -brand-short-name } s fönster
zen-settings-window-backdrop-mica = 
    .label = Mica
zen-settings-window-backdrop-mica-alt = 
    .label = Mica alternativt
zen-settings-window-backdrop-acrylic = 
    .label = Akryl

## Tabs

zen-settings-window-tabs-header = Beteende
zen-settings-window-tabs-links-in-tabs = Öppna länkar i flikar istället för nya fönster
zen-settings-window-tabs-switch-to-new = När du öppnar länkar eller media i en ny flik, växla till det omedelbart
zen-settings-window-tabs-app-links-next-to-active = Öppna länkar från appar bredvid din aktiva flik
zen-settings-window-tabs-recently-used-on-close = Gå till den senast använda fliken när en flik stängs
zen-settings-window-tabs-close-on-back = Stäng en flik när du går tillbaka utan historik
zen-settings-window-tabs-warn-on-close = Fråga innan du stänger flera flikar
zen-settings-window-tabs-warn-on-quit =
    { PLATFORM() ->
        [macos] Varna innan avslut med ⌘Q
        [windows] Varna innan avslut med Ctrl+Shift+Q
       *[other] Varna innan avslut med Ctrl+Q
    }
zen-settings-window-ctrl-tab-header = Ctrl+Tab
zen-settings-window-tabs-ctrl-tab-recent = Cykla igenom flikar i nyligen använd ordning
zen-settings-window-tabs-ctrl-tab-ignore-pending = Hoppa över flikar som inte är laddade
zen-settings-window-tabs-ctrl-tab-ignore-essentials = Hoppa över Essentials
zen-settings-window-pinned-header = Fästa flikar
zen-settings-window-pinned-restore = Återställ fästa flikar till deras fästa sida vid uppstart
zen-settings-window-pinned-separate-essentials = Behåll separata Essentials för varje behållare
zen-settings-window-integrations-description = Håll muspekaren över en fäst flik eller ett ”Essential”-objekt för att se vad som är nytt i det, och läs med hjälp av den flikens egen session. Ingenting skickas någon annanstans.
zen-settings-window-integrations-enabled = Visa live förhandsvisningar när du svävar över fästa flikar och Essentials
zen-settings-window-integrations-services-header = Tjänster
zen-settings-window-integrations-calendar = Dagens händelser på Google Calendar flikar
zen-settings-window-integrations-gmail = Olästa mail på Gmail flikar
zen-settings-window-integrations-notion = Senaste sidor på Notion flikar
zen-settings-window-integrations-figma = Senaste filer på Figma flikar
zen-settings-window-spaces-header = Utrymmen
zen-settings-window-spaces-sync-pinned-only = Synkronisera endast fästa flikar mellan fönster
zen-settings-window-spaces-force-container = Växla till det utrymme där en behållare är inställd som standard vid öppnandet av behållarflikar
zen-settings-window-spaces-hide-default-container = Dölj behållarindikatorn för ett utrymmes standardbehållare

## Containers

zen-settings-window-containers-description = Behållare håller kakor och inloggningar separerade. Dra för att ordna om dem.
zen-settings-window-containers-add = Lägg till behållare…
zen-settings-window-containers-edit = 
    .title = Redigera
zen-settings-window-containers-remove = 
    .title = Ta bort
zen-settings-window-containers-remove-title = Ta bort denna behållare?
# Variables:
#   $count (Number): number of tabs that will be closed
zen-settings-window-containers-remove-body =
    { $count ->
        [one] Om du tar bort den här behållaren stängs { $count } behållarflik.
       *[other] Om du tar bort den här behållaren stängs { $count } behållarflikar.
    }
zen-settings-window-containers-remove-confirm = Ta bort
zen-settings-window-containers-remove-cancel = Avbryt

## Links

zen-settings-window-little-header = Liten { -brand-short-name }
zen-settings-window-little-description = Liten { -brand-short-name } är ett mindre, enklare { -brand-short-name } fönster, perfekt för länkar från andra appar eller tillfälliga länkar som du inte vill ha med i huvudsamlingen { -brand-short-name } window.
zen-settings-window-little-global-shortcut = Öppna liten { -brand-short-name } med en genväg från vilken app som helst
# Variables:
#   $shortcut (String): the keyboard shortcut, e.g. ⌥⌘N
zen-settings-window-little-global-shortcut-key = Öppna liten { -brand-short-name } när jag trycker { $shortcut } i valfri app
zen-settings-window-little-external-links = Länkar från andra appar öppnar i liten { -brand-short-name }
zen-settings-window-glance-header = Överblick
zen-settings-window-glance-description = Överblick öppnar en länk i en förhandsvisning på toppen av den aktuella fliken. Det är perfekt för snabba sökningar.
zen-settings-window-glance-trigger = Öppna överblick när du klickar på länkar med { $shortcut } hålls
zen-settings-window-glance-external-links = Öppna överblick när du klickar på länkar till andra webbplatser
zen-settings-window-glance-external-links-note = Detta påverkar endast Essentials och fästa flikar
zen-settings-window-space-routing = Välj var länkar öppnas inuti { -brand-short-name }.
zen-settings-window-space-routing-button = Platsrutning…

## Search

zen-settings-window-search-engine = Standard sökmotor
zen-settings-window-search-suggestions = Visa sökförslag
zen-settings-window-search-suggestions-private = Visa sökförslag i privata fönster
zen-settings-window-site-search-key = Key that starts searching a site
zen-settings-window-site-search-key-description = Press it after typing a site or its keyword in the address bar.
zen-settings-window-site-search-key-tab = 
    .label = Tab
zen-settings-window-site-search-key-tab-or-space = 
    .label = Tab or Space
zen-settings-window-search-engines-header = Sökmotorer
zen-settings-window-search-engines-description = Skriv en motors sökord i adressfältet för att söka med den. Stäng av motorn för att dölja den från sökning.
zen-settings-window-search-keyword = 
    .placeholder = Nyckelord
    .aria-label = Nyckelord
zen-settings-window-search-engine-remove = 
    .title = Ta bort
zen-settings-window-search-add = Lägg till sökmotor…
zen-settings-window-search-restore = Återställ standard

## Language

zen-settings-window-language = { -brand-short-name } språk
zen-settings-window-language-note = Att ändra detta kan göra det lättare för webbplatser att spåra dig.
zen-settings-window-language-more = 
    .label = Mer språk…
zen-settings-window-website-languages = Föredraget språk för webbplatser
zen-settings-window-website-languages-button = Välj…
zen-settings-window-translations-header = Översättningar
zen-settings-window-translations-enabled = Översätt webbsidor
zen-settings-window-translations-offer = Erbjud att översätta webbsidor till andra språk
zen-settings-window-translations-languages = Språk att alltid eller aldrig översätta
zen-settings-window-translations-button = Översättningsinställningar…
zen-settings-window-spelling-header = Stavningskontroll
zen-settings-window-spellcheck = Kontrollera din stavning när du skriver
zen-settings-window-dictionaries = Ordböcker
zen-settings-window-dictionaries-download = Ladda ner ordböcker…

## Shortcuts

zen-settings-window-shortcuts-search = 
    .placeholder = Ange ett egenskapsnamn eller genväg
zen-settings-window-shortcuts-header = Tangentbordsgenvägar
zen-settings-window-shortcuts-description = Välj en genväg och klicka sedan på dess tangenter för att spela in nya. Tryck på Delete för att ta bort den eller Escape för att avbryta.
zen-settings-window-shortcuts-customized = Dina genvägar
zen-settings-window-shortcuts-conflict = 
    .aria-label = När en webbplats använder samma genväg
zen-settings-window-shortcuts-conflict-both = 
    .label = Använd båda
zen-settings-window-shortcuts-conflict-zen = 
    .label = Föredra { -brand-short-name }
zen-settings-window-shortcuts-conflict-website = 
    .label = Föredra webbplats
zen-settings-window-shortcuts-conflict-both-description = Tryck på en genväg en gång för att använda webbplatsens genväg. Tryck på den två gånger för att använda { -brand-short-name } s genväg.
zen-settings-window-shortcuts-conflict-zen-description = När en webbplats använder samma genväg kör { -brand-short-name } s genväg alltid.
zen-settings-window-shortcuts-conflict-website-description = När en webbplats använder samma genväg, webbplatsens genväg körs alltid.
zen-settings-window-shortcuts-conflict-reserved-description = { -brand-short-name } kör alltid denna genväg, så webbplatser kan inte ta över den.
zen-settings-window-shortcuts-reset-one = Återställ genväg till standard
zen-settings-window-shortcuts-more = •••
    .title = Mer
zen-settings-window-shortcuts-menu-remove = 
    .label = Ta bort genväg
zen-settings-window-shortcuts-menu-reset-all = 
    .label = Återställ alla genvägar
zen-settings-window-shortcuts-menu-extensions = 
    .label = Tilläggsgenvägar…
zen-settings-window-shortcuts-unassigned = ---
zen-settings-window-shortcuts-recording = Tryck på tangenter…
zen-settings-window-shortcuts-no-window = Öppna ett { -brand-short-name } fönster för att se och ändra genvägar.
zen-settings-window-shortcuts-no-results = Inga genvägar matchar din sökning.

## Sync

zen-settings-window-sync-signed-out = Ta { -brand-short-name } med dig
zen-settings-window-sync-signed-out-description = Logga in för att synkronisera dina utrymmen, bokmärken, lösenord och mer på olika enheter.
zen-settings-window-sync-sign-in = Logga in…
zen-settings-window-sync-account-header = Konto
zen-settings-window-sync-manage-account = Hantera konto
zen-settings-window-sync-not-verified = Detta konto måste verifieras
zen-settings-window-sync-login-failed = Logga in igen för att fortsätta synkronisera
zen-settings-window-sync-sign-in-again = Logga in igen…
zen-settings-window-sync-header = Synkronisera
zen-settings-window-sync-settings = Synkroniseringsinställningar…
zen-settings-window-dialog-done = Klart
zen-settings-window-dialog-close = 
    .title = Stäng
    .aria-label = Stäng
zen-settings-window-sync-off = Synkronisering är avstängd
zen-settings-window-sync-turn-on = Slå på synkronisering…
zen-settings-window-sync-status = Status
zen-settings-window-sync-status-syncing = Synkroniserar…
zen-settings-window-sync-status-never = Inte synkroniserad än
zen-settings-window-sync-status-just-now = Uppdaterad just nu
# Variables:
#   $date (Date): when the last sync finished
zen-settings-window-sync-status-date = Uppdaterad { DATETIME($date, dateStyle: "medium", tidStil: "kort") }
zen-settings-window-sync-now = Synkronisera nu
zen-settings-window-sync-engine-spaces = Utrymmen
zen-settings-window-sync-spaces-unpinned = Inkludera ej fästa flikar
zen-settings-window-sync-spaces-unpinned-description = Synkronisera också de vanliga flikarna i varje utrymme, inte bara dina fästa flikar och mappar.
zen-settings-window-sync-engine-bookmarks = Bokmärken
zen-settings-window-sync-engine-history = Historik
zen-settings-window-sync-engine-tabs = Öppna flikar
zen-settings-window-sync-engine-passwords = Lösenord
zen-settings-window-sync-engine-addons = Tillägg
zen-settings-window-sync-engine-prefs = Inställningar
zen-settings-window-sync-note = Synkroniserad data krypteras från början till slut.
zen-settings-window-sync-connect-device = Anslut en annan enhet…
zen-settings-window-sync-sign-out = Logga ut…
zen-settings-window-sync-more = Mer synkroniseringsinställningar…

## Advanced

zen-settings-window-browsing-header = Surfning
zen-settings-window-smooth-scroll = Använd mjuk rullning
zen-settings-window-autoscroll = Använd automatisk rullning
zen-settings-window-caret-browsing = Använd alltid piltangenterna för att navigera på sidor
zen-settings-window-find-as-you-type = Sök efter text när du börjar skriva
zen-settings-window-media-header = Media
zen-settings-window-drm = Spela upp DRM-kontrollerat innehåll
zen-settings-window-pip-toggle = Visa bild-i-bild videokontroller
zen-settings-window-pip-auto = Aktivera bild-i-bild när du lämnar en videoflik
zen-settings-window-window-header = Fönster
zen-settings-window-haptic-feedback = Haptisk feedback vid omsortering av flikar
zen-settings-window-drag-from-content = Dra fönstret från toppen av sidan
zen-settings-window-compact-flash-popup = Visa i korthet verktygsfältet vid byte av flikar i kompakt läge
zen-settings-window-performance-header = Prestanda
zen-settings-window-more-settings = Mer inställningar…

## NYRO
nyro-dislikes = Visa antal ogillanden på YouTube
nyro-dislikes-description = Uppskattning från Return YouTube Dislike. Skickar ID:t för varje video du öppnar till returnyoutubedislikeapi.com. Av i privata fönster.
nyro-preview = Förhandsversion · Manuella uppdateringar
nyro-import = Import från Zen
nyro-preload = Förhandsladda sidor
nyro-preload-description = Låt webbplatser läsa in länkat innehåll innan du klickar.
nyro-protection = Visa skölden i adressfältet
nyro-protection-description = Se vilka spårare som blockerats och undantagen för denna webbplats.
nyro-profiles = Profiler & Import
nyro-local = Dina profiler
nyro-new-profile = Ny profil
nyro-current = Aktiv
nyro-switch = Ställ in som standard
nyro-profile-details =
    .aria-label = Detaljer för "{ $name }"
    .title = Profil detaljer
nyro-rename = Byt namn
nyro-launch = Öppna i ett nytt fönster
nyro-remove = Radera…
nyro-folder-profile = Profilmapp
nyro-folder-cache = Lokal mapp
nyro-folder-open = Öppna
nyro-profile-in-use = Denna profil är redan öppen.
nyro-profile-protected = Denna profil behövs fortfarande och kan inte raderas.
nyro-profile-error = Profilåtgärden kunde inte slutföras.
nyro-profile-conflict = Profillistan har ändrats. Starta om NYRO för att uppdatera den.
nyro-restart-group = Starta om
nyro-restart-nyro = Gäller alla öppna fönster
nyro-restart-safe = Utan tillägg…
nyro-restart = Starta om
nyro-switched = Avsluta NYRO helt och öppna det igen för att använda "{ $name }".
nyro-source-label = Zen-profil
nyro-standard = Standard
nyro-target = Importera till din standardprofil i NYRO
nyro-target-description = Lägger till data utan att ersätta din. Cookies och inloggningsuppgifter förblir separata.
nyro-data = Välj data…
nyro-instructions = Stäng Zen och välj vad du ska ta med från "{ $name }".
nyro-no-source = Ingen Zen-profil hittades. Välj en mapp manuellt.
nyro-choose = Bläddra…
nyro-bookmarks = Bokmärken och mappar
nyro-history = Webbhistorik
nyro-spaces = Arbetsytor, fästa flikar och öppna webbflikar
nyro-spaces-description = Tillgänglig efter omstart. Webbadresser kan innehålla personliga uppgifter. Webbläsaren kan ladda dessa sidor vid start.
nyro-appearance = Färger, kornighet, verktygsfält och flikposition
nyro-excluded = Du förblir inloggad på dina konton i NYRO. Cookies, lösenord, formulärdata och webbplatsslagring från Zen importeras aldrig.
nyro-passwords = Sparade lösenord
nyro-passwords-note = Importera lösenord separat från en fil. Lösenord i CSV-filer är läsbara som ren text.
nyro-password-manager = Lösenordshanterare
nyro-cancel = Avbryt
nyro-start = Importera
nyro-confirm = Bekräfta val
nyro-summary = Importera valda data i din standardprofil "{ $target }"? Existerande inlägg behålls. Valda inställningar ersätter motsvarande inställningar i NYRO.
nyro-working = Importering av data…
nyro-done = Importering klar. Vissa inställningar träder i kraft efter omstart.
nyro-done-spaces = Importen är förberedd. Avsluta NYRO och öppna det igen för att se dina arbetsytor och flikar.
nyro-nothing = Inga nya inlägg eller matchande inställningar hittades.
nyro-close = Stäng
nyro-invalid = Välj en lokal Zen-profilmapp.
nyro-busy = Stäng Zen och andra profilfönster och försök igen.
nyro-wrong-profile = Öppna din standard NYRO-profil först. Om du precis valt den, starta om NYRO.
nyro-pending = En import av arbetsytor väntar. Starta om NYRO först.
nyro-missing = Profilen saknar delar av de valda data. Ändra ditt val.
nyro-failed = Importering kunde inte slutföras. Inlägg som redan har lagrats behålls. Kontrollera mappbehörigheter och tillgängligt utrymme.
nyro-nav-appearance = Utseende
nyro-nav-advanced = Styrning och prestanda
nyro-nav-links = Länkar och förhandsvisningar
nyro-nav-home = Hem och nya flikar
nyro-nav-files = Hämtningar och filer
nyro-nav-privacy = Integritet och säkerhet
nyro-nav-passwords = Lösenord och autoutfyllnad
nyro-nav-permissions = Behörigheter och webbplatsdata
nyro-nav-accessibility = Tillgänglighet
nyro-nav-sync = Konto och synkronisering
nyro-tabs-browsing = Förhandsvisningar av flikar, grupper och surfning
nyro-search-details = Adressförslag och sökkortkommandon
nyro-language-details = Surfningsmålsspråk, översättningar och ordböcker
nyro-hardware-note = Stäng av rekommenderade prestandainställningar för att ändra detta.
nyro-memory = Frigör oanvänt minne
nyro-memory-description = Frigör minne i NYRO och de öppna flikarna. Det kan bli en kort paus.
nyro-memory-release = Frigör minne
nyro-memory-running = Frigör minne…
nyro-memory-done = Slutfört. Alla flikar förblir öppna.
nyro-memory-error = Kunde inte frigöra minne.
nyro-audio-label = Indikator för ljud i flik
nyro-audio-note = Klicka på högtalaren för att tysta fliken.
nyro-audio-wave =
    .label = Diskret våg
nyro-audio-strong =
    .label = Tydlig våg
nyro-audio-badge =
    .label = Avrundad ikon
nyro-audio-standard =
    .label = Standard
nyro-audio-animate = Animera ljudvåg
nyro-audio-animate-note = Vågen rör sig även när Windows-animationer minskas.
nyro-window-style = Färger, fönster och avstånd
nyro-scheme = Webbläsarens färgschema
nyro-system =
    .label = System
nyro-light =
    .label = Ljust
nyro-dark =
    .label = Mörkt
nyro-auto =
    .label = Automatiskt
nyro-raised = Skuggor under sidan och den aktiva fliken
nyro-dots = Tre färgade fönsterknappar
nyro-space-background = Nuvarande arbetsytas bakgrund
nyro-pattern = Textur
nyro-pattern-none =
    .label = Ingen
nyro-pattern-grain =
    .label = Kornighet
nyro-texture = Texturstyrka
nyro-opacity = Bakgrundsfärgens genomsläpplighet
nyro-gap = Marginal runt sidan
nyro-radius = Hörnradie
nyro-web-style = Webbsidans färger
nyro-layout-type-header = Sidofält och flikar
nyro-layout-type = Adressfält och flikar
nyro-layout-type-single = I sidofältet
nyro-layout-type-multiple = Adress uppifrån
nyro-layout-type-collapsed = Endast ikoner
nyro-newtab-top = Placera knappen för ny flik överst när den visas
nyro-clear-tabs = Visa knappen för att rensa flikar
nyro-tab-scroll = Visa knappen för att rulla till den valda fliken
nyro-pin-bg = Visa en bakgrund bakom ikonerna för favoritsidor
nyro-address = Adressfält och uppdelad vy
nyro-domain = Visa endast domänen i sidofältet
nyro-pane-bars = Använd ett separat verktygsfält för varje panel i uppdelad vy
nyro-full-url = Visa fulla URL:er i dessa verktygsfält
nyro-tint = Färga uppdelade vyverktygsfält
nyro-tint-description = Varje verktygsfält tar färgen från dess sida
nyro-autohide = Dölj verktygsfält automatiskt
nyro-autohide-bar = Dölj övre verktygsfält
nyro-autohide-both = Visa båda fälten tillsammans vid fönsterkanten
nyro-autohide-move = Animera sidofält
nyro-autohide-motion-note = Gäller även för detta sidofält när Windows-animationer minskas.
nyro-autohide-flash = Visa sidofält kort när man byter flikar
nyro-autohide-toast = Meddela om nya bakgrundsflikar
nyro-backdrop-note = Tillgängbart när Windows stöder transparens för detta fönster.
nyro-native-error = Detta avsnitt kunde inte laddas. Välj det igen för att försöka.
nyro-back = Tillbaka
nyro-all-results = Sök på webbsida, säkerhets- och kontinställningar också
nyro-extensions-menu-only = Visa utvidgningsikoner endast i utvidgningsmenyn
nyro-traffic = Visa nätverks hastighet
nyro-traffic-note = Hastighet för hämtning ↓ och uppladdning ↑ i alla NYRO-fönster (Mbit/s). Mäts bara när funktionen är aktiverad.
nyro-sidebar = Sidofältets beteende
nyro-fixed =
    .label = Alltid synligt
nyro-overlay =
    .label = Visa över sidan
nyro-push =
    .label = Skjut sidan åt sidan
nyro-fixed-note = Flikar stannar bredvid sidan.
nyro-overlay-note = Vid fönsterkanten dyker flikarna upp över sidan.
nyro-push-note = Flikarna skjuter sidan åt sidan. Det övre verktygsfältet ligger kvar.
nyro-fonts = Typsnitt, textstorlek och zoom
nyro-glass = Använd Windows-transparens i fönstret
nyro-autohide-bar-note = Tillgängbart med adressfältet i toppen.

nyro-routes = Öppna länkar i arbetsytan
nyro-routes-external = Länkar från andra appar
nyro-routes-recent = Senaste arbetsytan
nyro-routes-add = Lägg till regel
nyro-routes-contains = URL innehåller
nyro-routes-equal = URL är lika med
nyro-routes-regex = Reguljärt uttryck
nyro-routes-match =
    .aria-label = Villkor
nyro-routes-reference =
    .aria-label = Adress eller mönster
nyro-routes-target =
    .aria-label = Målarbetsyta
nyro-routes-save = Spara
nyro-routes-remove = Ta bort
nyro-routes-invalid = Det reguljära uttrycket är ogiltigt.

nyro-backup = Överför inställningar
nyro-backup-local = Spara eller läs in profilens inställningar som en lokal JSON-fil.
nyro-backup-excludes = Utan kakor, lösenord, historik och bokmärken.
nyro-backup-export = Exportera
nyro-backup-all = Välj alla grupper
nyro-backup-home = Startsidor
nyro-backup-width = Sidopanelens bredd
nyro-backup-review = Granska ändringarna. Importera bara filer som du litar på.
nyro-backup-saved = Inställningarna har sparats.
nyro-backup-error = Överföringen misslyckades. Kontrollera filen och ditt val.
nyro-backup-skipped = Överhoppade poster ({ $count })
nyro-backup-undo = Ångra
nyro-backup-undone = Importen har ångrats.
nyro-backup-optional = Välj separat
nyro-backup-delete = Kan radera sparade data vid avslut.
nyro-backup-on = På
nyro-backup-off = Av
nyro-backup-import-title = Importera inställningar
nyro-backup-export-title = Exportera inställningar
nyro-backup-incomplete = Vissa ändringar kunde inte ångras. Kontrollera inställningarna.
nyro-show-tab-memory = Visa minnesanvändning när pekaren hålls över en flik
