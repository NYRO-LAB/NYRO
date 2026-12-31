# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

zen-settings-window-title = 
    .title = 설정
zen-settings-window-restart-note = { -brand-short-name }을 재시작한 후 적용됩니다

## Sidebar

zen-settings-window-pane-general = 일반
zen-settings-window-pane-appearance = 모양
zen-settings-window-pane-tabs = 탭
zen-settings-window-pane-integrations = 통합
zen-settings-window-pane-containers = 컨테이너
zen-settings-window-pane-links = 링크
zen-settings-window-pane-search = 검색
zen-settings-window-pane-language = 언어
zen-settings-window-pane-shortcuts = 단축키
zen-settings-window-pane-advanced = 고급
zen-settings-window-filter = 
    .placeholder = 검색
zen-settings-window-filter-results = 검색 결과
zen-settings-window-filter-no-results = 검색에 맞는 설정이 없습니다.
zen-settings-window-filter-more = 더 많은 설정에서 검색
zen-settings-window-link-privacy = 개인정보 & 보안
zen-settings-window-link-passwords = 비밀번호 & 자동 채우기
zen-settings-window-link-permissions = 권한
zen-settings-window-link-accessibility = 접근성
zen-settings-window-link-mods = 모드
zen-settings-window-link-more = 더 많은 설정
zen-settings-window-link-donate = 후원
zen-settings-window-link-about = { -brand-short-name }에 대하여

## General

zen-settings-window-default-browser = { -brand-short-name }은 기본 브라우저로 가장 잘 작동합니다
zen-settings-window-default-browser-button = { -brand-short-name }를 기본 브라우저로 설정
zen-settings-window-startup-header = 시작
zen-settings-window-launch-on-login = { -brand-short-name }이 컴퓨터 시작 시 자동으로 켜지게 하기
zen-settings-window-restore-session = 이전 창과 탭 열기
zen-settings-window-continue-where-left-off = 끈 상태 그대로 다시 열기
zen-settings-window-check-default-browser = { -brand-short-name }이 기본 브라우저인지 항상 체크
zen-settings-window-downloads-header = 다운로드
zen-settings-window-download-location = 다운로드 위치
zen-settings-window-download-location-other = 
    .label = 기타…
zen-settings-window-download-location-ask = 
    .label = 항상 묻기
zen-settings-window-download-location-picker = 다운로드 폴더 선택
zen-settings-window-updates-header = 업데이트
zen-settings-window-update-version = 버전 { $version }
zen-settings-window-update-check = 업데이트 확인…
zen-settings-window-update-history = 업데이트 기록
zen-settings-window-update-history-button = 보기…

## Appearance

zen-settings-window-layout-header = 배치
zen-settings-window-layout = 도구막대 배치
zen-settings-window-layout-single = 하나의 도구막대
zen-settings-window-layout-multiple = 여러 개의 도구막대
zen-settings-window-layout-collapsed = 사이드바 축소
zen-settings-window-tabs-right = 탭을 오른쪽에 표시
zen-settings-window-newtab-button = 새 탭 버튼을 탭 목록에 표시
zen-settings-window-newtab-button-top = 새 탭 버튼을 탭 목록 맨 위에 표시
zen-settings-window-toolbar-tint = 페이지 색상으로 패널 툴바 색칠
zen-settings-window-toolbar-tint-description = 분할 탭에서는 각각의 패널의 툴바가 그 페이지의 색을 가집니다.
zen-settings-window-backdrop-header = 창
zen-settings-window-backdrop = 창 재질
zen-settings-window-backdrop-description = { -brand-short-name } 창 뒤에 그릴 재질
zen-settings-window-backdrop-mica = 
    .label = Mica
zen-settings-window-backdrop-mica-alt = 
    .label = Mica Alt
zen-settings-window-backdrop-acrylic = 
    .label = 아크릴

## Tabs

