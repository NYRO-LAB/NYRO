# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

zen-settings-window-title = 
    .title = Ajustes
zen-settings-window-restart-note = Se aplica tras reiniciar { -brand-short-name }

## Sidebar

zen-settings-window-pane-general = General
zen-settings-window-pane-appearance = Apariencia
zen-settings-window-pane-tabs = Pestañas
zen-settings-window-pane-integrations = Integraciones
zen-settings-window-pane-containers = Contenedores
zen-settings-window-pane-links = Enlaces
zen-settings-window-pane-search = Buscar
zen-settings-window-pane-language = Idioma
zen-settings-window-pane-shortcuts = Atajos
zen-settings-window-pane-advanced = Avanzado
zen-settings-window-filter = 
    .placeholder = Buscar
zen-settings-window-filter-results = Resultados de búsqueda
zen-settings-window-filter-no-results = Ningún ajuste coincide con su búsqueda.
zen-settings-window-filter-more = Buscar en más ajustes
zen-settings-window-link-privacy = Privacidad y seguridad
zen-settings-window-link-passwords = Contraseñas y autocompletado
zen-settings-window-link-permissions = Permisos
zen-settings-window-link-accessibility = Accesibilidad
zen-settings-window-link-mods = Mods
zen-settings-window-link-more = Más ajustes
zen-settings-window-link-donate = Donar
zen-settings-window-link-about = Acerca de { -brand-short-name }

## General

zen-settings-window-default-browser = { -brand-short-name } funciona mejor como su navegador predeterminado
zen-settings-window-default-browser-button = Establecer { -brand-short-name } como predeterminado
zen-settings-window-startup-header = Inicio
zen-settings-window-launch-on-login = Abrir { -brand-short-name } automáticamente al iniciar el equipo
zen-settings-window-restore-session = Abrir ventanas y pestañas anteriores
zen-settings-window-continue-where-left-off = Continuar donde lo dejó
zen-settings-window-check-default-browser = Comprobar siempre si { -brand-short-name } es su navegador predeterminado
zen-settings-window-downloads-header = Descargas
zen-settings-window-download-location = Ubicación de descargas
zen-settings-window-download-location-other = 
    .label = Otra…
zen-settings-window-download-location-ask = 
    .label = Preguntar siempre
zen-settings-window-download-location-picker = Elegir carpeta de descargas
zen-settings-window-updates-header = Actualizaciones
zen-settings-window-update-version = Versión { $version }
zen-settings-window-update-check = Buscar actualizaciones…
zen-settings-window-update-history = Historial de actualizaciones
zen-settings-window-update-history-button = Mostrar…

## Appearance

zen-settings-window-layout-header = Disposición
zen-settings-window-layout = Disposición de la barra de herramientas
zen-settings-window-layout-single = Barra de herramientas única
zen-settings-window-layout-multiple = Varias barras de herramientas
zen-settings-window-layout-collapsed = Barra lateral contraída
zen-settings-window-tabs-right = Mostrar pestañas a la derecha
zen-settings-window-newtab-button = Mostrar el botón de nueva pestaña en la lista de pestañas
zen-settings-window-newtab-button-top = Mantener el botón de nueva pestaña por encima de las pestañas
zen-settings-window-toolbar-tint = Teñir las barras de herramientas de panel con el color de la página
zen-settings-window-toolbar-tint-description = En vista dividida, la barra de herramientas de cada panel toma el color de su página.
zen-settings-window-backdrop-header = Ventana
zen-settings-window-backdrop = Fondo de ventana
zen-settings-window-backdrop-description = El material que Windows dibuja detrás de las ventanas de { -brand-short-name }
zen-settings-window-backdrop-mica = 
    .label = Mica
zen-settings-window-backdrop-mica-alt = 
    .label = Mica alt
zen-settings-window-backdrop-acrylic = 
    .label = Acrílico

## Tabs

