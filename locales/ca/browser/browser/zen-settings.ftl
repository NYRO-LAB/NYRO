# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

zen-settings-window-title = 
    .title = Configuració
zen-settings-window-restart-note = S'aplica després de reiniciar el { -brand-short-name }

## Sidebar

zen-settings-window-pane-general = General
zen-settings-window-pane-appearance = Aparença
zen-settings-window-pane-tabs = Pestanyes
zen-settings-window-pane-integrations = Integracions
zen-settings-window-pane-containers = Contenidors
zen-settings-window-pane-links = Enllaços
zen-settings-window-pane-search = Cerca
zen-settings-window-pane-language = Idioma
zen-settings-window-pane-shortcuts = Dreceres
zen-settings-window-pane-advanced = Avançat
zen-settings-window-filter = 
    .placeholder = Cerca
zen-settings-window-filter-results = Resultats de la cerca
zen-settings-window-filter-no-results = No hi ha cap configuració que coincideixi amb la cerca.
zen-settings-window-filter-more = Cerca a Més configuracions
zen-settings-window-link-privacy = Privadesa i seguretat
zen-settings-window-link-passwords = Contrasenyes i emplenament automàtic
zen-settings-window-link-permissions = Permisos
zen-settings-window-link-accessibility = Accessibilitat
zen-settings-window-link-mods = Modificacions
zen-settings-window-link-more = Més configuracions
zen-settings-window-link-donate = Feu un donatiu
zen-settings-window-link-about = Quant al { -brand-short-name }

## General

zen-settings-window-default-browser = El { -brand-short-name } funciona millor com a navegador per defecte
zen-settings-window-default-browser-button = Estableix el { -brand-short-name } per defecte
zen-settings-window-startup-header = Inici
zen-settings-window-launch-on-login = Obre el { -brand-short-name } automàticament en iniciar l'ordinador
zen-settings-window-restore-session = Obre les finestres i pestanyes anteriors
zen-settings-window-continue-where-left-off = Continua on ho vau deixar
zen-settings-window-check-default-browser = Comprova sempre si el { -brand-short-name } és el navegador per defecte
zen-settings-window-downloads-header = Baixades
zen-settings-window-download-location = Ubicació de les baixades
zen-settings-window-download-location-other = 
    .label = Un altre…
zen-settings-window-download-location-ask = 
    .label = Demana-ho sempre
zen-settings-window-download-location-picker = Trieu la carpeta de baixades
zen-settings-window-updates-header = Actualitzacions
zen-settings-window-update-version = Versió { $version }
zen-settings-window-update-check = Cerca actualitzacions…
zen-settings-window-update-history = Historial d'actualitzacions
zen-settings-window-update-history-button = Mostra…

## Appearance

zen-settings-window-layout-header = Disposició
zen-settings-window-layout = Disposició de la barra d'eines
zen-settings-window-layout-single = Barra d'eines única
zen-settings-window-layout-multiple = Múltiples barres d'eines
zen-settings-window-layout-collapsed = Barra lateral plegada
zen-settings-window-tabs-right = Mostra les pestanyes a la dreta
zen-settings-window-newtab-button = Mostra el botó de nova pestanya a la llista de pestanyes
zen-settings-window-newtab-button-top = Mantén el botó de nova pestanya a sobre de les pestanyes
zen-settings-window-toolbar-tint = Tenyeix les barres d'eines dels panells amb el color de la pàgina
zen-settings-window-toolbar-tint-description = En la vista dividida, la barra d'eines de cada panell adopta el color de la seva pàgina.
zen-settings-window-backdrop-header = Finestra
zen-settings-window-backdrop = Fons de la finestra
zen-settings-window-backdrop-description = El material que el Windows dibuixa darrere les finestres del { -brand-short-name }
zen-settings-window-backdrop-mica = 
    .label = Mica
zen-settings-window-backdrop-mica-alt = 
    .label = Mica Alt
zen-settings-window-backdrop-acrylic = 
    .label = Acrílic

## Tabs

