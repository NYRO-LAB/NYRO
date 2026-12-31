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

zen-settings-window-language = Idioma do { -brand-short-name }
zen-settings-window-language-note = Alterar o idioma pode facilitar o rastreio da sua atividade pelos sites.
zen-settings-window-language-more =
    .label = Mais idiomas…
zen-settings-window-website-languages = Idiomas preferidos para sites
zen-settings-window-website-languages-button = Escolher…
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
nyro-dislikes = Mostrar o número de “Não gosto” no YouTube
nyro-dislikes-description = Estimativa do Return YouTube Dislike. Envia o ID de cada vídeo aberto para returnyoutubedislikeapi.com. Desativado em janelas privadas.
nyro-preview = Pré-visualização · Atualizações manuais
nyro-import = Importar do Zen
nyro-preload = Pré-carregar páginas
nyro-preload-description = Permitir que os sites carreguem o conteúdo ligado antes de clicar.
nyro-protection = Mostrar o escudo na barra de endereço
nyro-protection-description = Ver quais rastreadores foram bloqueados e as exceções para este site.
nyro-profiles = Perfis e Importação
nyro-local = Seus perfis
nyro-new-profile = Novo perfil
nyro-current = Ativo
nyro-switch = Definir como padrão
nyro-profile-details =
    .aria-label = Detalhes para “{ $name }”
    .title = Detalhes do perfil
nyro-rename = Renomear
nyro-launch = Abrir numa nova janela
nyro-remove = Eliminar…
nyro-folder-profile = Pasta do perfil
nyro-folder-cache = Pasta local
nyro-folder-open = Abrir
nyro-profile-in-use = Este perfil já está aberto.
nyro-profile-protected = Este perfil ainda é necessário e não pode ser eliminado.
nyro-profile-error = A ação do perfil não pôde ser concluída.
nyro-profile-conflict = A lista de perfis mudou. Reinicie o NYRO para atualizá-lo.
nyro-restart-group = Reiniciar
nyro-restart-nyro = Aplica a todas as janelas abertas
nyro-restart-safe = Sem extensões…
nyro-restart = Reiniciar
nyro-switched = Sair do NYRO completamente e abri-lo novamente para usar “{ $name }”.
nyro-source-label = Perfil Zen
nyro-standard = Predefinido
nyro-target = Importar para o seu perfil padrão do NYRO
nyro-target-description = Adiciona dados sem substituir os seus. Os cookies e as sessões permanecem separados.
nyro-data = Escolher dados…
nyro-instructions = Fechar o Zen e escolher o que trazer do “{ $name }”.
nyro-no-source = Nenhum perfil Zen encontrado. Escolha uma pasta manualmente.
nyro-choose = Navegar…
nyro-bookmarks = Marcadores e pastas
nyro-history = Histórico de navegação
nyro-spaces = Espaços, separadores fixados e separadores abertos
nyro-spaces-description = Disponível após reiniciar. As endereços web podem conter dados pessoais. O navegador pode carregar estas páginas ao iniciar.
nyro-appearance = Cores, granulação, barras de ferramentas e posição dos separadores
nyro-excluded = Continua autenticado nas tuas contas no NYRO. Os cookies, palavras-passe, dados de formulário e armazenamento do website do Zen nunca são importados.
nyro-passwords = Palavras-passe guardadas
nyro-passwords-note = Importar palavras-passe separadamente a partir de um ficheiro. As palavras-passe em ficheiros CSV são legíveis como texto simples.
nyro-password-manager = Gestor de palavras-passe
nyro-cancel = Cancelar
nyro-start = Importar
nyro-confirm = Confirmar a seleção
nyro-summary = Importar os dados selecionados no teu perfil padrão "{ $target }"? As entradas existentes serão mantidas. As definições selecionadas substituirão as definições correspondentes no NYRO.
nyro-working = A importar dados…
nyro-done = Importação concluída. Algumas definições entram em vigor após reiniciar.
nyro-done-spaces = Importação preparada. Fecha o NYRO e abre-o novamente para ver os teus espaços e separadores.
nyro-nothing = Não foram encontradas novas entradas ou definições correspondentes.
nyro-close = Fechar
nyro-invalid = Selecionar uma pasta de perfil Zen local.
nyro-busy = Fechar o Zen e outras janelas de perfil e tentar novamente.
nyro-wrong-profile = Abre primeiro o teu perfil padrão do NYRO. Se o tiveres apenas selecionado, reinicia o NYRO.
nyro-pending = Uma importação de espaços está pendente. Reinicia o NYRO primeiro.
nyro-missing = O perfil carece de alguns dos dados selecionados. Altera a tua seleção.
nyro-failed = A importação não pôde terminar. As entradas já adicionadas são mantidas. Verifica as permissões da pasta e o espaço disponível.
nyro-nav-appearance = Aparência
nyro-nav-advanced = Controlos e desempenho
nyro-nav-links = Links e pré-visualizações
nyro-nav-home = Início e novos separadores
nyro-nav-files = Descargas e ficheiros
nyro-nav-privacy = Privacidade e segurança
nyro-nav-passwords = Palavras-passe e preenchimento automático
nyro-nav-permissions = Permissões e dados do site
nyro-nav-accessibility = Acessibilidade
nyro-nav-sync = Conta e sincronização
nyro-tabs-browsing = Pré-visualizações de separadores, grupos e navegação
nyro-search-details = Sugestões de endereço e atalhos de pesquisa
nyro-language-details = Idioma do navegador, traduções e dicionários
nyro-hardware-note = Desative as definições de desempenho recomendadas para alterar isto.
nyro-memory = Libertar memória não utilizada
nyro-memory-description = Liberta memória do NYRO e dos separadores abertos. Pode ocorrer uma breve pausa.
nyro-memory-release = Libertar memória
nyro-memory-running = A libertar memória…
nyro-memory-done = Concluído. Todos os separadores continuam abertos.
nyro-memory-error = Não foi possível libertar memória.
nyro-audio-label = Indicador de áudio do separador
nyro-audio-note = Clique no altifalante para silenciar o separador.
nyro-audio-wave =
    .label = Onda suave