zen-settings-window-tabs-header = Comportamiento
zen-settings-window-tabs-links-in-tabs = Abrir enlaces en pestañas en lugar de ventanas nuevas
zen-settings-window-tabs-switch-to-new = Al abrir enlaces o multimedia en una nueva pestaña, cambiar a ella inmediatamente
zen-settings-window-tabs-app-links-next-to-active = Abrir enlaces desde aplicaciones junto a la pestaña activa
zen-settings-window-tabs-recently-used-on-close = Ir a la pestaña usada más recientemente al cerrar una pestaña
zen-settings-window-tabs-close-on-back = Cerrar una pestaña al retroceder sin historial
zen-settings-window-tabs-warn-on-close = Preguntar antes de cerrar múltiples pestañas
zen-settings-window-tabs-warn-on-quit =
    { PLATFORM() ->
        [macos] Avisar antes de salir con ⌘Q
        [windows] Avisar antes de salir con Ctrl+Shift+Q
       *[other] Avisar antes de salir con Ctrl+Q
    }
zen-settings-window-ctrl-tab-header = Ctrl+Tab
zen-settings-window-tabs-ctrl-tab-recent = Alternar entre pestañas según el orden de uso reciente
zen-settings-window-tabs-ctrl-tab-ignore-pending = Omitir las pestañas que no están cargadas
zen-settings-window-tabs-ctrl-tab-ignore-essentials = Omitir esenciales
zen-settings-window-pinned-header = Pestañas fijadas
zen-settings-window-pinned-restore = Al iniciar, restaurar las pestañas fijadas a su página fijada
zen-settings-window-pinned-separate-essentials = Mantener esenciales separados para cada contenedor
zen-settings-window-integrations-description = Pase el cursor sobre una pestaña fijada o una esencial para ver qué hay de nuevo en ella, y consulte su contenido dentro de la sesión propia de dicha pestaña. Nada se envía a ningún otro lugar.
zen-settings-window-integrations-enabled = Mostrar vistas previas en tiempo real al pasar el cursor sobre las pestañas ancladas y esenciales
zen-settings-window-integrations-services-header = Servicios
zen-settings-window-integrations-calendar = Eventos de hoy en pestañas de Google Calendar
zen-settings-window-integrations-gmail = Correo no leído en pestañas de Gmail
zen-settings-window-integrations-notion = Páginas recientes en las pestañas de Notion
zen-settings-window-integrations-figma = Archivos recientes en las pestañas de Figma
zen-settings-window-spaces-header = Espacios
zen-settings-window-spaces-sync-pinned-only = Sincronizar solo pestañas fijadas entre ventanas
zen-settings-window-spaces-force-container = Cambiar al espacio donde un contenedor está establecido como predeterminado al abrir pestañas de contenedor
zen-settings-window-spaces-hide-default-container = Ocultar el indicador de contenedor para el contenedor predeterminado de un espacio

## Containers

zen-settings-window-containers-description = Los contenedores mantienen separadas las cookies y los inicios de sesión. Arrástrelos para reordenarlos.
zen-settings-window-containers-add = Añadir contenedor…
zen-settings-window-containers-edit = 
    .title = Editar
zen-settings-window-containers-remove = 
    .title = Eliminar
zen-settings-window-containers-remove-title = ¿Eliminar este contenedor?
# Variables:
#   $count (Number): number of tabs that will be closed
zen-settings-window-containers-remove-body =
    { $count ->
        [one] Al eliminar este contenedor, se cierra { $count } pestaña de contenedor.
       *[other] Al eliminar este contenedor, se cierran { $count } pestañas de contenedor.
    }
zen-settings-window-containers-remove-confirm = Eliminar
zen-settings-window-containers-remove-cancel = Cancelar

## Links