zen-settings-window-tabs-header = Comportament
zen-settings-window-tabs-links-in-tabs = Obre els enllaços en pestanyes en lloc d'en finestres noves
zen-settings-window-tabs-switch-to-new = En obrir enllaços o contingut multimèdia en una pestanya nova, canvia a ella immediatament
zen-settings-window-tabs-app-links-next-to-active = Obre els enllaços de les aplicacions al costat de la pestanya activa
zen-settings-window-tabs-recently-used-on-close = Ves a la pestanya utilitzada més recentment en tancar una pestanya
zen-settings-window-tabs-close-on-back = Tanca una pestanya en retrocedir sense historial
zen-settings-window-tabs-warn-on-close = Pregunta abans de tancar diverses pestanyes
zen-settings-window-tabs-warn-on-quit =
    { PLATFORM() ->
        [macos] Avisa abans de sortir amb ⌘Q
        [windows] Avisar abans de sortir amb Ctrl+Maj+Q
       *[other] Avisa abans de sortir amb Ctrl+Q
    }
zen-settings-window-ctrl-tab-header = Ctrl+Tab
zen-settings-window-tabs-ctrl-tab-recent = Alterna entre les pestanyes segons l'ordre d'ús recent
zen-settings-window-tabs-ctrl-tab-ignore-pending = Omet les pestanyes que no estan carregades
zen-settings-window-tabs-ctrl-tab-ignore-essentials = Omet els essencials
zen-settings-window-pinned-header = Pestanyes fixades
zen-settings-window-pinned-restore = Restaurar les pestanyes fixades a la pàgina fixada en iniciar
zen-settings-window-pinned-separate-essentials = Mantén separats els elements essencials per a cada contenidor
zen-settings-window-integrations-description = Passeu el cursor sobre una pestanya fixada o un essencial per veure què hi ha de nou i consultar-ne el contingut dins de la sessió pròpia d'aquesta pestanya. La informació no s'envia a cap altre lloc.
zen-settings-window-integrations-enabled = Mostra previsualitzacions en temps real en passar el cursor per sobre de les pestanyes fixades i els essencials
zen-settings-window-integrations-services-header = Serveis
zen-settings-window-integrations-calendar = Esdeveniments d'avui a les pestanyes del Google Calendar
zen-settings-window-integrations-gmail = Correu no llegit a les pestanyes del Gmail
zen-settings-window-integrations-notion = Pàgines recents a les pestanyes del Notion
zen-settings-window-integrations-figma = Fitxers recents a les pestanyes del Figma
zen-settings-window-spaces-header = Espais
zen-settings-window-spaces-sync-pinned-only = Sincronitza només les pestanyes fixades entre finestres
zen-settings-window-spaces-force-container = Canvia a l'espai on un contenidor està establert per defecte en obrir pestanyes de contenidor
zen-settings-window-spaces-hide-default-container = Amaga l'indicador de contenidor per al contenidor per defecte d'un espai

## Containers

zen-settings-window-containers-description = Els contenidors mantenen separades les galetes i les sessions iniciades. Arrossegueu-los per reordenar-los.
zen-settings-window-containers-add = Afegeix un contenidor…
zen-settings-window-containers-edit = 
    .title = Edita
zen-settings-window-containers-remove = 
    .title = Elimina
zen-settings-window-containers-remove-title = Voleu eliminar aquest contenidor?
# Variables:
#   $count (Number): number of tabs that will be closed
zen-settings-window-containers-remove-body =
    { $count ->
        [one] Eliminar aquest contenidor tanca { $count } pestanya del contenidor.
       *[other] Eliminar aquest contenidor tanca { $count } pestanyes del contenidor.
    }
zen-settings-window-containers-remove-confirm = Elimina
zen-settings-window-containers-remove-cancel = Cancel·la

## Links

