# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

zen-settings-window-title = 
    .title = Configurações
zen-settings-window-restart-note = Terá efeito após reiniciar o { -brand-short-name }

## Sidebar

zen-settings-window-pane-general = Geral
zen-settings-window-pane-appearance = Aparência
zen-settings-window-pane-tabs = Abas
zen-settings-window-pane-integrations = Integrações
zen-settings-window-pane-containers = Contêineres
zen-settings-window-pane-links = Links
zen-settings-window-pane-search = Pesquisa
zen-settings-window-pane-language = Idioma
zen-settings-window-pane-shortcuts = Atalhos
zen-settings-window-pane-advanced = Avançado
zen-settings-window-filter = 
    .placeholder = Pesquisa
zen-settings-window-filter-results = Resultados da Pesquisa
zen-settings-window-filter-no-results = Nenhuma configuração corresponde a sua busca.
zen-settings-window-filter-more = Pesquisar em Mais Configurações
zen-settings-window-link-privacy = Privacidade e Segurança
zen-settings-window-link-passwords = Senhas e Preenchimento automático
zen-settings-window-link-permissions = Permissões
zen-settings-window-link-accessibility = Acessibilidade
zen-settings-window-link-mods = Mods
zen-settings-window-link-more = Mais Configurações
zen-settings-window-link-donate = Doar
zen-settings-window-link-about = Sobre { -brand-short-name }

## General

zen-settings-window-default-browser = { -brand-short-name } funciona melhor como seu navegador padrão
zen-settings-window-default-browser-button = Definir { -brand-short-name } como seu navegador padrão
zen-settings-window-startup-header = Inicializar
zen-settings-window-launch-on-login = Abrir o { -brand-short-name } automaticamente quando o seu computador iniciar
zen-settings-window-restore-session = Abrir janelas e abas anteriores
zen-settings-window-continue-where-left-off = Continuar de onde você parou
zen-settings-window-check-default-browser = Sempre verifique se { -brand-short-name } é o seu navegador padrão
zen-settings-window-downloads-header = Downloads
zen-settings-window-download-location = Local de download
zen-settings-window-download-location-other = 
    .label = Outros…
zen-settings-window-download-location-ask = 
    .label = Perguntar sempre
zen-settings-window-download-location-picker = Escolher pasta de download
zen-settings-window-updates-header = Atualizações
zen-settings-window-update-version = Versão { $version }
zen-settings-window-update-check = Procurar por atualizações...
zen-settings-window-update-history = Histórico de atualizações
zen-settings-window-update-history-button = Mostrar…

## Appearance

zen-settings-window-layout-header = Layout
zen-settings-window-layout = Layout da Barra Lateral
zen-settings-window-layout-single = Barra lateral única
zen-settings-window-layout-multiple = Múltiplas Barras
zen-settings-window-layout-collapsed = Barra Lateral colapsada
zen-settings-window-tabs-right = Mostrar abas na direita
zen-settings-window-newtab-button = Mostrar o botão de nova aba na lista de abas
zen-settings-window-newtab-button-top = Manter o botão de nova acima das abas
zen-settings-window-toolbar-tint = Pintar barras de ferramentas do painel com a cor da página
zen-settings-window-toolbar-tint-description = Na visão dividida, a barra de ferramentas de cada painel pega a cor da sua página.
zen-settings-window-backdrop-header = Janela
zen-settings-window-backdrop = Fundo da janela
zen-settings-window-backdrop-description = O material que o Windows desenha atrás das janelas do { -brand-short-name }
zen-settings-window-backdrop-mica = 
    .label = Mica
zen-settings-window-backdrop-mica-alt = 
    .label = Alt Mica
zen-settings-window-backdrop-acrylic = 
    .label = Acrílico

## Tabs

zen-settings-window-tabs-header = Funcionamento
zen-settings-window-tabs-links-in-tabs = Abrir links em abas ao invés de novas janelas
zen-settings-window-tabs-switch-to-new = Ao abrir links ou mídia em uma nova aba, alternar imediatamente para ela
zen-settings-window-tabs-app-links-next-to-active = Abrir links de apps próximo à sua aba ativa
zen-settings-window-tabs-recently-used-on-close = Ir para a aba usada mais recentemente ao fechar uma aba
zen-settings-window-tabs-close-on-back = Fechar uma aba quando voltar sem histórico
zen-settings-window-tabs-warn-on-close = Perguntar antes de fechar várias abas
zen-settings-window-tabs-warn-on-quit =
    { PLATFORM() ->
        [macos] Avisar antes de sair com ⌘Q
        [windows] Avisar antes de sair com Ctrl+Shift+Q
       *[other] Avisar antes de sair com Ctrl+Q
    }