nyro-audio-strong =
    .label = Onda intensa
nyro-audio-badge =
    .label = Ícone redondo
nyro-audio-standard =
    .label = Predefinido
nyro-audio-animate = Animar a onda de áudio
nyro-audio-animate-note = A onda move-se mesmo quando as animações do Windows estão reduzidas.
nyro-window-style = Cores, janelas e espaçamento
nyro-scheme = Esquema de cores do navegador
nyro-system =
    .label = Sistema
nyro-light =
    .label = Claro
nyro-dark =
    .label = Escuro
nyro-auto =
    .label = Automático
nyro-raised = Sombreamento abaixo da página e do separador ativo
nyro-dots = Três botões coloridos da janela
nyro-space-background = Fundo do espaço atual
nyro-pattern = Textura
nyro-pattern-none =
    .label = Nenhum
nyro-pattern-grain =
    .label = Grão
nyro-texture = Intensidade da textura
nyro-opacity = Opacidade da cor de fundo
nyro-gap = Margem em redor da página
nyro-radius = Raio de canto
nyro-web-style = Cores do website
nyro-layout-type-header = Barra lateral e separadores
nyro-layout-type = Barra de endereço e separadores
nyro-layout-type-single = Na barra lateral
nyro-layout-type-multiple = Endereço no topo
nyro-layout-type-collapsed = Apenas ícones
nyro-newtab-top = Colocar o botão do novo separador no topo quando visível
nyro-clear-tabs = Mostrar o botão de limpar separadores
nyro-tab-scroll = Mostrar o botão para rolar até ao separador selecionado
nyro-pin-bg = Mostrar um fundo atrás dos ícones dos sites favoritos
nyro-address = Barra de endereço e vista dividida
nyro-domain = Mostrar apenas o domínio na barra lateral
nyro-pane-bars = Usar uma barra de ferramentas separada para cada painel na vista dividida
nyro-full-url = Mostrar URLs completas nessas barras de ferramentas
nyro-tint = Tintar as barras de ferramentas da vista dividida
nyro-tint-description = Cada barra de ferramentas assume a cor da sua página.
nyro-autohide = Esconder automaticamente as barras de ferramentas
nyro-autohide-bar = Ocultar barra de ferramentas superior
nyro-autohide-both = Mostrar ambas as barras juntas na borda da janela
nyro-autohide-move = Animar barra lateral
nyro-autohide-motion-note = Aplica-se a esta barra lateral mesmo quando as animações do Windows estão reduzidas.
nyro-autohide-flash = Mostrar brevemente a barra lateral ao trocar separadores
nyro-autohide-toast = Notificar sobre novos separadores de fundo
nyro-backdrop-note = Disponível quando o Windows suporta transparência para esta janela.
nyro-native-error = Esta secção não pôde ser carregada. Selecione-a novamente para tentar novamente.
nyro-back = Voltar
nyro-all-results = Pesquisar no site, nas definições de segurança e na conta também
nyro-extensions-menu-only = Mostrar ícones de extensões apenas no menu de extensões
nyro-traffic = Mostrar velocidade de rede
nyro-traffic-note = Velocidade de transferência ↓ e envio ↑ em todas as janelas do NYRO (Mbit/s). Só é medida quando a opção está ativa.
nyro-sidebar = Comportamento da barra lateral
nyro-fixed =
    .label = Sempre visível