zen-settings-window-little-header = Mini { -brand-short-name }
zen-settings-window-little-description = El Mini { -brand-short-name } és una finestra del { -brand-short-name } més petita i senzilla, perfecta per a enllaços des d'altres aplicacions o per a enllaços temporals que no voleu tenir a la finestra principal del { -brand-short-name }.
zen-settings-window-little-global-shortcut = Obre el Mini { -brand-short-name } amb la seva drecera des de qualsevol aplicació
# Variables:
#   $shortcut (String): the keyboard shortcut, e.g. ⌥⌘N
zen-settings-window-little-global-shortcut-key = Obre el Mini { -brand-short-name } quan premi { $shortcut } a qualsevol aplicació
zen-settings-window-little-external-links = Els enllaços d'altres aplicacions s'obren a Mini { -brand-short-name }
zen-settings-window-glance-header = Cop d'ull
zen-settings-window-glance-description = Cop d'ull obre un enllaç en una previsualització damunt la pestanya actual. És perfecte per a consultes ràpides.
zen-settings-window-glance-trigger = Obre el Cop d'ull en fer clic en enllaços mentre es manté premut { $shortcut }
zen-settings-window-glance-external-links = Obre el Cop d'ull en fer clic en enllaços a altres llocs
zen-settings-window-glance-external-links-note = Això només afecta els essencials i les pestanyes fixades
zen-settings-window-space-routing = Trieu on s'obren els enllaços dins del { -brand-short-name }.
zen-settings-window-space-routing-button = Encaminant l'espai…

## Search

zen-settings-window-search-engine = Motor de cerca per defecte
zen-settings-window-search-suggestions = Mostra suggeriments de cerca
zen-settings-window-search-suggestions-private = Mostra suggeriments de cerca en finestres privades
zen-settings-window-site-search-key = Tecla que inicia la cerca en un lloc
zen-settings-window-site-search-key-description = Prem-la després d'escriure un lloc o la seva paraula clau a la barra d'adreces.
zen-settings-window-site-search-key-tab = 
    .label = Tabulador
zen-settings-window-site-search-key-tab-or-space = 
    .label = Tabulador o espai
zen-settings-window-search-engines-header = Motors de cerca
zen-settings-window-search-engines-description = Escriviu la paraula clau d'un motor a la barra d'adreces per fer-hi cerques. Desactiveu un motor per amagar-lo de les cerques.
zen-settings-window-search-keyword = 
    .placeholder = Paraula clau
    .aria-label = Paraula clau
zen-settings-window-search-engine-remove = 
    .title = Elimina
zen-settings-window-search-add = Afegeix un motor de cerca…
zen-settings-window-search-restore = Restaura els valors per defecte

## Language

zen-settings-window-language = Idioma del { -brand-short-name }
zen-settings-window-language-note = Canviar-ho podria fer que fos més fàcil per als llocs web seguir-vos el rastre.
zen-settings-window-language-more = 
    .label = Més idiomes…
zen-settings-window-website-languages = Idiomes preferits per als llocs web
zen-settings-window-website-languages-button = Tria…
zen-settings-window-translations-header = Traduccions
zen-settings-window-translations-enabled = Tradueix pàgines web
zen-settings-window-translations-offer = Ofereix l'opció de traduir pàgines en altres idiomes
zen-settings-window-translations-languages = Idiomes que cal traduir sempre o mai
zen-settings-window-translations-button = Configuració de la traducció…
zen-settings-window-spelling-header = Corrector ortogràfic
zen-settings-window-spellcheck = Comprova l'ortografia mentre escriviu
zen-settings-window-dictionaries = Diccionaris
zen-settings-window-dictionaries-download = Baixa diccionaris…

## Shortcuts

zen-settings-window-shortcuts-search = 
    .placeholder = Escriviu el nom d'una funcionalitat o una drecera
zen-settings-window-shortcuts-header = Dreceres de teclat
zen-settings-window-shortcuts-description = Seleccioneu una drecera i, a continuació, premeu les tecles corresponents per registrar-ne de noves. Prem Supr per eliminar-la o Esc per cancel·lar.
zen-settings-window-shortcuts-customized = Les vostres dreceres
zen-settings-window-shortcuts-conflict = 
    .aria-label = Quan un lloc web utilitza la mateixa drecera
zen-settings-window-shortcuts-conflict-both = 
    .label = Utilitza totes dues
zen-settings-window-shortcuts-conflict-zen = 
    .label = Prefereix el { -brand-short-name }
zen-settings-window-shortcuts-conflict-website = 
    .label = Prefereix el lloc web