zen-settings-window-ctrl-tab-header = Ctrl+Tab
zen-settings-window-tabs-ctrl-tab-recent = Alternar entre as abas na ordem usada recentemente
zen-settings-window-tabs-ctrl-tab-ignore-pending = Pular abas que não estão carregadas
zen-settings-window-tabs-ctrl-tab-ignore-essentials = Pular abas essenciais
zen-settings-window-pinned-header = Abas Fixadas
zen-settings-window-pinned-restore = Restaurar abas fixadas para sua URL original fixada na inicialização
zen-settings-window-pinned-separate-essentials = Manter os Essenciais separados para cada contêiner
zen-settings-window-integrations-description = Passe o mouse sobre uma aba fixada ou Essencial para ver o que há de novo nela, leia-a com a própria sessão. Nada é enviado em qualquer outro lugar.
zen-settings-window-integrations-enabled = Mostrar pré-visualizações dinâmicas ao passar o mouse sobre abas fixadas e essenciais
zen-settings-window-integrations-services-header = Serviços
zen-settings-window-integrations-calendar = Os eventos de hoje nas abas do Google Agenda
zen-settings-window-integrations-gmail = E-mail não lido nas abas do Gmail
zen-settings-window-integrations-notion = Páginas recentes nas abas do Notion
zen-settings-window-integrations-figma = Arquivos recentes nas abas do Figma
zen-settings-window-spaces-header = Espaços
zen-settings-window-spaces-sync-pinned-only = Sincronizar apenas abas fixadas entre janelas
zen-settings-window-spaces-force-container = Alternar para o espaço onde um contêiner é definido como padrão ao abrir abas de contêiner
zen-settings-window-spaces-hide-default-container = Ocultar o indicador de contêiner padrão de um espaço

## Containers

zen-settings-window-containers-description = Os contêineres mantêm cookies e logins separados. Arraste para reordená-los.
zen-settings-window-containers-add = Adicionar Contêiner...
zen-settings-window-containers-edit = 
    .title = Editar
zen-settings-window-containers-remove = 
    .title = Excluir
zen-settings-window-containers-remove-title = Remover este contêiner?
# Variables:
#   $count (Number): number of tabs that will be closed
zen-settings-window-containers-remove-body =
    { $count ->
        [one] Remover este contêiner fecha { $count } abas.
       *[other] Remover este contêiner fecha { $count } abas.
    }
zen-settings-window-containers-remove-confirm = Excluir
zen-settings-window-containers-remove-cancel = Cancelar

## Links

zen-settings-window-little-header = Mini { -brand-short-name }
zen-settings-window-little-description = Mini { -brand-short-name } é uma janela do { -brand-short-name } menor e mais simples, perfeita para links de outros aplicativos ou links temporários que você não quer na janela principal do { -brand-short-name }.
zen-settings-window-little-global-shortcut = Abra o Mini { -brand-short-name } com seu atalho a partir de qualquer app
# Variables:
#   $shortcut (String): the keyboard shortcut, e.g. ⌥⌘N
zen-settings-window-little-global-shortcut-key = Abra o Mini { -brand-short-name } com seu { $shortcut } a partir de qualquer app
zen-settings-window-little-external-links = Links de outros aplicativos abrem no Mini { -brand-short-name }
zen-settings-window-glance-header = Glance
zen-settings-window-glance-description = Glance abre um link em uma pré-visualização no topo da aba atual. É perfeito para pesquisas rápidas.
zen-settings-window-glance-trigger = Abra o Glance ao clicar em links com { $shortcut } mantido
zen-settings-window-glance-external-links = Abrir Glance quando clicar em links para outros sites
zen-settings-window-glance-external-links-note = Isto só afeta as abas Essenciais e fixadas
zen-settings-window-space-routing = Escolha onde links abrem dentro de { -brand-short-name }.
zen-settings-window-space-routing-button = Roteamento de Espaço...

## Search

zen-settings-window-search-engine = Mecanismo de pesquisa padrão
zen-settings-window-search-suggestions = Mostrar sugestões de pesquisa
zen-settings-window-search-suggestions-private = Mostrar sugestões de pesquisa em janelas privadas
zen-settings-window-site-search-key = Key that starts searching a site
zen-settings-window-site-search-key-description = Press it after typing a site or its keyword in the address bar.
zen-settings-window-site-search-key-tab = 
    .label = Tab