zen-settings-window-tabs-header = 행동
zen-settings-window-tabs-links-in-tabs = 새 창 대신 탭에서 링크 열기
zen-settings-window-tabs-switch-to-new = 링크나 미디어를 새 탭에서 열 때 바로 열기
zen-settings-window-tabs-app-links-next-to-active = 앱의 링크를 활성 탭 바로 다음에 열기
zen-settings-window-tabs-recently-used-on-close = 탭을 닫을 때 가장 최근에 쓴 탭으로 가기
zen-settings-window-tabs-close-on-back = 이전 페이지 없이 뒤로 가면 탭 닫기
zen-settings-window-tabs-warn-on-close = 여러 탭 닫을 때 묻기
zen-settings-window-tabs-warn-on-quit =
    { PLATFORM() ->
        [macos] ⌘Q로 닫을 때 경고
        [windows] Ctrl+Shift+Q로 닫을 때 경고
       *[other] Ctrl+Q로 닫을 때 경고
    }
zen-settings-window-ctrl-tab-header = Ctrl+Tab
zen-settings-window-tabs-ctrl-tab-recent = 최근에 사용된 순으로 탭 돌기
zen-settings-window-tabs-ctrl-tab-ignore-pending = 불러와지지 않은 탭 건너뛰기
zen-settings-window-tabs-ctrl-tab-ignore-essentials = 에센셜 건너뛰기
zen-settings-window-pinned-header = 고정된 탭
zen-settings-window-pinned-restore = 시작 시 고정된 탭을 초기 페이지로 되돌리기
zen-settings-window-pinned-separate-essentials = 각 컨테이너의 에센셜 분리
zen-settings-window-integrations-description = 고정된 탭이나 에센셜에 마우스를 올려, 그 탭의 고유 세션을 읽어 새로운 것이 있는지를 볼 수 있습니다. 아무 것도 밖으로 나가지 않습니다.
zen-settings-window-integrations-enabled = 고정된 탭이나 에센셜 위에 마우스를 올려 실시간 미리보기 활성화
zen-settings-window-integrations-services-header = 서비스
zen-settings-window-integrations-calendar = 구글 캘린더 탭의 오늘의 이벤트
zen-settings-window-integrations-gmail = Gmail 탭의 읽지 않은 메일
zen-settings-window-integrations-notion = Notion 탭의 최근 페이지
zen-settings-window-integrations-figma = Figma 탭의 최근 파일
zen-settings-window-spaces-header = 스페이스
zen-settings-window-spaces-sync-pinned-only = 각 창에서 고정된 탭만 동기화
zen-settings-window-spaces-force-container = 컨테이너 탭을 열 때 컨테이너가 기본으로 설정된 스페이스로 이동
zen-settings-window-spaces-hide-default-container = 스페이스 기본 컨테이너의 표시 숨기기

## Containers

zen-settings-window-containers-description = 컨테이너는 쿠키와 로그인 상태를 따로 가집니다. 드래그해 재정렬하세요.
zen-settings-window-containers-add = 컨테이너 추가…
zen-settings-window-containers-edit = 
    .title = 수정
zen-settings-window-containers-remove = 
    .title = 제거
zen-settings-window-containers-remove-title = 이 컨테이너를 제거할까요?
# Variables:
#   $count (Number): number of tabs that will be closed
zen-settings-window-containers-remove-body =
    { $count ->
        [one] 이 컨테이너를 삭제하면 { $count }개의 컨테이너 탭이 닫힙니다.
       *[other] 이 컨테이너를 삭제하면 { $count }개의 컨테이너 탭이 닫힙니다.
    }
zen-settings-window-containers-remove-confirm = 삭제
zen-settings-window-containers-remove-cancel = 취소

## Links

zen-settings-window-little-header = 작은 { -brand-short-name }
zen-settings-window-little-description = 작은 { -brand-short-name }은 작고 간단한 { -brand-short-name } 창으로, 주 { -brand-short-name } 창에서 열고 싶지 않은 임시 링크나 다른 앱의 링크를 열기에 적합합니다.
zen-settings-window-little-global-shortcut = 단축키로 작은 { -brand-short-name }을 다른 앱에서 열기
# Variables:
#   $shortcut (String): the keyboard shortcut, e.g. ⌥⌘N
zen-settings-window-little-global-shortcut-key = 다른 앱에서 { $shortcut }을 눌러 작은 { -brand-short-name } 열기
zen-settings-window-little-external-links = 다른 앱의 링크를 작은 { -brand-short-name }에서 열기
zen-settings-window-glance-header = 글랜스
zen-settings-window-glance-description = 글랜스는 현재 탭을 떠나지 않고 링크를 미리보기로 엽니다. 링크의 빠른 확인에 유용합니다.
zen-settings-window-glance-trigger = { $shortcut }를 누른 상태로 링크를 클릭해 글랜스 열기
zen-settings-window-glance-external-links = 다른 사이트의 링크를 열 때 글랜스 열기
zen-settings-window-glance-external-links-note = 이 설정은 에센셜과 고정된 탭에서만 적용됩니다
zen-settings-window-space-routing = { -brand-short-name }에서 링크가 열릴 공간을 선택하세요.
zen-settings-window-space-routing-button = 스페이스 경로…