nyro-overlay =
    .label = Sobrepor à página
nyro-push =
    .label = Deslocar a página
nyro-fixed-note = Os separadores permanecem ao lado da página.
nyro-overlay-note = Na borda da janela, os separadores aparecem sobre a página.
nyro-push-note = Os separadores movem a página para o lado. A barra de ferramentas superior fica fixa.
nyro-fonts = Fontes, tamanho de texto e zoom
nyro-glass = Usar transparência do Windows na janela
nyro-autohide-bar-note = Disponível com a barra de endereço no topo.

nyro-routes = Abrir links nos Espaços
nyro-routes-external = Links de outras aplicações
nyro-routes-recent = Espaço mais recente
nyro-routes-add = Adicionar regra
nyro-routes-contains = URL contém
nyro-routes-equal = URL igual
nyro-routes-regex = Expressão regular
nyro-routes-match =
    .aria-label = Condição
nyro-routes-reference =
    .aria-label = Endereço ou padrão
nyro-routes-target =
    .aria-label = Espaço de destino
nyro-routes-save = Guardar
nyro-routes-remove = Remover
nyro-routes-invalid = A expressão regular é inválida.

nyro-backup = Transferir definições
nyro-backup-local = Guarde ou carregue as definições deste perfil num ficheiro JSON local.
nyro-backup-excludes = Sem cookies, palavras-passe, histórico ou marcadores.
nyro-backup-export = Exportar
nyro-backup-all = Selecionar todos os grupos
nyro-backup-home = Páginas iniciais
nyro-backup-width = Largura da barra lateral
nyro-backup-review = Reveja as alterações. Importe apenas ficheiros de confiança.
nyro-backup-saved = Definições guardadas.
nyro-backup-error = Falha na transferência. Verifique o ficheiro e a seleção.
nyro-backup-skipped = Itens ignorados ({ $count })
nyro-backup-undo = Anular
nyro-backup-undone = Importação anulada.
nyro-backup-optional = Selecionar individualmente
nyro-backup-delete = Pode apagar dados guardados ao sair.
nyro-backup-on = Ativado
nyro-backup-off = Desativado
nyro-backup-import-title = Importar definições
nyro-backup-export-title = Exportar definições
nyro-backup-incomplete = Não foi possível anular algumas alterações. Verifique as definições.
nyro-show-tab-memory = Mostrar a utilização de memória ao passar o cursor sobre um separador
