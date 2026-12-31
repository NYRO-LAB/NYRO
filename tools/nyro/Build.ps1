# SPDX-License-Identifier: MPL-2.0
#Requires -Version 7.0
param([switch]$TestBuild, [switch]$TestWindow, [switch]$Package, [switch]$Optimized)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
. "$PSScriptRoot\SourceTools.ps1"
$objectDir = if ($Optimized) { 'o-both' } else { 'obj' }
Test-NYROConfig $objectDir
$runtime = "$root\.dotbuild\$objectDir\dist\nyro"
$ini = [IO.File]::ReadAllText("$PSScriptRoot\application.ini")
$build = [regex]::Match($ini, '(?m)^BuildID=(\d{14})\r?$').Groups[1].Value
if (!$build) { throw 'Missing NYRO build ID' }
$dest = Join-Path $root "dist\source\package-$build"
$isolated = $Optimized -and !$Package
if ($isolated) { $dest = Join-Path $root "dist\local\NYRO-$build" }
if ($TestWindow) { $TestBuild = $true }
if ($Package -and $TestBuild) { throw 'Test builds cannot be packaged' }
if ($TestBuild) { $dest = Join-Path $root ('dist\check-' + [guid]::NewGuid().ToString('N')) }
. "$PSScriptRoot\Engine.ps1"
$runtimeID = Install-NYROEngine $runtime $dest $root $objectDir
$app = Join-Path $dest "browser-$build"
$null = New-Item -ItemType Directory -Force -Path $app
function Read-Source([string]$name) {
  return [IO.File]::ReadAllText((Join-Path $root $name))
}
function Read-Entry([string]$name) {
  $entry = $archive.GetEntry($name)
  if (!$entry) { throw "Missing entry $name" }
  $reader = [IO.StreamReader]::new($entry.Open())
  try { return $reader.ReadToEnd() } finally { $reader.Dispose() }
}
function Write-Entry([string]$name, $value) {
  if ($value -is [string]) { $value = [Text.Encoding]::UTF8.GetBytes($value) }
  $entry = $archive.GetEntry($name)
  if (!$entry) { $entry = $archive.CreateEntry($name, 'NoCompression') }
  $stream = $entry.Open()
  try {
    $stream.SetLength(0)
    $stream.Write($value, 0, $value.Length)
  } finally { $stream.Dispose() }
}
function Remove-NYROSection([string]$source, [string]$start, [string]$end) {
  $from = $source.IndexOf($start, [StringComparison]::Ordinal)
  $to = $source.IndexOf($end, [Math]::Max(0, $from), [StringComparison]::Ordinal)
  if ($from -lt 0 -or $to -le $from) { throw "Unexpected preferences block $start" }
  return $source.Remove($from, $to - $from)
}
function Expand-Window([string]$path) {
  $lines = [IO.File]::ReadAllLines($path)
  $active = $true
  foreach ($line in $lines) {
    if ($line -eq "#ifdef XP_MACOSX") { $active = $false }
    elseif ($line -in "#ifndef XP_MACOSX","#ifdef XP_WIN","#endif") { $active = $true }
    elseif ($line -eq "#else") { $active = !$active }
    elseif (!$active) { continue }
    elseif ($line.EndsWith("titlebar-items.inc.xhtml")) { $titlebar }
    elseif ($line -match "^#include (.+)$") { Expand-Window (Join-Path (Split-Path $path) $Matches[1]) }
    elseif ($line -match "^#\w") { throw "Unsupported directive $line" }
    elseif (!$line.StartsWith("#")) { $line }
  }
}
function Expand-Styles([string]$path) {
  foreach ($line in [IO.File]::ReadAllLines($path)) {
    if ($line -match "^%include (.+)$") { Expand-Styles (Join-Path (Split-Path $path) $Matches[1]) }
    elseif ($line.StartsWith("%")) { throw "Unsupported directive $line" }
    else { $line }
  }
}
function Get-NYRODefaults {
  # Only the name/value/locked subset of ffprefs is supported.
  $prefs = @('pref("nyro.windowsEngine", true, locked);')
  # Apply the Windows default to cached engines as well.
  $prefs += 'pref("gfx.webrender.compositor", false);'
  $prefs += @('pref("nyro.portable", true, locked);',
    'pref("browser.shell.customIcon.enabled", false, locked);',
    # There is no separate private_browsing.exe in the portable package.
    'pref("browser.privacySegmentation.createdShortcut", true, locked);',
    'pref("browser.startup.windowsLaunchOnLogin.enabled", false, locked);')
  $prefs += @('pref("zen.keyboard.global-shortcuts.enabled", false, locked);',
    'pref("privacy.userContext.ui.enabled", false, locked);',
    'pref("zen.integrations.enabled", false, locked);',
    'pref("zen.little-window.link-activation-method", "none", locked);')
  foreach ($file in 'nyro','nyro-privacy','zen/watermark','zen/welcome','zen/updates','firefox/extensions','firefox/ai') {
    $yaml = (Read-Source "prefs/$file.yaml") -replace '(?m)^#.*$', ''
    foreach ($item in ($yaml.Trim() -split '\r?\n\s*\r?\n')) {
      if ($item -cnotmatch '^- name: ([\w.-]+)\s+value: (true|false|\d+|"[a-zA-Z-]*")(?:\s+locked: (true))?$') {
        throw "Unsupported preference in $file - $item"
      }
      $flag = if ($Matches.ContainsKey(3)) { ', locked' } else { '' }
      $prefs += 'pref("' + $Matches[1] + '", ' + $Matches[2] + $flag + ');'
    }
  }
  return [Environment]::NewLine + ($prefs -join [Environment]::NewLine) + [Environment]::NewLine
}
function Set-NYROArtwork {
  $ico = [IO.File]::ReadAllBytes("$root\src\nyro\nyro.ico")
  $icons = @{}
  for ($i = 0; $i -lt [BitConverter]::ToUInt16($ico, 4); $i++) {
    $offset = 6 + 16 * $i
    $width = [int]$ico[$offset]
    if ($width -eq 0) { $width = 256 }
    $start = [BitConverter]::ToUInt32($ico, $offset + 12)
    $size = [BitConverter]::ToUInt32($ico, $offset + 8)
    $icons[$width] = [byte[]]$ico[$start..($start + $size - 1)]
    if ($ico[$start] -ne 137) { throw 'Expected PNG icon frames' }
  }
  $branding = 'chrome/browser/content/branding/'
  foreach ($size in 16,32,48,64,128) {
    Write-Entry ($branding + "icon$size.png") $icons[$size]
  }
  foreach ($filename in 'about-logo','about-logo-private') {
    Write-Entry ($branding + "$filename.png") $icons[128]
    Write-Entry ($branding + "$filename@2x.png") $icons[256]
  }
  $data = [Convert]::ToBase64String($icons[256])
  Write-Entry ($branding + 'about-logo.svg') ('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 256 256"><image width="256" height="256" href="data:image/png;base64,' + $data + '"/></svg>')
  Write-Entry ($branding + 'nyro-outline.ico') ([IO.File]::ReadAllBytes("$root\src\nyro\nyro-outline.ico"))
  $fonts = "$root\src\nyro\fonts"
  foreach ($set in 'NYRO','latin','latin-ext','cyrillic','cyrillic-ext','vietnamese') {
    $name = "Montserrat-ExtraBold-$set.woff2"
    Write-Entry ($branding + $name) ([IO.File]::ReadAllBytes("$fonts\$name"))
  }
  Write-Entry ($branding + 'montserrat.css') (Read-Source 'src/nyro/fonts/montserrat.css')
  Write-Entry ($branding + 'Montserrat-OFL.txt') (Read-Source 'src/nyro/fonts/Montserrat-OFL.txt')
  $font64 = [Convert]::ToBase64String([IO.File]::ReadAllBytes("$fonts\Montserrat-ExtraBold-NYRO.woff2"))
  foreach ($filename in 'firefox-wordmark.svg','about-wordmark.svg') {
    Write-Entry ($branding + $filename) ('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 142 44"><style>@font-face{font-family:Montserrat;src:url(data:font/woff2;base64,' + $font64 + ') format("woff2");font-weight:800}</style><text x="71" y="37" text-anchor="middle" fill="context-fill" font-family="Montserrat,sans-serif" font-weight="800" font-size="44">NYRO</text></svg>')
  }
}
function Set-NYROStrings {
  $locales = @('en-US') + @(Get-NYROLocales).Code
  foreach ($lang in $locales) {
    foreach ($section in 'general','settings','about') {
      if (!$archive.GetEntry("localization/$lang/browser/zen-$section.ftl")) {
        throw "Missing $lang/$section bundle. Run the multilingual package stage."
      }
    }
  }
  $names = $archive.Entries.FullName -cmatch '^((chrome/[^/]+/locale/branding/brand\.properties)|(localization/[^/]+/(branding/brand|browser/(preferences/)?zen[^/]*?)\.ftl))$'
  foreach ($name in $names) {
    $before = Read-Entry $name
    $after = $before
    $additions = ''
    if ($name -cmatch '^localization/([^/]+)/browser/zen-(settings|general|about)\.ftl$') {
      $locale = if ($Matches[1] -ceq 'nb-NO') { 'nb' } else { $Matches[1] }
      $section = $Matches[2]
      $path = "locales/$locale/browser/browser/zen-$section.ftl"
      $parts = (Read-Source $path) -csplit '(?m)^## NYRO\r?$'
      if ($parts.Count -ne 2 -or $parts[1] -cnotmatch '(?m)^nyro-') {
        throw "Missing or duplicate NYRO section in $path"
      }
      if ($section -eq 'about' -and $locale -cin 'de','en-US') {
        Write-Entry $name ($parts[0] + $parts[1])
        continue
      }
      # Gecko strips Fluent comments when packaging, so split the source bundle.
      $after = $parts[0]
      $additions = $parts[1]
    }
    if ($name -eq "localization/en-US/browser/zen-general.ftl") {
      # The preview/search bundle already defines this key.
      $after = $after -creplace '(?m)^urlbar-search-mode-workspaces = Spaces\r*\n',''
    }
    $after = $after -creplace '(?m)^(?!#)(.*?)(Zen OSS Team)', '$1NYRO'
    $after = [regex]::Replace($after, '(?m)^(?!#).+$', {
      param($line)
      return $line.Value -creplace '(?<![A-Za-z0-9_])Zen(?![A-Za-z0-9_])', 'NYRO'
    })
    # The import controls refer to Zen by its original name.
    if ($additions) { $after += [Environment]::NewLine + $additions }
    if ($before -cne $after) { Write-Entry $name $after }
  }
}