## Search

zen-settings-window-search-engine = 기본 검색 엔진
zen-settings-window-search-suggestions = 검색 제안 보기
zen-settings-window-search-suggestions-private = 사생활 보호 창에서도 검색 제안 보기
zen-settings-window-site-search-key = 사이트 검색을 시작하는 키
zen-settings-window-site-search-key-description = 사이트 또는 키워드를 주소막대에 입력한 후 누르세요.
zen-settings-window-site-search-key-tab = 
    .label = 탭
zen-settings-window-site-search-key-tab-or-space = 
    .label = 탭 또는 스페이스
zen-settings-window-search-engines-header = 검색 엔진
zen-settings-window-search-engines-description = 주소 막대에서 엔진 키워드를 입력해 그 엔진으로 검색랄 수 있습니다. 검색에서 제외하려면 엔진을 끄세요.
zen-settings-window-search-keyword = 
    .placeholder = 키워드
    .aria-label = 키워드
zen-settings-window-search-engine-remove = 
    .title = 삭제
zen-settings-window-search-add = 검색 엔진 추가…
zen-settings-window-search-restore = 기본값으로 재설정

## Language

zen-settings-window-language = { -brand-short-name } 언어
zen-settings-window-language-note = 이 설정을 변경하면 웹사이트가 사용자를 추적하기 더 쉬워집니다.
zen-settings-window-language-more = 
    .label = 더 많은 언어…
zen-settings-window-website-languages = 웹사이트에 선호되는 언어
zen-settings-window-website-languages-button = 선택…
zen-settings-window-translations-header = 번역
zen-settings-window-translations-enabled = 웹 페이지 번역
zen-settings-window-translations-offer = 다른 언어인 페이지를 번역할지 묻기
zen-settings-window-translations-languages = 항상 번역하거나 번역하지 않을 언어
zen-settings-window-translations-button = 번역 설정…
zen-settings-window-spelling-header = 맞춤법 검사
zen-settings-window-spellcheck = 입력할 때 맞춤법을 검사
zen-settings-window-dictionaries = 사전
zen-settings-window-dictionaries-download = 사전 다운로드…

## Shortcuts

zen-settings-window-shortcuts-search = 
    .placeholder = 기능 이름 또는 단축키 입력
zen-settings-window-shortcuts-header = 키보드 단축키
zen-settings-window-shortcuts-description = 단축키를 선택하고 키를 클릭해 새 단축키를 기록합니다. Delete를 누르면 제거되고, Escape로 취소할 수 있습니다.
zen-settings-window-shortcuts-customized = 사용자 단축키
zen-settings-window-shortcuts-conflict = 
    .aria-label = 웹사이트가 같은 단축키를 사용할 경우
zen-settings-window-shortcuts-conflict-both = 
    .label = 둘 다 사용
zen-settings-window-shortcuts-conflict-zen = 
    .label = { -brand-short-name } 우선
zen-settings-window-shortcuts-conflict-website = 
    .label = 웹사이트 우선
zen-settings-window-shortcuts-conflict-both-description = 단축키를 한 번 눌러 웹사이트의 단축키를 사용합니다. 두번 누르면 { -brand-short-name }의 단축키가 사용됩니다.
zen-settings-window-shortcuts-conflict-zen-description = 웹사이트가 같은 단축키를 사용하면, { -brand-short-name }의 단축키가 항상 실행됩니다.
zen-settings-window-shortcuts-conflict-website-description = 웹사이트가 같은 단출키를 사용하면, 웹사이트의 단축키가 항상 실행됩니다.
zen-settings-window-shortcuts-conflict-reserved-description = { -brand-short-name }이 항상 이 단축키를 실행해, 웹사이트의 단축키가 실행될 수 없습니다.
zen-settings-window-shortcuts-reset-one = 단축키를 기본값으로 재설정
zen-settings-window-shortcuts-more = •••
    .title = 추가