zen-settings-window-little-header = Little { -brand-short-name }
zen-settings-window-little-description = Little { -brand-short-name } es una ventana de { -brand-short-name } más pequeña y sencilla, ideal para enlaces provenientes de otras aplicaciones o para enlaces temporales que no desee tener en la ventana principal de { -brand-short-name }.
zen-settings-window-little-global-shortcut = Abrir Little { -brand-short-name } mediante su acceso directo desde cualquier aplicación
# Variables:
#   $shortcut (String): the keyboard shortcut, e.g. ⌥⌘N
zen-settings-window-little-global-shortcut-key = Abrir Little { -brand-short-name } al pulsar { $shortcut } en cualquier aplicación
zen-settings-window-little-external-links = Los enlaces de otras aplicaciones se abren en Little { -brand-short-name }
zen-settings-window-glance-header = Glance
zen-settings-window-glance-description = Glance abre un enlace en una vista previa sobre la pestaña actual. Es ideal para realizar consultas rápidas.
zen-settings-window-glance-trigger = Abrir Glance al hacer clic en enlaces mientras se mantiene presionado { $shortcut }
zen-settings-window-glance-external-links = Abrir Glance al hacer clic en enlaces a otros sitios
zen-settings-window-glance-external-links-note = Esto solo afecta a esenciales y pestañas fijadas
zen-settings-window-space-routing = Elegir donde se abren los enlaces dentro de { -brand-short-name }.
zen-settings-window-space-routing-button = Enrutamiento del espacio…

## Search

zen-settings-window-search-engine = Motor de búsqueda predeterminado
zen-settings-window-search-suggestions = Mostrar sugerencias de búsqueda
zen-settings-window-search-suggestions-private = Mostrar sugerencias de búsqueda en ventanas privadas
zen-settings-window-site-search-key = Tecla que inicia la búsqueda en un sitio
zen-settings-window-site-search-key-description = Púlsela después de escribir un sitio o su palabra clave en la barra de direcciones.
zen-settings-window-site-search-key-tab = 
    .label = Tab
zen-settings-window-site-search-key-tab-or-space = 
    .label = Tab o Espacio
zen-settings-window-search-engines-header = Motores de búsqueda
zen-settings-window-search-engines-description = Escriba la palabra clave de un motor en la barra de direcciones para buscar con él. Desactive un motor para ocultarlo de la búsqueda.
zen-settings-window-search-keyword = 
    .placeholder = Palabra clave
    .aria-label = Palabra clave
zen-settings-window-search-engine-remove = 
    .title = Eliminar
zen-settings-window-search-add = Añadir motor de búsqueda…
zen-settings-window-search-restore = Restablecer valores predeterminados

## Language

zen-settings-window-language = Idioma de { -brand-short-name }
zen-settings-window-language-note = Cambiarlo podría facilitar que los sitios web le rastreen.
zen-settings-window-language-more = 
    .label = Más idiomas…
zen-settings-window-website-languages = Idiomas preferidos para sitios web
zen-settings-window-website-languages-button = Elegir…
zen-settings-window-translations-header = Traducciones
zen-settings-window-translations-enabled = Traducir páginas web
zen-settings-window-translations-offer = Ofrecer traducir páginas en otros idiomas
zen-settings-window-translations-languages = Idiomas que siempre o nunca traducir
zen-settings-window-translations-button = Ajustes de traducción…
zen-settings-window-spelling-header = Corrector ortográfico
zen-settings-window-spellcheck = Revisar la ortografía según escribe
zen-settings-window-dictionaries = Diccionarios
zen-settings-window-dictionaries-download = Descargar diccionarios…

## Shortcuts

zen-settings-window-shortcuts-search = 
    .placeholder = Escribir el nombre de una función o un atajo
zen-settings-window-shortcuts-header = Atajos de teclado
zen-settings-window-shortcuts-description = Seleccione un atajo y, a continuación, pulse sus teclas para registrar unas nuevas. Presione Suprimir para eliminarlo o Escape para cancelar.
zen-settings-window-shortcuts-customized = Sus atajos
zen-settings-window-shortcuts-conflict = 
    .aria-label = Cuando un sitio web utiliza el mismo atajo
zen-settings-window-shortcuts-conflict-both = 
    .label = Usar ambos
zen-settings-window-shortcuts-conflict-zen = 
    .label = Preferir { -brand-short-name }
zen-settings-window-shortcuts-conflict-website = 
    .label = Preferir sitio web