zen-settings-window-site-search-key-tab-or-space = 
    .label = Tab or Space
zen-settings-window-search-engines-header = Motores de Busca
zen-settings-window-search-engines-description = Digite a palavra-chave de um motor na barra de endereços para pesquisar com ele. Desligue um motor para ocultá-lo da pesquisa.
zen-settings-window-search-keyword = 
    .placeholder = Palavra-chave
    .aria-label = Palavra-chave
zen-settings-window-search-engine-remove = 
    .title = Excluir
zen-settings-window-search-add = Adicionar Mecanismo de Pesquisa…
zen-settings-window-search-restore = Restaurar Padrões

## Language

zen-settings-window-language = Idioma do { -brand-short-name }
zen-settings-window-language-note = Mudar isso poderia tornar mais fácil para sites rastrearem você.
zen-settings-window-language-more = 
    .label = Mais idiomas...
zen-settings-window-website-languages = Idiomas preferidos para sites
zen-settings-window-website-languages-button = Escolher…
zen-settings-window-translations-header = Traduções
zen-settings-window-translations-enabled = Traduzir páginas da web
zen-settings-window-translations-offer = Oferecer para traduzir páginas em outras línguas
zen-settings-window-translations-languages = Idiomas para sempre ou nunca serem traduzidos
zen-settings-window-translations-button = Configurações de Tradução...
zen-settings-window-spelling-header = Verificar ortografia
zen-settings-window-spellcheck = Verificar sua ortografia enquanto digita
zen-settings-window-dictionaries = Dicionários
zen-settings-window-dictionaries-download = Baixar Dicionários…

## Shortcuts

zen-settings-window-shortcuts-search = 
    .placeholder = Digite o nome de uma funcionalidade ou atalho
zen-settings-window-shortcuts-header = Atalhos do Teclado
zen-settings-window-shortcuts-description = Selecione um atalho, e em seguida, clique nas teclas para gravar novos. Pressione Delete para remover ou Escape para cancelar.
zen-settings-window-shortcuts-customized = Seus Atalhos
zen-settings-window-shortcuts-conflict = 
    .aria-label = Quando um site usa o mesmo atalho
zen-settings-window-shortcuts-conflict-both = 
    .label = Usar Ambos
zen-settings-window-shortcuts-conflict-zen = 
    .label = Preferir { -brand-short-name }
zen-settings-window-shortcuts-conflict-website = 
    .label = Preferir website
zen-settings-window-shortcuts-conflict-both-description = Pressione o atalho uma vez para usar o atalho do site. Pressione duas vezes para usar o atalho do { -brand-short-name }.
zen-settings-window-shortcuts-conflict-zen-description = Quando um site usa o mesmo atalho, o atalho do { -brand-short-name } sempre é executado.
zen-settings-window-shortcuts-conflict-website-description = Quando um site usa o mesmo atalho, o atalho do site sempre é executado.
zen-settings-window-shortcuts-conflict-reserved-description = { -brand-short-name } sempre executa este atalho, então os sites não podem assumí-lo.
zen-settings-window-shortcuts-reset-one = Redefinir Atalho para Padrão
zen-settings-window-shortcuts-more = •••
    .title = Mais
zen-settings-window-shortcuts-menu-remove = 
    .label = Remover Atalho
zen-settings-window-shortcuts-menu-reset-all = 
    .label = Redefinir Todos os Atalhos
zen-settings-window-shortcuts-menu-extensions = 
    .label = Atalhos de Extensão…
zen-settings-window-shortcuts-unassigned = ---
zen-settings-window-shortcuts-recording = Pressionar as teclas…
zen-settings-window-shortcuts-no-window = Abrir uma janela do { -brand-short-name } para ver e alterar seus atalhos.
zen-settings-window-shortcuts-no-results = Nenhum atalho corresponde à sua pesquisa.

## Sync

zen-settings-window-sync-signed-out = Leve { -brand-short-name } com você
zen-settings-window-sync-signed-out-description = Faça login para sincronizar seus espaços, favoritos, senhas e muito mais entre os dispositivos.
zen-settings-window-sync-sign-in = Iniciar Sessão…
zen-settings-window-sync-account-header = Conta
zen-settings-window-sync-manage-account = Gerenciar Conta
zen-settings-window-sync-not-verified = Esta conta precisa ser verificada
zen-settings-window-sync-login-failed = Entre novamente para continuar sincronizando
zen-settings-window-sync-sign-in-again = Entre novamente...
zen-settings-window-sync-header = Sincronizar
zen-settings-window-sync-settings = Configurações de Sincronização...
zen-settings-window-dialog-done = Pronto
zen-settings-window-dialog-close = 
    .title = Fechar
    .aria-label = Fechar