zen-settings-window-shortcuts-menu-remove = 
    .label = 단축키 제거
zen-settings-window-shortcuts-menu-reset-all = 
    .label = 모든 단축키 재설정
zen-settings-window-shortcuts-menu-extensions = 
    .label = 확장 프로그램 단축키…
zen-settings-window-shortcuts-unassigned = ---
zen-settings-window-shortcuts-recording = 키 입력…
zen-settings-window-shortcuts-no-window = 단축키를 확인하고 변경하려면 { -brand-short-name } 창을 여세요.
zen-settings-window-shortcuts-no-results = 검색에 맞는 단축키가 없습니다.

## Sync

zen-settings-window-sync-signed-out = 어디서나 { -brand-short-name } 사용하기
zen-settings-window-sync-signed-out-description = 로그인해 스페이스, 북마크, 비밀번호 등을 기기 간 동기화할 수 있습니다.
zen-settings-window-sync-sign-in = 로그인…
zen-settings-window-sync-account-header = 계정
zen-settings-window-sync-manage-account = 계정 관리
zen-settings-window-sync-not-verified = 이 계정은 인증되어야 합니다
zen-settings-window-sync-login-failed = 로그인하여 계속 동기화 할 수 있습니다
zen-settings-window-sync-sign-in-again = 다시 로그인…
zen-settings-window-sync-header = 동기화
zen-settings-window-sync-settings = 동기화 설정…
zen-settings-window-dialog-done = 완료
zen-settings-window-dialog-close = 
    .title = 닫기
    .aria-label = 닫기
zen-settings-window-sync-off = 동기화가 꺼져 있습니다
zen-settings-window-sync-turn-on = 동기화 켜기…
zen-settings-window-sync-status = 상태
zen-settings-window-sync-status-syncing = 동기화중…
zen-settings-window-sync-status-never = 동기화되지 않음
zen-settings-window-sync-status-just-now = 방금 업데이트됨
# Variables:
#   $date (Date): when the last sync finished
zen-settings-window-sync-status-date = { DATETIME($date, dateStyle: "medium", timeStyle: "short") }에 업데이트됨
zen-settings-window-sync-now = 지금 동기화
zen-settings-window-sync-engine-spaces = 스페이스
zen-settings-window-sync-spaces-unpinned = 고정되지 않은 탭 포함
zen-settings-window-sync-spaces-unpinned-description = 고정된 탭과 폴더 뿐만 아니라, 각 스페이스의 일반 탭까지 동기화합니다.
zen-settings-window-sync-engine-bookmarks = 북마크
zen-settings-window-sync-engine-history = 기록
zen-settings-window-sync-engine-tabs = 열린 탭
zen-settings-window-sync-engine-passwords = 비밀번호
zen-settings-window-sync-engine-addons = 애드온
zen-settings-window-sync-engine-prefs = 설정
zen-settings-window-sync-note = 동기화된 데이터는 종단 간 암호화됩니다.
zen-settings-window-sync-connect-device = 다른 기기 연결…
zen-settings-window-sync-sign-out = 로그아웃…
zen-settings-window-sync-more = 더 많은 동기화 설정…

## Advanced

zen-settings-window-browsing-header = 탐색
zen-settings-window-smooth-scroll = 부드러운 스크롤 사용
zen-settings-window-autoscroll = 자동 스크롤 사용
zen-settings-window-caret-browsing = 페이지 안에서 이동할 때 항상 커서 키 사용
zen-settings-window-find-as-you-type = 타이핑하여 텍스트 검색
zen-settings-window-media-header = 미디어
zen-settings-window-drm = DRM 제어 컨텐츠 재생
zen-settings-window-pip-toggle = Picture-In-Picture 영상 조작 보기
zen-settings-window-pip-auto = 영상 탭을 떠날 때 Picture-In-Picture를 자동으로 활성화하기
zen-settings-window-window-header = 창
zen-settings-window-haptic-feedback = 탭을 재정렬할 때 햅틱 피드백 받기
zen-settings-window-drag-from-content = 페이지 최상단에서 창 드래그
zen-settings-window-compact-flash-popup = 사이드바 축소 모드에서 탭을 변경할 때 간단하게 툴바 보여주기
zen-settings-window-performance-header = 성능
zen-settings-window-more-settings = 더 많은 설정…