zen-settings-window-shortcuts-conflict-both-description = Premeu una drecera una vegada per utilitzar la drecera del lloc web. Premeu-la dues vegades per utilitzar la drecera del { -brand-short-name }.
zen-settings-window-shortcuts-conflict-zen-description = Quan un lloc web utilitza la mateixa drecera, s'executa sempre la drecera del { -brand-short-name }.
zen-settings-window-shortcuts-conflict-website-description = Quan un lloc web utilitza la mateixa drecera, s'executa sempre la drecera del lloc web.
zen-settings-window-shortcuts-conflict-reserved-description = { -brand-short-name } sempre executa aquesta drecera, de manera que els llocs web no la poden controlar.
zen-settings-window-shortcuts-reset-one = Restableix les dreceres per defecte
zen-settings-window-shortcuts-more = •••
    .title = Més
zen-settings-window-shortcuts-menu-remove = 
    .label = Suprimeix la drecera
zen-settings-window-shortcuts-menu-reset-all = 
    .label = Restableix totes les dreceres
zen-settings-window-shortcuts-menu-extensions = 
    .label = Dreceres de les extensions…
zen-settings-window-shortcuts-unassigned = ---
zen-settings-window-shortcuts-recording = Premeu tecles…
zen-settings-window-shortcuts-no-window = Obre una finestra del { -brand-short-name } per veure i modificar-ne les dreceres.
zen-settings-window-shortcuts-no-results = Cap drecera coincideix amb la vostra cerca.

## Sync

zen-settings-window-sync-signed-out = Porta el { -brand-short-name } amb vos
zen-settings-window-sync-signed-out-description = Inicieu sessió per sincronitzar els vostres espais, marcadors, contrasenyes i més entre dispositius.
zen-settings-window-sync-sign-in = Inicia sessió…
zen-settings-window-sync-account-header = Compte
zen-settings-window-sync-manage-account = Gestiona el compte
zen-settings-window-sync-not-verified = Aquest compte s'ha de verificar
zen-settings-window-sync-login-failed = Inicieu la sessió de nou per continuar sincronitzant
zen-settings-window-sync-sign-in-again = Torna a iniciar la sessió…
zen-settings-window-sync-header = Sincronitza
zen-settings-window-sync-settings = Configura la sincronització…
zen-settings-window-dialog-done = Fet
zen-settings-window-dialog-close = 
    .title = Tanca
    .aria-label = Tanca
zen-settings-window-sync-off = La sincronització està desactivada
zen-settings-window-sync-turn-on = Activa la sincronització…
zen-settings-window-sync-status = Estat
zen-settings-window-sync-status-syncing = Sincronitzant…
zen-settings-window-sync-status-never = Encara no s'ha sincronitzat
zen-settings-window-sync-status-just-now = Actualitzat ara mateix
# Variables:
#   $date (Date): when the last sync finished
zen-settings-window-sync-status-date = Actualitzat { DATETIME($date, dateStyle: "medium", timeStyle: "short") }
zen-settings-window-sync-now = Sincronitza ara
zen-settings-window-sync-engine-spaces = Espais
zen-settings-window-sync-spaces-unpinned = Inclou les pestanyes no fixades
zen-settings-window-sync-spaces-unpinned-description = Sincronitza també les pestanyes normals de cada espai, no només les pestanyes fixades i les carpetes.
zen-settings-window-sync-engine-bookmarks = Marcadors
zen-settings-window-sync-engine-history = Historial
zen-settings-window-sync-engine-tabs = Obre pestanyes
zen-settings-window-sync-engine-passwords = Contrasenyes
zen-settings-window-sync-engine-addons = Complements
zen-settings-window-sync-engine-prefs = Configuració
zen-settings-window-sync-note = Les dades sincronitzades estan xifrades d'extrem a extrem.
zen-settings-window-sync-connect-device = Connecta un altre dispositiu…
zen-settings-window-sync-sign-out = Tanca sessió…
zen-settings-window-sync-more = Més configuració de la sincronització…

## Advanced