zen-settings-window-sync-off = A sincronização está desativada
zen-settings-window-sync-turn-on = Ativar sincronização…
zen-settings-window-sync-status = Status
zen-settings-window-sync-status-syncing = Sincronizando…
zen-settings-window-sync-status-never = Não está sincronizado ainda
zen-settings-window-sync-status-just-now = Atualizado agora mesmo
# Variables:
#   $date (Date): when the last sync finished
zen-settings-window-sync-status-date = Atualizado em { DATETIME($date, dateStyle: "medium", timeStyle: "short") }
zen-settings-window-sync-now = Sincronizar Agora
zen-settings-window-sync-engine-spaces = Espaços
zen-settings-window-sync-spaces-unpinned = Incluir abas não fixadas
zen-settings-window-sync-spaces-unpinned-description = Também sincronize as abas normais de cada espaço, não apenas suas abas fixadas e pastas.
zen-settings-window-sync-engine-bookmarks = Favoritos
zen-settings-window-sync-engine-history = Histórico
zen-settings-window-sync-engine-tabs = Abrir abas
zen-settings-window-sync-engine-passwords = Senhas
zen-settings-window-sync-engine-addons = Extensões
zen-settings-window-sync-engine-prefs = Configurações
zen-settings-window-sync-note = Os dados sincronizados são criptografados de ponta a ponta.
zen-settings-window-sync-connect-device = Conecte outro Dispositivo…
zen-settings-window-sync-sign-out = Encerrar Sessão…
zen-settings-window-sync-more = Mais Configurações de Sincronização…

## Advanced

zen-settings-window-browsing-header = Navegando
zen-settings-window-smooth-scroll = Usar rolagem suave
zen-settings-window-autoscroll = Usar auto-rolagem
zen-settings-window-caret-browsing = Sempre use as teclas do cursor para navegar nas páginas
zen-settings-window-find-as-you-type = Procurar texto quando você começar a digitar
zen-settings-window-media-header = Mídia
zen-settings-window-drm = Reproduzir conteúdo controlado por DRM
zen-settings-window-pip-toggle = Exibir controles de vídeo do picture-in-picture
zen-settings-window-pip-auto = Ativar picture-in-picture quando você sair de uma aba de vídeo
zen-settings-window-window-header = Janela
zen-settings-window-haptic-feedback = Retorno tátil ao reordenar as abas
zen-settings-window-drag-from-content = Arraste a janela a partir do topo da página
zen-settings-window-compact-flash-popup = Mostrar brevemente a barra de ferramentas ao alternar abas no modo compacto
zen-settings-window-performance-header = Desempenho
zen-settings-window-more-settings = Mais Configurações…