## NYRO
nyro-dislikes = YouTube에서 싫어요 수 표시
nyro-dislikes-description = Return YouTube Dislike의 추정치입니다. 여는 동영상마다 ID를 returnyoutubedislikeapi.com(으)로 보냅니다. 사생활 보호 창에서는 꺼집니다.
nyro-preview = 미리 보기 버전 · 수동 업데이트
nyro-import = Zen 에서 가져오기
nyro-preload = 페이지 미리 로드
nyro-preload-description = 클릭하기 전에 사이트가 연결된 콘텐츠를 먼저 로드하도록 허용합니다.
nyro-protection = 주소 표시줄에 방패 아이콘 표시
nyro-protection-description = 차단된 추적자 및 해당 웹사이트에 대한 예외 항목 확인
nyro-profiles = 프로필 및 가져오기
nyro-local = 사용자 프로필
nyro-new-profile = 새 프로필
nyro-current = 활성화됨
nyro-switch = 기본값으로 설정
nyro-profile-details =
    .aria-label = "{ $name }"의 세부 정보
    .title = 프로필 세부 정보
nyro-rename = 이름 변경
nyro-launch = 새 창에서 열기
nyro-remove = 삭제…
nyro-folder-profile = 프로필 폴더
nyro-folder-cache = 로컬 폴더
nyro-folder-open = 열기
nyro-profile-in-use = 이 프로필은 이미 열려 있습니다.
nyro-profile-protected = 이 프로필은 여전히 필요하며 삭제할 수 없습니다.
nyro-profile-error = 프로필 작업이 완료되지 않았습니다.
nyro-profile-conflict = 프로필 목록이 변경되었습니다. NYRO 를 재시작하여 새로고침하세요.
nyro-restart-group = 재시작
nyro-restart-nyro = 모든 열린 창에 적용
nyro-restart-safe = 확장성 없이…
nyro-restart = 재시작
nyro-switched = "{ $name }"을 사용하려면 NYRO 를 완전히 종료한 후 다시 엽니다.
nyro-source-label = Zen 프로필
nyro-standard = 기본값
nyro-target = 기본 NYRO 프로필로 가져오기
nyro-target-description = 본인의 데이터를 대체하지 않고 데이터를 추가합니다. 쿠키 및 로그인 정보는 분리되어 유지됩니다.
nyro-data = 데이터 선택…
nyro-instructions = Zen 을 종료하고 "{ $name }" 에서 가져올 내용을 선택하세요.
nyro-no-source = Zen 프로필을 찾을 수 없습니다. 수동으로 폴더를 선택하세요.
nyro-choose = 찾기…
nyro-bookmarks = 북마크 및 폴더
nyro-history = 방문 기록
nyro-spaces = 작업 공간, 고정 탭 및 열린 웹 탭
nyro-spaces-description = 재부팅 후 이용 가능합니다. 웹 주소에는 개인 정보가 포함될 수 있으며 브라우저는 시작 시 해당 페이지를 로드할 수 있습니다.
nyro-appearance = 색상, 입자, 도구 모음 및 탭 위치
nyro-excluded = NYRO 에서 계정에 로그인한 상태로 유지됩니다. Zen 의 쿠키, 비밀번호, 폼 데이터 및 웹사이트 저장소는 절대 가져오지 않습니다.
nyro-passwords = 저장된 비밀번호
nyro-passwords-note = 파일에서 비밀번호를 별도로 가져옵니다. CSV 파일 내 비밀번호는 일반 텍스트로 읽을 수 있습니다.
nyro-password-manager = 비밀번호 관리자
nyro-cancel = 취소
nyro-start = 가져오기
nyro-confirm = 선택 사항 확인
nyro-summary = 기본 프로필 " { $target } " 에 선택된 데이터를 가져오겠습니까? 기존 항목은 유지되며 선택된 설정은 NYRO 의 해당 설정을 대체합니다.
nyro-working = 데이터 가져오기 중…
nyro-done = 가져오기 완료. 일부 설정은 재부팅 후 적용됩니다.
nyro-done-spaces = 가져오기 준비 완료. NYRO 를 종료한 후 다시 실행하여 작업 공간과 탭을 확인하세요.
nyro-nothing = 새 항목이나 일치하는 설정을 찾을 수 없습니다.
nyro-close = 닫기
nyro-invalid = 로컬 Zen 프로필 폴더를 선택하세요.
nyro-busy = Zen 및 기타 프로필 창을 닫은 후 다시 시도하세요.
nyro-wrong-profile = 기본 NYRO 프로필을 먼저 열으세요. 선택한 경우 NYRO 를 재부팅하세요.
nyro-pending = 작업 공간 가져오기가 대기 중입니다. 먼저 NYRO 를 재부팅하세요.
nyro-missing = 프로필에는 선택된 일부 데이터가 부족합니다. 선택을 변경하세요.
nyro-failed = 가져오기가 완료되지 않았습니다. 이미 추가된 항목은 유지됩니다. 폴더 권한 및 사용 가능한 공간을 확인하세요.
nyro-nav-appearance = 외관
nyro-nav-advanced = 제어 및 성능
nyro-nav-links = 링크 및 미리보기
nyro-nav-home = 홈 및 새 탭
nyro-nav-files = 다운로드 및 파일
nyro-nav-privacy = 개인정보 및 보안
nyro-nav-passwords = 비밀번호 및 자동 채우기
nyro-nav-permissions = 권한 및 사이트 데이터
nyro-nav-accessibility = 접근성
nyro-nav-sync = 계정 및 동기화
nyro-tabs-browsing = 탭 미리보기, 그룹 및 탐색
nyro-search-details = 주소 제안 및 검색 단축키
nyro-language-details = 브라우저 언어, 번역 및 사전
nyro-hardware-note = 이 설정을 변경하려면 권장 성능 설정을 끄세요.
nyro-memory = 사용하지 않는 메모리 해제
nyro-memory-description = NYRO와 열린 탭의 메모리를 정리합니다. 잠시 멈출 수 있습니다.
nyro-memory-release = 메모리 해제
nyro-memory-running = 메모리 해제 중…
nyro-memory-done = 완료되었습니다. 모든 탭이 열려 있습니다.
nyro-memory-error = 메모리를 해제할 수 없습니다.
nyro-audio-label = 탭 오디오 표시기
nyro-audio-note = 스피커 아이콘을 클릭하면 탭의 소리가 꺼집니다.
nyro-audio-wave =
    .label = 가는 파형