zen-settings-window-shortcuts-conflict-both-description = Pulse un atajo una vez para usar el atajo del sitio web. Púlselo dos veces para usar el atajo de { -brand-short-name }.
zen-settings-window-shortcuts-conflict-zen-description = Cuando un sitio web utiliza el mismo atajo, siempre se ejecuta el atajo de { -brand-short-name }.
zen-settings-window-shortcuts-conflict-website-description = Cuando un sitio web utiliza el mismo atajo, siempre se ejecuta el atajo de dicho sitio web.
zen-settings-window-shortcuts-conflict-reserved-description = { -brand-short-name } siempre ejecuta este atajo, de modo que los sitios web no pueden tomar el control del mismo.
zen-settings-window-shortcuts-reset-one = Restablecer atajo por defecto
zen-settings-window-shortcuts-more = •••
    .title = Más
zen-settings-window-shortcuts-menu-remove = 
    .label = Eliminar atajo
zen-settings-window-shortcuts-menu-reset-all = 
    .label = Restablecer todos los atajos
zen-settings-window-shortcuts-menu-extensions = 
    .label = Atajos a las extensiones…
zen-settings-window-shortcuts-unassigned = ---
zen-settings-window-shortcuts-recording = Pulse las teclas…
zen-settings-window-shortcuts-no-window = Abra una ventana de { -brand-short-name } para ver y modificar sus atajos.
zen-settings-window-shortcuts-no-results = Ningún atajo coincide con su búsqueda.

## Sync

zen-settings-window-sync-signed-out = Lleve { -brand-short-name } con usted
zen-settings-window-sync-signed-out-description = Inicie sesión para sincronizar sus espacios, marcadores, contraseñas y más entre dispositivos.
zen-settings-window-sync-sign-in = Iniciar sesión…
zen-settings-window-sync-account-header = Cuenta
zen-settings-window-sync-manage-account = Gestionar cuenta
zen-settings-window-sync-not-verified = Esta cuenta debe ser verificada
zen-settings-window-sync-login-failed = Inicie sesión de nuevo para seguir sincronizando
zen-settings-window-sync-sign-in-again = Iniciar sesión de nuevo…
zen-settings-window-sync-header = Sincronización
zen-settings-window-sync-settings = Ajustes de sincronización…
zen-settings-window-dialog-done = Hecho
zen-settings-window-dialog-close = 
    .title = Cerrar
    .aria-label = Cerrar
zen-settings-window-sync-off = La sincronización está desactivada
zen-settings-window-sync-turn-on = Activar sincronización…
zen-settings-window-sync-status = Estado
zen-settings-window-sync-status-syncing = Sincronizando…
zen-settings-window-sync-status-never = Aún no sincronizado
zen-settings-window-sync-status-just-now = Actualizado hace un momento
# Variables:
#   $date (Date): when the last sync finished
zen-settings-window-sync-status-date = Actualizado { DATETIME($date, dateStyle: "medium", timeStyle: "short") }
zen-settings-window-sync-now = Sincronizar ahora
zen-settings-window-sync-engine-spaces = Espacios
zen-settings-window-sync-spaces-unpinned = Incluir pestañas sin fijar
zen-settings-window-sync-spaces-unpinned-description = Sincronice también las pestañas normales de cada espacio, no solo sus pestañas fijadas y carpetas.
zen-settings-window-sync-engine-bookmarks = Marcadores
zen-settings-window-sync-engine-history = Historial
zen-settings-window-sync-engine-tabs = Pestañas abiertas
zen-settings-window-sync-engine-passwords = Contraseñas
zen-settings-window-sync-engine-addons = Complementos
zen-settings-window-sync-engine-prefs = Ajustes
zen-settings-window-sync-note = Los datos sincronizados están cifrados de extremo a extremo.
zen-settings-window-sync-connect-device = Conectar otro dispositivo…
zen-settings-window-sync-sign-out = Cerrar sesión…
zen-settings-window-sync-more = Más ajustes de sincronización…

## Advanced