zen-settings-window-browsing-header = Navegació
zen-settings-window-smooth-scroll = Utilitza el desplaçament suau
zen-settings-window-autoscroll = Utilitza el desplaçament automàtic
zen-settings-window-caret-browsing = Utilitza sempre les tecles de cursor per navegar per les pàgines
zen-settings-window-find-as-you-type = Cerca text quan comenceu a escriure
zen-settings-window-media-header = Multimèdia
zen-settings-window-drm = Reprodueix contingut amb control DRM
zen-settings-window-pip-toggle = Mostra els controls de vídeo en mode imatge sobre imatge
zen-settings-window-pip-auto = Activa la visualització imatge sobre imatge en sortir d'una pestanya de vídeo
zen-settings-window-window-header = Finestra
zen-settings-window-haptic-feedback = Resposta hàptica en reordenar les pestanyes
zen-settings-window-drag-from-content = Arrossega la finestra des de la part superior de la pàgina
zen-settings-window-compact-flash-popup = Mostra breument la barra d'eines en canviar de pestanya en mode compacte
zen-settings-window-performance-header = Rendiment
zen-settings-window-more-settings = Més configuracions…

## NYRO
nyro-dislikes = Mostra els «No m’agrada» a YouTube
nyro-dislikes-description = Estimació de Return YouTube Dislike. Envia l’ID de cada vídeo que obres a returnyoutubedislikeapi.com. No funciona en finestres privades.
nyro-preview = Versió preliminar · Actualitzacions manuals
nyro-import = Importar des de Zen
nyro-preload = Precarregar pàgines
nyro-preload-description = Permetre que els llocs carreguin el contingut enllaçat abans de fer clic.
nyro-protection = Mostrar l'escut a la barra d'adreces
nyro-protection-description = Veure quins rastreadors han estat bloquejats i les excepcions per a aquest lloc web.
nyro-profiles = Perfils i importació
nyro-local = Els seus perfils
nyro-new-profile = Nou perfil
nyro-current = Actiu
nyro-switch = Establir com a predeterminat
nyro-profile-details =
    .aria-label = Detalls per a «{ $name }»
    .title = Detalls del perfil
nyro-rename = Canviar el nom
nyro-launch = Obre en una finestra nova
nyro-remove = Eliminar…
nyro-folder-profile = Carpeta del perfil
nyro-folder-cache = Carpeta local
nyro-folder-open = Obre
nyro-profile-in-use = Aquest perfil ja està obert.
nyro-profile-protected = Aquest perfil encara és necessari i no es pot eliminar.
nyro-profile-error = L'acció del perfil no s'ha pogut completar.
nyro-profile-conflict = La llista de perfils ha canviat. Reiniciu NYRO per actualitzar-la.
nyro-restart-group = Reiniciar
nyro-restart-nyro = S'aplica a totes les finestres obertes
nyro-restart-safe = Sense extensions…
nyro-restart = Reiniciar
nyro-switched = Tancari NYRO completament i obri-lo de nou per utilitzar «{ $name }».
nyro-source-label = Perfil Zen
nyro-standard = Predeterminat
nyro-target = Importar al seu perfil predeterminat de NYRO
nyro-target-description = Afegeix dades sense substituir les seves. Els cookies i les sessions es mantenen separats.
nyro-data = Tria dades…
nyro-instructions = Tanca Zen i triu què portar d «{ $name }».
nyro-no-source = No s'ha trobat cap perfil Zen. Trieu una carpeta manualment.
nyro-choose = Navegar…
nyro-bookmarks = Adreces d’interès i carpetes
nyro-history = Historial de navegació
nyro-spaces = Espais, pestanxes fixades i pestanxes web obertes
nyro-spaces-description = Disponible després del reinici. Les adreces web poden contenir dades personals. El navegador pot carregar aquestes pàgines a l'inici.
nyro-appearance = Colors, gra, barres d'eines i posició de la pestanya
nyro-excluded = Resteu connectats als vostres comptes a NYRO. Les cookies, les contrasenyes, les dades dels formularis i l'emmagatzematge de la web de Zen mai s'importaran.
nyro-passwords = Contrasenyes guardades
nyro-passwords-note = Importeu les contrasenyes separatament d'un fitxer. Les contrasenyes en fitxers CSV són llegibles com a text pla.
nyro-password-manager = Gestor de contrasenyes
nyro-cancel = Cancel·la
nyro-start = Importa
nyro-confirm = Confirmar la selecció
nyro-summary = Importar les dades seleccionades al vostre perfil per defecte "{ $target }"? Es mantindran les entrades existents. Les configuracions seleccionades substituiran les configuracions corresponents a NYRO.
nyro-working = Important dades…
nyro-done = Importació completada. Algunes configuracions entraran en vigor després del reinici.
nyro-done-spaces = Importació preparada. Tancu NYRO i obriu-lo de nou per veure els vostres espais i pestanxes.
nyro-nothing = No s'han trobat entrades noves ni configuracions coincidents.
nyro-close = Tanca
nyro-invalid = Seleccioneu una carpeta de perfil Zen local.
nyro-busy = Tancu Zen i altres finestres de perfil i torneu-ho a provar.
nyro-wrong-profile = Obriu primer el vostre perfil per defecte de NYRO. Si l'heu seleccionat just ara, reiniciu NYRO.
nyro-pending = Una importació d'espais està pendent. Reiniciu NYRO primer.
nyro-missing = El perfil falta algunes dades seleccionades. Canvieu la vostra selecció.
nyro-failed = L'importació no ha pogut completar-se. Es mantindran les entrades ja afegides. Comproveu les permisos de la carpeta i l'espai disponible.
nyro-nav-appearance = Aparència
nyro-nav-advanced = Controls i rendiment
nyro-nav-links = Enllaços i vistes prèvies
nyro-nav-home = Inici i noves pestanyes
nyro-nav-files = Baixades i fitxers
nyro-nav-privacy = Privacitat i seguretat
nyro-nav-passwords = Contrasenyes i ompliment automàtic
nyro-nav-permissions = Permisos i dades del lloc
nyro-nav-accessibility = Accessibilitat
nyro-nav-sync = Compte i sincronització
nyro-tabs-browsing = Vistes prèvies de pestanyes, grups i navegació
nyro-search-details = Propostes d'adreces i atalants de cerca
nyro-language-details = Idioma del navegador, traduccions i diccionaris
nyro-hardware-note = Desactiva la configuració de rendiment recomanada per canviar això.
nyro-memory = Allibera memòria no utilitzada
nyro-memory-description = Allibera memòria del NYRO i de les pestanyes obertes. Pot causar una pausa breu.
nyro-memory-release = Allibera memòria
nyro-memory-running = Alliberant memòria…
nyro-memory-done = Acabat. Totes les pestanyes segueixen obertes.
nyro-memory-error = No s'ha pogut alliberar la memòria.
nyro-audio-label = Indicador de so de la pestanya
nyro-audio-note = Fes clic a l’altaveu per silenciar la pestanya.
nyro-audio-wave =
    .label = Ona subtil