$packed = "$app\omni.ja"
if (Test-Path -LiteralPath $packed) {
  try { [IO.File]::Open($packed, 'Open', 'Read', 'None').Dispose() }
  catch { throw 'Close NYRO before replacing the application archive.' }
}
Copy-Item -LiteralPath "$runtime\browser\omni.ja" -Destination $packed -Force
$revision = git -C $root rev-parse HEAD
if ($LASTEXITCODE -or $revision -cnotmatch '^[a-f0-9]{40}$') { throw 'Missing source revision' }
[IO.File]::WriteAllText("$app\application.ini", $ini.Replace('@RUNTIME_ID@', $runtimeID).Replace('@REVISION@', $revision))
Copy-Item -LiteralPath "$root\LICENSE" -Destination $dest -Force
$iconPath = "$app\chrome\icons\default"
$null = New-Item -ItemType Directory -Force -Path $iconPath
Copy-Item -LiteralPath "$root\src\nyro\nyro.ico" -Destination "$iconPath\main-window.ico" -Force
$archive = [IO.Compression.ZipFile]::Open($packed, 'Update')
try {
  $base = 'chrome/browser/content/browser/'
  # Use an offline copy of Martin Martz's original blue-purple wallpaper.
  $picture = [IO.File]::ReadAllBytes("$root\src\nyro\blue-purple.avif")
  if ([Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($picture)) -ne '2ce4d2b293611d478a57398e982e791c2ef6a628eb02c7ab11e47d8a001dfd02') {
    throw 'Unexpected new-tab artwork'
  }
  Write-Entry 'chrome/browser/content/branding/blue-purple.avif' $picture
  $feed = 'chrome/browser/builtin-addons/newtab/lib/Wallpapers/WallpaperFeed.sys.mjs'
  $source = Read-Entry $feed
  $anchor = '    const wallpapers = [' + [char]10 + '      ...records.map(record => {'
  if ($source.Split([string[]]@($anchor), [StringSplitOptions]::None).Length -ne 2 -or !$source.Contains('const PREF_SELECTED_WALLPAPER')) {
    throw 'Wallpaper feed changed'
  }
  $source = $source.Replace($anchor, (Read-Source 'src/nyro/wallpapers.inc.js') + [Environment]::NewLine + $anchor)
  $source = $source.Replace('event?.data?.deleted,', 'event?.data?.deleted?.filter(r => r.category !== "firefox" && r.title !== "blue-purple"),')
  Write-Entry $feed $source
  $actor = 'actors/AboutNewTabChild.sys.mjs'
  $source = Read-Entry $actor
  $anchor = 'if (event.type == "DOMDocElementInserted") {'
  if (!$source.Contains($anchor)) { throw "New-tab entry point changed" }
  Write-Entry $actor ($source.Replace($anchor, $anchor + [Environment]::NewLine + (Read-Source 'src/nyro/newtab-start.inc.js')))
  foreach ($variant in 'activity-stream', 'activity-stream-noscripts') {
    $html = "chrome/browser/builtin-addons/newtab/prerendered/$variant.html"
    $source = Read-Entry $html
    $anchor = "default-src 'none';"
    if (!$source.Contains($anchor) -or $source.Contains('font-src')) { throw 'New-tab font policy changed' }
    Write-Entry $html ($source.Replace($anchor, "$anchor font-src chrome://branding/content/Montserrat-ExtraBold-NYRO.woff2;"))
  }
  foreach ($variant in 'activity-stream.css', 'nova/activity-stream.css') {
    $style = "chrome/browser/builtin-addons/newtab/data/css/$variant"
    Write-Entry $style ((Read-Entry $style) + [Environment]::NewLine + (Read-Source 'src/nyro/newtab-start.css'))
  }
  $actor = 'actors/ContentSearchParent.sys.mjs'
  $source = Read-Entry $actor
  $anchor = 'let newtabSessionId = lazy.AboutNewTab.getVisitId(browser);'
  if (!$source.Contains($anchor)) { throw "New-tab search handoff changed" }
  $handoff = 'if (/^about:(?:newtab|home)(?:[?#]|$)/i.test(browser.currentURI.spec)) searchEngine = null;'
  Write-Entry $actor ($source.Replace($anchor, "$anchor`n    $handoff"))
  $ui = $base + 'contentSearchHandoffUI.mjs'
  $source = Read-Entry $ui
  $anchor = '    window.addEventListener("ContentSearchService", this);' + [char]10 + '    this._sendMsg("GetEngine");'
  $mode = 'return this.nonHandoff === "true";'
  if (!$source.Contains($anchor) -or !$source.Contains($mode)) { throw "New-tab search UI changed" }
  $source = $source.Replace($anchor, (Read-Source 'src/nyro/newtab-search.inc.js') + [char]10 + $anchor)
  Write-Entry $ui ($source.Replace($mode, 'return this.nonHandoff === "true" && !/^about:(?:newtab|home)(?:[?#]|$)/i.test(document.documentURI);'))
  # Limit pointer recall to the bottom notice during fade-out.
  $warningScript = $base + "browser-fullScreenAndPointerLock.js"
  $warning = Read-Entry $warningScript
  $oldHitTest = 'if (event.clientY <= elemRect.bottom + 50) {'
  if (!$warning.Contains($oldHitTest)) { throw "Fullscreen notice changed" }
  $newHitTest = 'if (event.clientY <= elemRect.bottom + 50 && (this._element.id !== "fullscreen-warning" || this._lastState !== "onscreen" || event.clientY >= elemRect.top - 50)) {'
  Write-Entry $warningScript ($warning.Replace($oldHitTest, $newHitTest))
  $windows = $base + 'zen-components/windows/'
  $file = $windows + 'zen-settings-window.xhtml'
  $titlebar = [regex]::Match((Read-Entry $file), '(?s)<html:h1 id="zen-settings-title"/>(.*?)</html:header>').Groups[1].Value
  if (!$titlebar.Contains("titlebar-close")) { throw "Missing window controls" }
  $ui = (Expand-Window "$root/src/zen/settings/zen-settings-window.inc.xhtml") -join [Environment]::NewLine
  $null = [xml]$ui
  Write-Entry $file $ui
  $file = $windows + 'zen-about.xhtml'
  $about = (Expand-Window "$root/src/zen/about/zen-about.inc.xhtml") -join [Environment]::NewLine
  $null = [xml]$about
  Write-Entry $file $about
  Write-Entry ($base + "zen-styles/zen-about.css") (Read-Source "src/zen/about/zen-about.css")
  $overlay = $base + "utilityOverlay.js"
  $utility = Read-Entry $overlay
  $start = $utility.IndexOf("function openAboutDialog() {")
  $end = $utility.IndexOf("function openReferralsPage()", $start)
  $old = $utility.Substring($start, $end - $start)
  if (!$old.Contains('"centerscreen,dependent,dialog=no,resizable=no,minimizable=no"')) { throw "Missing NYRO About patch" }
  Write-Entry ($windows + 'zen-about.js') (Read-Source 'src/zen/about/zen-about.js')
  Write-Entry 'modules/NYROUpdate.sys.mjs' (Read-Source 'src/nyro/NYROUpdate.sys.mjs')
  Write-Entry ($windows + 'settings/ZenSettingsWindow.mjs') (Read-Source 'src/zen/settings/ZenSettingsWindow.mjs')
  foreach ($section in "General","Advanced","Appearance","Filter","Links","Language","Search","Shortcuts") {
    Write-Entry ($windows + "settings/sections/ZenSettings$section.mjs") (Read-Source "src/zen/settings/sections/ZenSettings$section.mjs")
  }
  Write-Entry ($base + "zen-styles/zen-settings-window.css") (Read-Source "src/zen/settings/zen-settings-window.css")
  Write-Entry ($base + "nyro/Preferences.mjs") (Read-Source "src/nyro/Preferences.mjs")
  Write-Entry ($base + "nyro/embedded.css") (Read-Source "src/nyro/embedded.css")
  Write-Entry "modules/zen/settings/ZenSettings.sys.mjs" (Read-Source "src/zen/settings/ZenSettings.sys.mjs")
  Write-Entry "modules/ZenActorsManager.sys.mjs" (Read-Source "src/zen/common/sys/ZenActorsManager.sys.mjs")
  Write-Entry "actors/NYROTabMemoryChild.sys.mjs" (Read-Source "src/zen/common/actors/NYROTabMemoryChild.sys.mjs")
  foreach ($module in 'NYRODislikes','NYRODislikesParent','NYRODislikesChild') {
    Write-Entry "actors/$module.sys.mjs" (Read-Source "src/nyro/$module.sys.mjs")
  }
  Write-Entry "modules/ZenSiteDataPanel.sys.mjs" (Read-Source "src/zen/urlbar/ZenSiteDataPanel.sys.mjs")
  Write-Entry "modules/ZenUBGlobalActions.sys.mjs" (Read-Source "src/zen/urlbar/ZenUBGlobalActions.sys.mjs")
  Write-Entry "modules/zen/littlewindow/ZenLittleWindow.sys.mjs" (Read-Source "src/zen/little-window/ZenLittleWindow.sys.mjs")
  Write-Entry ($base + "ZenPreloadedScripts.js") (Read-Source "src/zen/common/ZenPreloadedScripts.js")
  Write-Entry ($base + "zen-components/ZenMenubar.mjs") (Read-Source "src/zen/common/modules/ZenMenubar.mjs")
  Write-Entry ($base + "ZenUIManager.mjs") (Read-Source "src/zen/common/modules/ZenUIManager.mjs")
  Write-Entry ($base + "zen-components/ZenCompactMode.mjs") (Read-Source "src/zen/compact-mode/ZenCompactMode.mjs")
  Write-Entry "modules/ZenUIMigration.sys.mjs" (Read-Source "src/zen/common/sys/ZenUIMigration.sys.mjs")
  Write-Entry ($base + "zen-components/ZenPinnedTabManager.mjs") (Read-Source "src/zen/tabs/ZenPinnedTabManager.mjs")
  Write-Entry ($base + "zen-components/ZenFolders.mjs") (Read-Source "src/zen/folders/ZenFolders.mjs")
  Write-Entry ($base + "zen-components/ZenDownloadAnimation.mjs") (Read-Source "src/zen/downloads/ZenDownloadAnimation.mjs")
  Write-Entry "modules/ZenCustomizableUI.sys.mjs" (Read-Source "src/zen/common/sys/ZenCustomizableUI.sys.mjs")
  Write-Entry "modules/zen/kbs/ZenKeyboardShortcuts.sys.mjs" (Read-Source "src/zen/kbs/ZenKeyboardShortcuts.sys.mjs")
  Write-Entry ($base + "zen-sets.js") (Read-Source "src/zen/common/zen-sets.js")
  Write-Entry "modules/zen/ZenVerticalTabsManager.mjs" (Read-Source "src/zen/common/modules/ZenVerticalTabsManager.mjs")
  Write-Entry ($base + "zenThemeModifier.js") (Read-Source "src/zen/common/zenThemeModifier.js")
  Write-Entry ($base + "nyro/Toolbar.mjs") (Read-Source "src/nyro/Toolbar.mjs")
  Write-Entry ($base + "nyro/TabMemory.mjs") (Read-Source "src/nyro/TabMemory.mjs")
  Write-Entry ($base + "nyro/memory.svg") (Read-Source "src/nyro/memory.svg")
  foreach ($layout in 'single','multiple','collapsed') {
    Write-Entry ($base + "nyro/layout-$layout.svg") (Read-Source "src/nyro/layout-$layout.svg")
  }
  foreach ($old in 'single-toolbar','multiple-toolbar','collapsed') {
    $null = $archive.GetEntry($base + "zen-images/layouts/$old.png")?.Delete()
  }
  Write-Entry ($base + "nyro/caption-glyphs.svg") (Read-Source "src/nyro/caption-glyphs.svg")
  Write-Entry ($base + "nyro/NYRO-outline.svg") ((Read-Source "src/nyro/NYRO-outline.svg").Replace('currentColor', 'context-fill'))
  $compact = (Expand-Styles "$root/src/zen/compact-mode/zen-compact-mode.css") -join [Environment]::NewLine
  Write-Entry ($base + "zen-styles/zen-compact-mode.css") $compact
  Write-Entry ($base + "nyro/browser.css") (Read-Source "src/nyro/browser.css")
  Write-Entry ($base + "nyro/captions.css") (Read-Source "src/nyro/captions.css")
  Write-Entry ($base + "nyro/audio.css") (Read-Source "src/nyro/audio.css")
  Write-Entry ($base + "nyro/audio-wave.svg") (Read-Source "src/nyro/audio-wave.svg")
  Write-Entry ($base + "zen-styles/zen-background.css") (Read-Source "src/zen/common/styles/zen-background.css")
  Write-Entry ($base + "zen-styles/zen-browser-ui.css") (Read-Source "src/zen/common/styles/zen-browser-ui.css")
  foreach ($name in "ZenSpace","ZenSpaceIcons","ZenSpaceManager","ZenSpaceCreation","ZenSpaceAddSwipe","ZenSpacesSwipe","ZenGradientGenerator") {
    Write-Entry "modules/zen/$name.mjs" (Read-Source "src/zen/spaces/$name.mjs")
  }
  Write-Entry ($base + "zen-styles/zen-browser-container.css") (Read-Source "src/zen/common/styles/zen-browser-container.css")
  Write-Entry "modules/zen/spacerouting/ZenSpaceRoutingManager.sys.mjs" (Read-Source "src/zen/space-routing/ZenSpaceRoutingManager.sys.mjs")
  $file = "modules/URILoadingHelper.sys.mjs"
  $open = "openLinkIn(window, url, where, params) {"
  $helper = Read-Entry $file
  if (!$helper.Contains($open)) { throw "Cannot locate trusted navigation handler" }
  Write-Entry $file ($helper.Replace($open, $open + [Environment]::NewLine + (Read-Source "src/nyro/settings-link.inc")))
  $file = $base + "browser.xhtml"
  $ui = (Read-Entry $file) -creplace '<key id="zen-new-little-window"[^>]+/>|<command id="cmd_zenNewLittleWindow" />|<key id="zen-compact-mode-toggle"[^>]+/>|<command id="cmd_(zenCompactModeToggle|toggleCompactModeIgnoreHover)" />',''
  $ui = $ui -creplace '(?m)^.*(?:<html:zen-library |cmd_zenManageWorkspaces|cmd_zenToggleLibrary|browser/zen-library\.ftl).*\r?\n',''
  $ui = $ui.Replace('<command id="Tools:AIWindow" />', '<command id="Tools:AIWindow" disabled="true" />')
  $ui = $ui.Replace('<command id="Tools:ChatsHistory" />', '<command id="Tools:ChatsHistory" disabled="true" />')
  $ui = $ui -creplace '<key id="viewGenaiChatSidebarKb"[^>]*/>', ''
  $ui = $ui.Replace('<command id="cmd_CustomizeToolbars" />', '<command id="cmd_CustomizeToolbars" disabled="true" />')
  $downloads = [regex]::Matches($ui, '(?s)<toolbarbutton id="downloads-button"[^>]*>.*?</toolbarbutton>')
  $identity = '<box id="identity-box"'
  if ($downloads.Count -ne 1 -or !$ui.Contains($identity)) { throw "Unexpected address bar or download indicator" }
  $button = $downloads[0].Value.Replace('toolbarbutton-1 chromeclass-toolbar-additional', 'toolbarbutton-1')
  $button = $button.Replace('removable="true"', 'removable="false" skipintoolbarset="true"')
  $button = $button.Replace('cui-areatype="toolbar"', 'urlbar-slot="site-info"').Replace('hidden="true"', '')
  $ui = $ui.Replace($downloads[0].Value, '').Replace($identity, $button + [Environment]::NewLine + $identity)
  Write-Entry $file $ui

  $file = $base + "browser.js"
  $browser = Read-Entry $file
  $entry = 'return new CustomizeMode(window);'
  if (!$browser.Contains($entry)) { throw 'Missing toolbar customization entry point' }
  Write-Entry $file ($browser.Replace($entry, 'return Object.assign(new CustomizeMode(window), { enter() {}, setTab() {} });'))
  $file = $base + "preferences/preferences.xhtml"
  $ui = (Read-Entry $file) -creplace '(?s)<html:moz-page-nav-button id="category-zen-marketplace".*?</html:moz-page-nav-button>|<html:template id="template-paneZenMarketplace">.*?</html:template>|<script [^>]+src="chrome://browser/content/preferences/zen-settings.js"/>',''
  $ui = $ui -creplace '(?s)<html:moz-page-nav-button id="category-ai-features".*?</html:moz-page-nav-button>', ''
  Write-Entry $file $ui
  # Home and Sync poll shell capabilities even when the default-browser prompt is off.
  $file = $base + "preferences/DefaultBrowserHelper.mjs"
  $helper = Read-Entry $file
  if (!$helper.Contains('get canCheck() {')) { throw 'Unexpected default browser helper' }
  Write-Entry $file ($helper.Replace('get canCheck() {', 'get canCheck() { if (Services.prefs.getBoolPref("nyro.portable", false)) return false;'))
  $file = $base + "preferences/preferences.js"
  $prefsUI = (Read-Entry $file).Replace('register_module("paneZenMarketplace", gZenMarketplaceManager);', '')
  $prefsUI = $prefsUI -creplace '(?ms)^  (?:ai|manageMemories|personalizeSmartWindow): \{\r?\n.*?^  \},\r?\n',''
  if ($prefsUI.Contains('config/aiFeatures.mjs')) { throw 'Unexpected AI settings registration' }
  # Settings search indexes hidden groups.
  if (!$prefsUI.Contains('"permissions", "dataCollection"')) { throw 'Missing permissions groups' }
  $prefsUI = $prefsUI.Replace('"permissions", "dataCollection"', '"permissions"')
  $entry = '"use strict";'
  if (!$prefsUI.Contains($entry)) { throw 'Unexpected preferences entry point' }
  $prefsUI = $prefsUI.Replace($entry, $entry + [Environment]::NewLine + 'if (window.frameElement?.parentElement?.id === "nyro-native") document.documentElement.setAttribute("nyro-embedded", "");')
  $dialog = '"chrome://browser/skin/preferences/zen-preferences.css",'
  if (!$prefsUI.Contains($dialog)) { throw 'Unexpected preferences dialog styles' }
  $prefsUI = $prefsUI.Replace($dialog, $dialog + [Environment]::NewLine + '        "chrome://browser/content/nyro/settings-dialog.css",')
  Write-Entry ($base + 'nyro/settings-dialog.css') (Read-Source 'src/nyro/settings-dialog.css')
  Write-Entry $file $prefsUI

  $group = $base + "preferences/widgets/setting-group.mjs"
  $source = Read-Entry $group
  $anchor = "  containerTemplate(content) {"
  if (!$source.Contains($anchor)) { throw "Unexpected settings group" }
  Write-Entry $group ($source.Replace($anchor, $anchor + ' if (this.ownerDocument.documentElement.hasAttribute("nyro-embedded")) return content;'))
  $control = $base + "preferences/widgets/setting-control.mjs"
  $source = Read-Entry $control
  $anchor = '    let tag = unsafeStatic(control);'
  if (!$source.Contains($anchor)) { throw 'Unexpected control template' }
  Write-Entry $control ($source.Replace($anchor, (Read-Source "src/nyro/setting-control.inc.js") + [Environment]::NewLine + $anchor))
  $privacy = $base + 'preferences/config/privacy.mjs'
  $source = Read-Entry $privacy
  $anchor = 'if (!lazy.AppConstants.MOZ_UPDATER || lazy.isPackagedApp) {'
  if (!$source.Contains($anchor)) { throw 'Unexpected privacy status check' }
  Write-Entry $privacy ($source.Replace($anchor, 'if (Services.prefs.getBoolPref("nyro.portable", false) || !lazy.AppConstants.MOZ_UPDATER || lazy.isPackagedApp) {'))
  $card = $base + 'preferences/widgets/security-privacy-card.css'
  Write-Entry $card ((Read-Entry $card) + [Environment]::NewLine + '.status-image { display: none; } h3 { font-weight: 600; font-size: 14px; }')

  # FullZoom and Sync require a browser window.
  foreach ($part in 'config/accessibility.mjs','config/account-sync.mjs','config/appearance.mjs',
      'config/privacy.mjs','config/search.mjs','config/tabs-browsing.mjs','preferences.js','widgets/setting-control.mjs') {
    $file = $base + "preferences/$part"
    $source = Read-Entry $file
    $owner = 'window.browsingContext.topChromeWindow'
    if (!$source.Contains($owner)) { throw "Missing window reference in $part" }
    Write-Entry $file ($source.Replace($owner, "($owner.nyroBrowserWindow ?? $owner)"))
  }

  foreach ($locale in 'de','en-US') {
    $name = "localization/$locale/browser/preferences/preferences.ftl"
    $strings = (Read-Entry $name).Replace('{ -firefox-home-brand-name }','{ -brand-short-name }')
    $zoomLabel = if ($locale -eq 'de') {'Zoom für Websites'} else {'Website zoom'}
    $strings = $strings.Replace('preferences-default-zoom-select =', 'preferences-default-zoom-select =' + [Environment]::NewLine + '    .label = ' + $zoomLabel)
    if ($locale -eq 'de') {
      $strings = $strings.Replace('{ -brand-short-name } ist wachsam', 'Schutz im Überblick')
      $strings = $strings.Replace('Sehen Sie sich Ihre personalisierte Schutz-Übersicht an', 'Schutzbericht öffnen')
      $strings = $strings.Replace('Sehen Sie, wie viele hinterhältige Tracker { -brand-short-name } für Sie blockiert hat, darunter Social-Media-Tracker, Fingerprinter und Cryptominer.', 'Zeigt, welche Tracker NYRO blockiert hat und wie oft.')
      $strings = $strings.Replace('Verwalten Sie Ihre Cookies, Ihren Verlauf, Ihren Cache, Ihre Website-Daten und vieles mehr.', 'Hier kannst du Cookies, Chronik, Cache und Website-Daten verwalten.')
      $strings = $strings.Replace('Wählen Sie aus, wie bestimmte Websites mit Cookies und Website-Daten umgehen sollen.', 'Lege fest, welche Websites Cookies und Daten speichern dürfen.')
      $strings = $strings.Replace('Alle Dateien in folgendem Ordner abspeichern:', 'Speicherort für Downloads')
      $strings = $strings.Replace('Heruntergeladene Dateien im privaten Modus löschen, wenn alle privaten Fenster geschlossen sind', 'Private Downloads beim Schließen des letzten privaten Fensters löschen')
      $strings = $strings.Replace('Legen Sie fest, wie { -brand-short-name } mit heruntergeladenen Dateien und Inhalten verfährt.', 'Wähle für jeden Dateityp, wie NYRO ihn öffnen oder speichern soll.')
      $strings = $strings.Replace('Websites verwenden eine Vielzahl von Vordergrund- und Hintergrundfarben. Um einen einheitlichen Kontrast zu erzielen, können Sie auf allen Websites dieselben Farben verwenden.', 'Für einheitlichen Kontrast kannst du auf allen Websites dieselben Farben verwenden.')
      $strings = $strings.Replace('Blockieren Sie Pop-ups und Drittanbieter-Weiterleitungen', 'Pop-ups und Weiterleitungen von Drittanbietern blockieren')
      $strings = $strings.Replace('Wählen Sie aus, welche Websites Erweiterungen installieren dürfen', 'Websites mit Erlaubnis zur Installation von Erweiterungen')
      $strings = $strings.Replace('Fügt eine zusätzliche Sicherheitsebene hinzu, um Ihre gespeicherten Passwörter zu schützen.', 'Schützt deine gespeicherten Passwörter zusätzlich.')
      $strings = $strings.Replace('Einige Websites passen ihr Farbschema basierend auf Ihren Einstellungen an. Wählen Sie Ihr Farbschema aus.', 'Wähle das Farbschema für Websites, die diese Einstellung unterstützen.')
      $strings = $strings.Replace('in Firefox importieren.', 'in NYRO importieren.')
      $strings = $strings.Replace('Verwalten Sie, auf was Websites zugreifen können, was kontrolliert oder ausgelöst werden kann.', 'Lege fest, worauf Websites zugreifen dürfen.')
      $strings = $strings.Replace('Sie sind nicht angemeldet', 'Kein Konto verbunden')
      $strings = $strings.Replace('Melden Sie sich an und sorgen Sie dafür, dass Ihre Daten privat, verschlüsselt und überall, wo Sie { -brand-short-name } nutzen, sofort verfügbar sind.', 'Mit einem Mozilla-Konto kannst du deine Daten verschlüsselt zwischen Geräten synchronisieren.')
      $strings = $strings.Replace('Melden Sie sich bei Ihrem Konto an, um mit der Synchronisation zu beginnen', 'Mit deinem Mozilla-Konto anmelden')
      $strings = $strings -creplace '(?m)^    \.description = Websites verwenden Tracker, um Sie online zu verfolgen[^\r\n]+', '    .description = NYRO blockiert bekannte Tracker. Hier wählst du die Schutzstufe und verwaltest Ausnahmen.'
    } else {
      $strings = $strings.Replace('into Firefox.', 'into NYRO.')
    }
    Write-Entry $name $strings
    $name = "localization/$locale/browser/newtab/newtab.ftl"
    $homeTitle = if ($locale -eq 'de') {'NYRO-Startseite'} else {'NYRO Home'}
    Write-Entry $name ((Read-Entry $name).Replace('{ -firefox-home-brand-name }', $homeTitle).Replace('Wählen Sie ein Hintergrundbild','Hintergrundbild wählen'))
  }
  $file = $base + "preferences/config/permissions-data.mjs"
  $permissions = (Read-Entry $file).Replace("`r`n", "`n")
  $permissions = Remove-NYROSection $permissions '  AppConstants: ' '  SitePermissions: '
  $permissions = Remove-NYROSection $permissions 'export const PRIVACY_SEGMENTATION_PREF' 'Preferences.addAll(['
  $permissions = Remove-NYROSection $permissions '  { id: PRIVACY_SEGMENTATION_PREF' ']);'
  $permissions = Remove-NYROSection $permissions "Preferences.addSetting({`n  id: ""privacySegmentation""" "Preferences.addSetting(`n  class extends Preferences.AsyncSetting"
  $permissions = Remove-NYROSection $permissions '  dataCollection: {' "`n});"
  if ($permissions -match 'datareporting\.|submitHealthReportBox|dataCollection|nimbus\.rollouts|submitUsagePingBox|optOutStudiesEnabled|automaticallySubmitCrashesBox') {
    throw 'Unexpected reporting control in permissions'
  }
  Write-Entry $file $permissions
  Write-Entry 'modules/ZenNewTabPreload.sys.mjs' (Read-Source 'src/zen/urlbar/ZenNewTabPreload.sys.mjs')
  Write-Entry 'modules/zen/ZenSessionManager.sys.mjs' (Read-Source 'src/zen/sessionstore/ZenSessionManager.sys.mjs')
  $module = Read-Source 'src/nyro/NYROImport.mjs'
  $startup = Read-Source 'src/zen/common/modules/ZenStartup.mjs'
  $profiles = Read-Source 'src/nyro/Profiles.mjs'
  if ($TestBuild) {
    $module = $module.Replace('return Cc["@mozilla.org/toolkit/profile-service;1"].getService(Ci.nsIToolkitProfileService);', (Read-Source 'tools/nyro/mock-profiles.inc.js'))
    $module += [Environment]::NewLine + 'export { mergeImport, holdClosedProfile, checkTarget };'
    $startup += [Environment]::NewLine + (Read-Source 'tools/nyro/smoke.mjs')
    $profiles = $profiles.Replace('get("AppData", Ci.nsIFile)', 'get("ProfD", Ci.nsIFile)')
  }
  Write-Entry ($base + 'ZenStartup.mjs') $startup
  Write-Entry ($base + 'nyro/Windows.mjs') (Read-Source 'src/nyro/Windows.mjs')
  Write-Entry ($base + 'nyro/Profiles.mjs') $profiles
  foreach ($name in 'SettingsBackup','SettingsTransfer') {
    Write-Entry ($base + "nyro/$name.mjs") (Read-Source "src/nyro/$name.mjs")
  }
  $library = $archive.GetEntry($base + 'zen-styles/zen-library.css')
  if ($library) { $library.Delete() }
  Write-Entry ($base + 'nyro/NYROImport.mjs') $module
  $file = 'defaults/preferences/firefox-branding.js'
  Write-Entry $file ((Read-Entry $file) + (Get-NYRODefaults))
  Set-NYROStrings
  Set-NYROArtwork
} finally { $archive.Dispose() }

& "$PSScriptRoot\CompileHelpers.ps1" -Destination $dest -RuntimeID $runtimeID -TestBuild:$TestBuild -TestWindow:$TestWindow -Isolated:($isolated -and !$TestBuild)
Write-Output $dest