zen-settings-window-browsing-header = Navegación
zen-settings-window-smooth-scroll = Usar desplazamiento suave
zen-settings-window-autoscroll = Usar desplazamiento automático
zen-settings-window-caret-browsing = Usar siempre las teclas de cursor para navegar por las páginas
zen-settings-window-find-as-you-type = Buscar texto al empezar a escribir
zen-settings-window-media-header = Multimedia
zen-settings-window-drm = Reproducir contenido controlado por DRM
zen-settings-window-pip-toggle = Mostrar controles de vídeo de Picture-in-Picture
zen-settings-window-pip-auto = Activar Picture-in-Picture al salir de una pestaña de vídeo
zen-settings-window-window-header = Ventana
zen-settings-window-haptic-feedback = Respuesta háptica al reordenar pestañas
zen-settings-window-drag-from-content = Arrastrar la ventana desde la parte superior de la página
zen-settings-window-compact-flash-popup = Mostrar brevemente la barra de herramientas al cambiar de pestaña en modo compacto
zen-settings-window-performance-header = Rendimiento
zen-settings-window-more-settings = Más ajustes…

## NYRO
nyro-dislikes = Mostrar los «No me gusta» en YouTube
nyro-dislikes-description = Estimación de Return YouTube Dislike. Envía el ID de cada vídeo que abres a returnyoutubedislikeapi.com. No funciona en ventanas privadas.
nyro-preview = Versión preliminar · Actualizaciones manuales
nyro-import = Importar desde Zen
nyro-preload = Precargar páginas
nyro-preload-description = Permitir que los sitios carguen el contenido enlazado antes de hacer clic.
nyro-protection = Mostrar el escudo en la barra de direcciones
nyro-protection-description = Ver qué rastreadores se bloquearon y las excepciones para este sitio web.
nyro-profiles = Perfiles e importar
nyro-local = Sus perfiles
nyro-new-profile = Nuevo perfil
nyro-current = Activo
nyro-switch = Establecer como predeterminado
nyro-profile-details =
    .aria-label = Detalles para «{ $name }»
    .title = Detalles del perfil
nyro-rename = Renombrar
nyro-launch = Abrir en una nueva ventana
nyro-remove = Eliminar…
nyro-folder-profile = Carpetas del perfil
nyro-folder-cache = Carpeta local
nyro-folder-open = Abrir
nyro-profile-in-use = Este perfil ya está abierto.
nyro-profile-protected = Este perfil sigue siendo necesario y no se puede eliminar.
nyro-profile-error = La acción del perfil no se pudo completar.
nyro-profile-conflict = La lista de perfiles ha cambiado. Reinicie NYRO para actualizarla.
nyro-restart-group = Reiniciar
nyro-restart-nyro = Aplica a todas las ventanas abiertas
nyro-restart-safe = Sin extensiones…
nyro-restart = Reiniciar
nyro-switched = Salir de NYRO completamente y abrirlo nuevamente para usar «{ $name }».
nyro-source-label = Perfil Zen
nyro-standard = Predeterminado
nyro-target = Importar en su perfil predeterminado de NYRO
nyro-target-description = Añade datos sin sustituir los suyos. Las cookies y las sesiones de inicio permanecen separadas.
nyro-data = Elegir datos…
nyro-instructions = Cerrar Zen y elegir qué traer de «{ $name }».
nyro-no-source = No se encontró perfil Zen. Elija una carpeta manualmente.
nyro-choose = Navegar…
nyro-bookmarks = Marcadores y carpetas
nyro-history = Historial de navegación
nyro-spaces = Espacios, pestañas fijadas y pestañas web abiertas
nyro-spaces-description = Disponibles tras reiniciar. Las direcciones web pueden contener datos personales. El navegador puede cargar estas páginas al iniciar.
nyro-appearance = Colores, granulado, barras de herramientas y posición de la pestaña
nyro-excluded = Mantienes la sesión iniciada en tus cuentas en NYRO. Las cookies, contraseñas, datos de formularios y almacenamiento web de Zen nunca se importan.
nyro-passwords = Contraseñas guardadas
nyro-passwords-note = Importar contraseñas por separado desde un archivo. Las contraseñas en archivos CSV son legibles como texto plano.
nyro-password-manager = Gestor de contraseñas
nyro-cancel = Cancelar
nyro-start = Importar
nyro-confirm = Confirmar selección
nyro-summary = ¿Importar los datos seleccionados en tu perfil predeterminado "{ $target }"? Se mantendrán las entradas existentes. Las configuraciones seleccionadas reemplazarán las correspondientes en NYRO.
nyro-working = Importando datos…
nyro-done = Importación completada. Algunas configuraciones surten efecto tras reiniciar.
nyro-done-spaces = Importación preparada. Cierra NYRO y ábrelo de nuevo para ver tus espacios y pestañas.
nyro-nothing = No se han encontrado nuevas entradas ni configuraciones coincidentes.
nyro-close = Cerrar
nyro-invalid = Selecciona una carpeta de perfil Zen local.
nyro-busy = Cierra Zen y otras ventanas de perfil e inténtalo de nuevo.
nyro-wrong-profile = Abre primero tu perfil predeterminado de NYRO. Si lo has seleccionado recientemente, reinicia NYRO.
nyro-pending = Pendiente una importación de espacios. Reinicia NYRO primero.
nyro-missing = El perfil carece de algunos de los datos seleccionados. Modifica tu selección.
nyro-failed = No se pudo completar la importación. Se mantienen las entradas ya añadidas. Revisa los permisos de la carpeta y el espacio disponible.
nyro-nav-appearance = Apariencia
nyro-nav-advanced = Controles y rendimiento
nyro-nav-links = Enlaces y previsiones
nyro-nav-home = Inicio y nuevas pestañas
nyro-nav-files = Descargas y archivos
nyro-nav-privacy = Privacidad y seguridad
nyro-nav-passwords = Contraseñas y rellenado automático
nyro-nav-permissions = Permisos y datos del sitio
nyro-nav-accessibility = Accesibilidad
nyro-nav-sync = Cuenta y sincronización
nyro-tabs-browsing = Previstas de pestañas, grupos y navegación
nyro-search-details = Sugerencias de dirección y atajos de búsqueda
nyro-language-details = Idioma del navegador, traducciones y diccionarios
nyro-hardware-note = Desactive la configuración de rendimiento recomendada para cambiar esto.
nyro-memory = Liberar memoria sin usar
nyro-memory-description = Libera memoria de NYRO y de las pestañas abiertas. Puede producirse una breve pausa.
nyro-memory-release = Liberar memoria
nyro-memory-running = Liberando memoria…
nyro-memory-done = Finalizado. Todas las pestañas permanecen abiertas.
nyro-memory-error = No se pudo liberar la memoria.
nyro-audio-label = Indicador de audio de la pestaña
nyro-audio-note = Haga clic en el altavoz para silenciar la pestaña.
nyro-audio-wave =
    .label = Onda sutil