nyro-audio-strong =
    .label = 굵은 파형
nyro-audio-badge =
    .label = 둥근 아이콘
nyro-audio-standard =
    .label = 기본값
nyro-audio-animate = 오디오 파동 애니메이션
nyro-audio-animate-note = Windows 애니메이션이 축소되어도 파동이 움직입니다.
nyro-window-style = 색상, 창 및 간격
nyro-scheme = 브라우저 색상 스키마
nyro-system =
    .label = 시스템
nyro-light =
    .label = 밝게
nyro-dark =
    .label = 어둡게
nyro-auto =
    .label = 자동
nyro-raised = 페이지와 활성화된 탭 아래의 그림자
nyro-dots = 세 가지 색상의 창 제어 버튼
nyro-space-background = 현재 작업 공간 배경
nyro-pattern = 질감
nyro-pattern-none =
    .label = 없음
nyro-pattern-grain =
    .label = 입자
nyro-texture = 질감 강도
nyro-opacity = 배경 색상 불투명도
nyro-gap = 페이지 주변의 여백
nyro-radius = 각 반지름
nyro-web-style = 웹사이트 색상
nyro-layout-type-header = 사이드바와 탭
nyro-layout-type = 주소 표시줄과 탭
nyro-layout-type-single = 사이드바에서
nyro-layout-type-multiple = 상단에 주소 표시
nyro-layout-type-collapsed = 아이콘만
nyro-newtab-top = 표시될 때 새 탭 버튼을 상단에 배치
nyro-clear-tabs = 탭 삭제 버튼을 표시
nyro-tab-scroll = 선택된 탭으로 스크롤하는 버튼을 표시
nyro-pin-bg = 즐겨찾기 사이트 아이콘 뒤에 배경을 표시
nyro-address = 주소 표시줄과 분할 뷰
nyro-domain = 사이드바에서 도메인만 표시
nyro-pane-bars = 분할 뷰의 각 패널에 별도의 도구 모음을 사용
nyro-full-url = 이 도구 모음에 전체 URL 표시
nyro-tint = 분할 뷰 도구 모음에 색상을 입히기
nyro-tint-description = 각 도구 모음은 해당 페이지의 색상을 따릅니다.
nyro-autohide = 도구 모음을 자동으로 숨기기
nyro-autohide-bar = 상단 도구 모음 숨기기
nyro-autohide-both = 창 가장자리에서 두 표시줄을 함께 표시
nyro-autohide-move = 사이드바 애니메이션
nyro-autohide-motion-note = Windows 애니메이션이 축소되어도 이 사이드바에 적용됨
nyro-autohide-flash = 탭 전환 시 사이드바를 잠시 표시
nyro-autohide-toast = 새 배경 탭에 알림
nyro-backdrop-note = 이 창에 대한 투명성을 지원하는 Windows 가 지원될 때 사용 가능
nyro-native-error = 이 섹션이 로드되지 않았습니다. 다시 시도하려면 선택하세요.
nyro-back = 뒤로
nyro-all-results = 웹사이트, 보안 및 계정 설정도 검색
nyro-extensions-menu-only = 확장자 아이콘은 확장자 메뉴에서만 표시
nyro-traffic = 네트워크 속도 표시
nyro-traffic-note = 모든 NYRO 창에 대해 ↓ 다운로드 및 ↑ 업로드 속도 표시 (Mbit/s). 활성화된 경우에만 측정됨.
nyro-sidebar = 사이드바 동작
nyro-fixed =
    .label = 항상 표시