nyro-audio-strong =
    .label = Ona marcada
nyro-audio-badge =
    .label = Icona arrodonida
nyro-audio-standard =
    .label = Predeterminat
nyro-audio-animate = Animar l'onda de so
nyro-audio-animate-note = L'ona es mou encara quan les animacions de Windows estan reduïdes.
nyro-window-style = Colors, finestres i espaiament
nyro-scheme = Esquema de colors del navegador
nyro-system =
    .label = Sistema
nyro-light =
    .label = Clar
nyro-dark =
    .label = Fosc
nyro-auto =
    .label = Automàtic
nyro-raised = Sombres sota la pàgina i la pestanya activa
nyro-dots = Tres botons de colors per a la finestra
nyro-space-background = Fons de l'espai actual
nyro-pattern = Textura
nyro-pattern-none =
    .label = Cap
nyro-pattern-grain =
    .label = Gra
nyro-texture = Intensitat de la textura
nyro-opacity = Opacitat del color de fons
nyro-gap = Margi al voltant de la pàgina
nyro-radius = Radi de cantonada
nyro-web-style = Colors del lloc web
nyro-layout-type-header = Barra lateral i pestanyes
nyro-layout-type = Barra d'adreces i pestanyes
nyro-layout-type-single = A la barra lateral
nyro-layout-type-multiple = Adreça a la part superior
nyro-layout-type-collapsed = Només icones
nyro-newtab-top = Col·loca el botó de pestanya nova a la part superior quan es mostri
nyro-clear-tabs = Mostra el botó d'esborrar pestanyes
nyro-tab-scroll = Mostra el botó per desplaçar-se fins a la pestanya seleccionada
nyro-pin-bg = Mostra un fons darrere de les icones dels llocs favorits
nyro-address = Barra d'adreces i vista dividida
nyro-domain = Mostra només el domini a la barra lateral
nyro-pane-bars = Utilitza una barra d'eines separada per cada panell en la vista dividida
nyro-full-url = Mostra URL complet en aquestes barres d'eines
nyro-tint = Colorar les barres d'eines de la vista dividida
nyro-tint-description = Cada barra d'eines pren el color de la seva pàgina
nyro-autohide = Amagar les barres d'eines automàticament
nyro-autohide-bar = Amagar barra d'eines superior
nyro-autohide-both = Mostrar ambdues barres juntes a l'extrem de la finestra
nyro-autohide-move = Animar la barra lateral
nyro-autohide-motion-note = S'aplica a aquesta barra lateral encara que les animacions de Windows estiguin reduïdes.
nyro-autohide-flash = Mostrar breument la barra lateral en canviar pestanyes
nyro-autohide-toast = Notificar sobre noves pestanyes d'ús de fons
nyro-backdrop-note = Disponible quan Windows suporta la transparència per a aquesta finestra.
nyro-native-error = Aquesta secció no s'ha pogut carregar. Seleccioneu-la de nou per intentar-ho de nou.
nyro-back = Enrere
nyro-all-results = Cercar al lloc web, seguretat i configuració de compte també
nyro-extensions-menu-only = Mostrar només els icones d'extensió al menú d'extensió
nyro-traffic = Mostrar velocitat de xarxa
nyro-traffic-note = Velocitat de baixada ↓ i de pujada ↑ de totes les finestres del NYRO (Mbit/s). Només es mesura si l’opció està activada.
nyro-sidebar = Comportament de la barra lateral
nyro-fixed =
    .label = Sempre visible