nyro-audio-strong =
    .label = Onda marcada
nyro-audio-badge =
    .label = Icono redondeado
nyro-audio-standard =
    .label = Predeterminado
nyro-audio-animate = Animar la onda de audio
nyro-audio-animate-note = La onda se mueve incluso cuando las animaciones de Windows se reducen.
nyro-window-style = Colores, ventanas y espaciado
nyro-scheme = Esquema de colores del navegador
nyro-system =
    .label = Sistema
nyro-light =
    .label = Claro
nyro-dark =
    .label = Oscuro
nyro-auto =
    .label = Automático
nyro-raised = Sombras debajo de la página y la pestaña activa
nyro-dots = Tres botones de ventana de colores
nyro-space-background = Fondo del espacio actual
nyro-pattern = Textura
nyro-pattern-none =
    .label = Ninguno
nyro-pattern-grain =
    .label = Granulado
nyro-texture = Intensidad de la textura
nyro-opacity = Opacidad del color de fondo
nyro-gap = Margen alrededor de la página
nyro-radius = Radio de esquinas
nyro-web-style = Colores del sitio web
nyro-layout-type-header = Barra lateral y pestañas
nyro-layout-type = Barra de direcciones y pestañas
nyro-layout-type-single = En la barra lateral
nyro-layout-type-multiple = Dirección arriba
nyro-layout-type-collapsed = Solo iconos
nyro-newtab-top = Colocar el botón de nueva pestaña arriba cuando se muestra
nyro-clear-tabs = Mostrar el botón de limpiar pestañas
nyro-tab-scroll = Mostrar el botón para desplazarse hasta la pestaña seleccionada
nyro-pin-bg = Mostrar un fondo detrás de los iconos de sitios favoritos
nyro-address = Barra de direcciones y vista dividida
nyro-domain = Mostrar solo el dominio en la barra lateral
nyro-pane-bars = Usar una barra de herramientas separada para cada panel en vista dividida
nyro-full-url = Mostrar URLs completas en estas barras de herramientas
nyro-tint = Tintear las barras de herramientas de vista dividida
nyro-tint-description = Cada barra de herramientas toma el color de su página.
nyro-autohide = Ocultar automáticamente las barras de herramientas
nyro-autohide-bar = Ocultar la barra de herramientas superior
nyro-autohide-both = Mostrar ambas barras juntas en el borde de la ventana
nyro-autohide-move = Animar la barra lateral
nyro-autohide-motion-note = Aplica a esta barra lateral incluso cuando las animaciones de Windows se reducen.
nyro-autohide-flash = Mostrar brevemente la barra lateral al cambiar de pestañas
nyro-autohide-toast = Notificar sobre nuevas pestañas de fondo
nyro-backdrop-note = Disponible cuando Windows soporta transparencia para esta ventana.
nyro-native-error = Esta sección no se pudo cargar. Selecciónala de nuevo para intentar de nuevo.
nyro-back = Atrás
nyro-all-results = Buscar en el sitio web, seguridad y configuración de cuenta también
nyro-extensions-menu-only = Mostrar solo los iconos de extensiones en el menú de extensiones
nyro-traffic = Mostrar velocidad de red
nyro-traffic-note = Velocidad de descarga ↓ y subida ↑ en todas las ventanas de NYRO (Mbit/s). Solo se mide si esta opción está activada.
nyro-sidebar = Comportamiento de la barra lateral
nyro-fixed =
    .label = Siempre visible