## NYRO
nyro-dislikes = Mostrar o número de “Não gostei” no YouTube
nyro-dislikes-description = Estimativa do Return YouTube Dislike. Envia o ID de cada vídeo aberto para returnyoutubedislikeapi.com. Desativado em janelas privativas.
nyro-preview = Prévia · Atualizações manuais
nyro-import = Importar do Zen
nyro-preload = Pré-carregar páginas
nyro-preload-description = Permitir que os sites carreguem conteúdo vinculado antes de você clicar.
nyro-protection = Mostrar o escudo na barra de endereços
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
nyro-launch = Abrir em uma nova janela
nyro-remove = Excluir…
nyro-folder-profile = Pasta do perfil
nyro-folder-cache = Pasta local
nyro-folder-open = Abrir
nyro-profile-in-use = Este perfil já está aberto.
nyro-profile-protected = Este perfil ainda é necessário e não pode ser excluído.
nyro-profile-error = A ação do perfil não pôde ser concluída.
nyro-profile-conflict = A lista de perfis mudou. Reinicie o NYRO para atualizá-lo.
nyro-restart-group = Reiniciar
nyro-restart-nyro = Aplica a todas as janelas abertas
nyro-restart-safe = Sem extensões…
nyro-restart = Reiniciar
nyro-switched = Sair do NYRO completamente e abri-lo novamente para usar “{ $name }”.
nyro-source-label = Perfil Zen
nyro-standard = Padrão
nyro-target = Importar para seu perfil padrão do NYRO
nyro-target-description = Adiciona dados sem substituir os seus. Cookies e logins permanecem separados.
nyro-data = Escolher dados…
nyro-instructions = Fechar o Zen e escolher o que trazer de “{ $name }”.
nyro-no-source = Nenhum perfil Zen encontrado. Escolha uma pasta manualmente.
nyro-choose = Navegar…
nyro-bookmarks = Favoritos e pastas
nyro-history = Histórico de navegação
nyro-spaces = Espaços, abas fixas e abas da web abertas
nyro-spaces-description = Disponível após o reinício. Endereços da web podem conter dados pessoais. O navegador pode carregar essas páginas ao iniciar.
nyro-appearance = Cores, granulação, barras de ferramentas e posição da aba
nyro-excluded = Você permanece logado em suas contas no NYRO. Cookies, senhas, dados de formulários e armazenamento do site do Zen nunca são importados.
nyro-passwords = Senhas salvas
nyro-passwords-note = Importe senhas separadamente de um arquivo. Senhas em arquivos CSV são legíveis como texto simples.
nyro-password-manager = Gerenciador de senhas
nyro-cancel = Cancelar
nyro-start = Importar
nyro-confirm = Confirmar seleção
nyro-summary = Importar os dados selecionados no seu perfil padrão "{ $target }"? Entradas existentes serão mantidas. Configurações selecionadas substituirão as configurações correspondentes no NYRO.
nyro-working = Importando dados…
nyro-done = Importação concluída. Algumas configurações entram em vigor após o reinício.
nyro-done-spaces = Importação preparada. Feche o NYRO e abra-o novamente para ver seus espaços e abas.
nyro-nothing = Nenhuma nova entrada ou configuração correspondente encontrada.
nyro-close = Fechar
nyro-invalid = Selecione uma pasta de perfil Zen local.
nyro-busy = Feche o Zen e outras janelas de perfil e tente novamente.
nyro-wrong-profile = Abra primeiro seu perfil padrão do NYRO. Se você o selecionou apenas agora, reinicie o NYRO.
nyro-pending = Uma importação de espaços está pendente. Reinicie o NYRO primeiro.
nyro-missing = O perfil carece de alguns dos dados selecionados. Altere sua seleção.
nyro-failed = A importação não pôde ser concluída. Entradas já adicionadas são mantidas. Verifique as permissões da pasta e o espaço disponível.
nyro-nav-appearance = Aparência
nyro-nav-advanced = Controles e desempenho
nyro-nav-links = Links e pré-visualizações
nyro-nav-home = Início e novas abas
nyro-nav-files = Downloads e arquivos
nyro-nav-privacy = Privacidade e segurança
nyro-nav-passwords = Senhas e preenchimento automático
nyro-nav-permissions = Permissões e dados do site
nyro-nav-accessibility = Acessibilidade
nyro-nav-sync = Conta e sincronização
nyro-tabs-browsing = Pré-visualizações de abas, grupos e navegação
nyro-search-details = Sugestões de endereço e atalhos de pesquisa
nyro-language-details = Idioma do navegador, traduções e dicionários
nyro-hardware-note = Desligue as configurações de desempenho recomendadas para alterar isso.
nyro-memory = Liberar memória não utilizada
nyro-memory-description = Libera memória do NYRO e das abas abertas. Pode haver uma breve pausa.
nyro-memory-release = Liberar memória
nyro-memory-running = Liberando memória…
nyro-memory-done = Concluído. Todas as abas permanecem abertas.
nyro-memory-error = Não foi possível liberar a memória.
nyro-audio-label = Indicador de áudio da aba
nyro-audio-note = Clique no alto-falante para silenciar a aba.
nyro-audio-wave =
    .label = Onda suave
nyro-audio-strong =
    .label = Onda intensa
nyro-audio-badge =
    .label = Ícone arredondado
nyro-audio-standard =
    .label = Padrão
nyro-audio-animate = Animar a onda de áudio
nyro-audio-animate-note = A onda se move mesmo quando as animações do Windows estão reduzidas.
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
nyro-raised = Sombra abaixo da página e da aba ativa
nyro-dots = Três botões coloridos de janela
nyro-space-background = Fundo do espaço atual
nyro-pattern = Textura
nyro-pattern-none =
    .label = Nenhum
nyro-pattern-grain =
    .label = Granulação