nyro-overlay =
    .label = Superposa a la pàgina
nyro-push =
    .label = Desplaça la pàgina
nyro-fixed-note = Les pestanyes queden a l'esquerra de la pàgina.
nyro-overlay-note = A l'extrem de la finestra, les pestanyes apareixen sobre la pàgina.
nyro-push-note = Les pestanyes mouen la pàgina a un costat. La barra d'eines superior es manté fixa.
nyro-fonts = Lletres, mida del text i zoom
nyro-glass = Utilitzar la transparència de Windows a la finestra
nyro-autohide-bar-note = Disponible amb la barra d'adreces a la part superior.

nyro-routes = Obre enllaços a Espais
nyro-routes-external = Enllaços d'altres aplicacions
nyro-routes-recent = Últim Espai
nyro-routes-add = Afegeix regla
nyro-routes-contains = L'URL conté
nyro-routes-equal = L'URL és igual a
nyro-routes-regex = Expressió regular
nyro-routes-match =
    .aria-label = Condició
nyro-routes-reference =
    .aria-label = Adreça o patró
nyro-routes-target =
    .aria-label = Espai de destí
nyro-routes-save = Desa
nyro-routes-remove = Elimina
nyro-routes-invalid = L'expressió regular no és vàlida.

nyro-backup = Transfereix els paràmetres
nyro-backup-local = Desa o carrega els paràmetres d’aquest perfil en un fitxer JSON local.
nyro-backup-excludes = Sense galetes, contrasenyes, historial ni adreces d’interès.
nyro-backup-export = Exporta
nyro-backup-all = Selecciona tots els grups
nyro-backup-home = Pàgines d’inici
nyro-backup-width = Amplada de la barra lateral
nyro-backup-review = Revisa els canvis. Importa només fitxers de confiança.
nyro-backup-saved = S’han desat els paràmetres.
nyro-backup-error = Ha fallat la transferència. Comprova el fitxer i la selecció.
nyro-backup-skipped = Elements omesos ({ $count })
nyro-backup-undo = Desfés
nyro-backup-undone = S’ha desfet la importació.
nyro-backup-optional = Selecciona individualment
nyro-backup-delete = Pot esborrar dades desades en sortir.
nyro-backup-on = Activat
nyro-backup-off = Desactivat
nyro-backup-import-title = Importa els paràmetres
nyro-backup-export-title = Exporta els paràmetres
nyro-backup-incomplete = No s’han pogut desfer alguns canvis. Revisa els paràmetres.
nyro-show-tab-memory = Mostra l’ús de memòria en passar el cursor per una pestanya