nyro-overlay =
    .label = Superponer a la página
nyro-push =
    .label = Desplazar la página
nyro-fixed-note = Las pestañas permanecen junto a la página.
nyro-overlay-note = En el borde de la ventana, las pestañas aparecen sobre la página.
nyro-push-note = Las pestañas mueven la página al lado. La barra de herramientas superior permanece fija.
nyro-fonts = Tipografías, tamaño de texto y zoom
nyro-glass = Usar la transparencia de Windows en la ventana
nyro-autohide-bar-note = Disponible con la barra de direcciones en la parte superior.

nyro-routes = Abrir enlaces en Espacios
nyro-routes-external = Enlaces desde otras aplicaciones
nyro-routes-recent = Último Espacio
nyro-routes-add = Añadir regla
nyro-routes-contains = La URL contiene
nyro-routes-equal = La URL es igual a
nyro-routes-regex = Expresión regular
nyro-routes-match =
    .aria-label = Condición
nyro-routes-reference =
    .aria-label = Dirección o patrón
nyro-routes-target =
    .aria-label = Espacio de destino
nyro-routes-save = Guardar
nyro-routes-remove = Eliminar
nyro-routes-invalid = La expresión regular es inválida.

nyro-backup = Transferir ajustes
nyro-backup-local = Guarda o carga los ajustes de este perfil en un archivo JSON local.
nyro-backup-excludes = Sin cookies, contraseñas, historial ni marcadores.
nyro-backup-export = Exportar
nyro-backup-all = Seleccionar todos los grupos
nyro-backup-home = Páginas de inicio
nyro-backup-width = Ancho de la barra lateral
nyro-backup-review = Revisa los cambios. Importa solo archivos de confianza.
nyro-backup-saved = Ajustes guardados.
nyro-backup-error = Error de transferencia. Comprueba el archivo y la selección.
nyro-backup-skipped = Elementos omitidos ({ $count })
nyro-backup-undo = Deshacer
nyro-backup-undone = Importación deshecha.
nyro-backup-optional = Seleccionar por separado
nyro-backup-delete = Puede eliminar datos guardados al salir.
nyro-backup-on = Activado
nyro-backup-off = Desactivado
nyro-backup-import-title = Importar ajustes
nyro-backup-export-title = Exportar ajustes
nyro-backup-incomplete = No se han podido deshacer todos los cambios. Revisa los ajustes.
nyro-show-tab-memory = Mostrar el uso de memoria al pasar el cursor sobre una pestaña