nyro-texture = Intensidade da textura
nyro-opacity = Opacidade da cor de fundo
nyro-gap = Margem ao redor da página
nyro-radius = Raio de canto
nyro-web-style = Cores do site
nyro-layout-type-header = Barra lateral e abas
nyro-layout-type = Barra de endereços e abas
nyro-layout-type-single = Na barra lateral
nyro-layout-type-multiple = Endereço no topo
nyro-layout-type-collapsed = Apenas ícones
nyro-newtab-top = Colocar o botão da nova aba no topo quando exibido
nyro-clear-tabs = Exibir o botão de limpar abas
nyro-tab-scroll = Exibir o botão para rolar até a aba selecionada
nyro-pin-bg = Exibir um fundo atrás dos ícones dos sites favoritos
nyro-address = Barra de endereços e visual dividido
nyro-domain = Mostrar apenas o domínio na barra lateral
nyro-pane-bars = Usar uma barra de ferramentas separada para cada painel no visual dividido
nyro-full-url = Mostrar URLs completos nessas barras de ferramentas
nyro-tint = Corar as barras de ferramentas do visual dividido
nyro-tint-description = Cada barra de ferramentas assume a cor de sua página
nyro-autohide = Esconder barras de ferramentas automaticamente
nyro-autohide-bar = Esconder barra de ferramentas superior
nyro-autohide-both = Revelar ambas as barras juntas na borda da janela
nyro-autohide-move = Animar barra lateral
nyro-autohide-motion-note = Aplica-se a esta barra lateral mesmo quando as animações do Windows estão reduzidas.
nyro-autohide-flash = Mostrar brevemente a barra lateral ao alternar entre abas
nyro-autohide-toast = Notificar sobre novas abas de fundo
nyro-backdrop-note = Disponível quando o Windows suporta transparência para esta janela.
nyro-native-error = Esta seção não pôde ser carregada. Selecione-a novamente para tentar novamente.
nyro-back = Voltar
nyro-all-results = Pesquisar no site, nas configurações de segurança e de conta também
nyro-extensions-menu-only = Mostrar apenas os ícones das extensões no menu de extensões
nyro-traffic = Mostrar velocidade da rede
nyro-traffic-note = ↓ Baixar e ↑ velocidade de envio em todas as janelas NYRO (Mbit/s). Medido apenas quando ativado.
nyro-sidebar = Comportamento da barra lateral
nyro-fixed =
    .label = Sempre visível
nyro-overlay =
    .label = Sobrepor à página
nyro-push =
    .label = Deslocar a página
nyro-fixed-note = As abas permanecem ao lado da página.
nyro-overlay-note = Na borda da janela, as abas aparecem sobre a página.
nyro-push-note = As abas movem a página para o lado. A barra de ferramentas superior permanece fixa.
nyro-fonts = Fontes, tamanho do texto e zoom
nyro-glass = Usar transparência do Windows na janela
nyro-autohide-bar-note = Disponível com a barra de endereços no topo.

nyro-routes = Abrir links em Espaços
nyro-routes-external = Links de outros aplicativos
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
nyro-routes-save = Salvar
nyro-routes-remove = Remover
nyro-routes-invalid = A expressão regular é inválida.

nyro-backup = Transferir configurações
nyro-backup-local = Salve ou carregue as configurações deste perfil em um arquivo JSON local.
nyro-backup-excludes = Sem cookies, senhas, histórico nem favoritos.
nyro-backup-export = Exportar
nyro-backup-all = Selecionar todos os grupos
nyro-backup-home = Páginas iniciais
nyro-backup-width = Largura da barra lateral
nyro-backup-review = Revise as alterações. Importe apenas arquivos confiáveis.
nyro-backup-saved = Configurações salvas.
nyro-backup-error = Falha na transferência. Verifique o arquivo e a seleção.
nyro-backup-skipped = Itens ignorados ({ $count })
nyro-backup-undo = Desfazer
nyro-backup-undone = Importação desfeita.
nyro-backup-optional = Selecionar separadamente
nyro-backup-delete = Pode apagar dados salvos ao sair.
nyro-backup-on = Ativado
nyro-backup-off = Desativado
nyro-backup-import-title = Importar configurações
nyro-backup-export-title = Exportar configurações
nyro-backup-incomplete = Não foi possível desfazer algumas alterações. Verifique as configurações.
nyro-show-tab-memory = Mostrar o uso de memória ao passar o cursor sobre uma aba