nyro-overlay =
    .label = 페이지 위에 표시
nyro-push =
    .label = 페이지 옆으로 밀기
nyro-fixed-note = 탭은 페이지 옆에 유지됩니다.
nyro-overlay-note = 창 가장자리에서 탭은 페이지 위에 표시됩니다.
nyro-push-note = 탭은 페이지를 옆으로 이동시킵니다. 상단 도구 모음은 고정됩니다.
nyro-fonts = 폰트, 글자 크기 및 확대/축소
nyro-glass = 창에 Windows 투명성 사용
nyro-autohide-bar-note = 상단 주소 표시줄과 함께 사용 가능

nyro-routes = Spaces 에서 링크 열기
nyro-routes-external = 다른 앱에서 링크
nyro-routes-recent = 가장 최근 Space
nyro-routes-add = 규칙 추가
nyro-routes-contains = URL 이 포함됨
nyro-routes-equal = URL 이 일치함
nyro-routes-regex = 정규식
nyro-routes-match =
    .aria-label = 조건
nyro-routes-reference =
    .aria-label = 주소 또는 패턴
nyro-routes-target =
    .aria-label = 대상 작업 공간
nyro-routes-save = 저장
nyro-routes-remove = 제거
nyro-routes-invalid = 정규식이 유효하지 않습니다.

nyro-backup = 설정 이전
nyro-backup-local = 이 프로필의 설정을 로컬 JSON 파일로 저장하거나 불러옵니다.
nyro-backup-excludes = 쿠키, 비밀번호, 방문 기록, 북마크는 제외됩니다.
nyro-backup-export = 내보내기
nyro-backup-all = 모든 그룹 선택
nyro-backup-home = 홈페이지
nyro-backup-width = 사이드바 너비
nyro-backup-review = 변경 사항을 검토하세요. 신뢰할 수 있는 파일만 가져오세요.
nyro-backup-saved = 설정을 저장했습니다.
nyro-backup-error = 이전에 실패했습니다. 파일과 선택 항목을 확인하세요.
nyro-backup-skipped = 건너뛴 항목 ({ $count })
nyro-backup-undo = 실행 취소
nyro-backup-undone = 가져오기를 취소했습니다.
nyro-backup-optional = 개별 선택
nyro-backup-delete = 종료 시 저장된 데이터가 삭제될 수 있습니다.
nyro-backup-on = 켜짐
nyro-backup-off = 꺼짐
nyro-backup-import-title = 설정 가져오기
nyro-backup-export-title = 설정 내보내기
nyro-backup-incomplete = 일부 변경 사항을 되돌리지 못했습니다. 설정을 확인하세요.
nyro-show-tab-memory = 탭 위에 마우스를 올리면 메모리 사용량 표시
