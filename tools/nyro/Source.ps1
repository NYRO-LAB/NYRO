# SPDX-License-Identifier: MPL-2.0
#Requires -Version 7.0
param(
  [ValidateSet('All','Setup','Import','Check','Configure','Build','Package')]
  [string]$Stage = 'All',
  [ValidateRange(1,64)][int]$Jobs = 8,
  [switch]$Optimized
)

. "$PSScriptRoot\SourceTools.ps1"

function Invoke-NYROMach {
  Push-Location -LiteralPath "$root\engine"
  try {
    & "$work\moz\python3\python.exe" mach @args
    if ($LASTEXITCODE) { throw "mach $args failed ($LASTEXITCODE)" }
  } finally { Pop-Location }
}

function Import-NYROSource {
  $config = Get-Content -LiteralPath 'surfer.json' -Raw | ConvertFrom-Json
  if ($config.version.version -cne $sourceVersion) { throw 'Firefox version does not match the source pin' }
  if (Test-Path -LiteralPath 'engine') { throw 'Import needs a fresh tree. Preserve existing engine changes and use a clean checkout.' }
  $archive = Get-NYROBuildInput "https://archive.mozilla.org/pub/firefox/releases/$sourceVersion/source/$archiveName" $archiveName $archiveHash
  $null = New-Item -ItemType Directory -Path engine
  & tar.exe -xf $archive --strip-components=1 -C engine
  if ($LASTEXITCODE) { throw 'Firefox extraction failed' }
  & "$work\ffprefs\debug\ffprefs.exe" $root
  if ($LASTEXITCODE) { throw 'Preference generation failed' }
  & "$work\moz\python3\python.exe" scripts/update_service_dumps.py
  if ($LASTEXITCODE) { throw 'Service configuration failed' }
  $null = New-Item -ItemType Directory -Path .surfer -Force
  'import' | Set-Content -LiteralPath .surfer/command
  $ignore = "$root\engine\.gitignore"
  $original = [IO.File]::ReadAllBytes($ignore)
  try {
    & "$work\$node\node.exe" node_modules/@zen-browser/surfer/dist/index.js import
    if ($LASTEXITCODE) { throw 'Source patching failed' }
  } finally {
    # Surfer appends thousands of per-file excludes that slow down Gecko's archive scanner.
    [IO.File]::WriteAllBytes($ignore, $original)
  }
  Set-NYROBranding
  Set-NYROReporting
  Set-NYROBuildDependencies
  Import-NYROLocales
}

function Test-NYROSource {
  if ((Get-Content 'engine/browser/config/version.txt' -Raw).Trim() -ne $sourceVersion) { throw 'Unexpected Firefox source' }
  $count = @(git ls-files --cached --others --exclude-standard 'src/*.patch').Count
  if (!$count -or [int](Get-Content .surfer/patchCount -Raw) -ne $count) { throw 'Incomplete patch set' }
  Test-NYROViewportSource
  foreach ($check in @(
    @('engine/browser/base/content/utilityOverlay.js','ZenSettings.handleOpenPreferences'),
    @('engine/browser/branding/release/configure.sh','MOZ_APP_DISPLAYNAME="NYRO"'),
    @('engine/browser/app/module.ver','WIN32_MODULE_COMPANYNAME=NYRO-LAB'),
    @('engine/browser/app/profile/zen.js','pref("toolkit.telemetry.enabled", false, locked);'),
    @('engine/browser/app/profile/zen.js','pref("datareporting.healthreport.uploadEnabled", false, locked);'),
    @('engine/zen/common/modules/ZenStartup.mjs','NYROImport.mjs'),
    @('engine/browser/locales/en-US/browser/zen-settings.ftl','## NYRO')
  )) {
    if (!(Select-String -LiteralPath $check[0] -SimpleMatch $check[1] -Quiet)) { throw "Source check failed in $($check[0])" }
  }
  $locales = @('en-US') + @(Get-NYROLocales).Code
  foreach ($locale in $locales) {
    $folder = "engine/browser/locales/$locale/browser"
    if ($locale -ne 'en-US') { $folder += '/browser' }
    if (!(Select-String -LiteralPath "$folder/zen-settings.ftl" -SimpleMatch '## NYRO' -Quiet)) { throw "Missing $locale strings" }
  }
  Write-Host "Firefox $sourceVersion, $count patches, $($locales.Count) locales, NYRO branding and privacy defaults verified"
}

Push-Location -LiteralPath $root
try {
  if ($Optimized -and $Stage -ne 'Package') {
    throw 'Build the optimized engine with performance\Compile.ps1 -Variant both, then use -Stage Package -Optimized'
  }
  if ($Stage -in 'Setup','All') { Initialize-NYROBuildTools }
  if ($Stage -eq 'Setup') { return }
  Set-NYROBuildEnvironment
  if ($Stage -eq 'Import' -or ($Stage -eq 'All' -and !(Test-Path -LiteralPath engine))) { Import-NYROSource }
  elseif ($Stage -in 'Configure','Build','All') { Set-NYROBranding }
  Test-NYROSource
  if ($Stage -in 'Configure','All') { Invoke-NYROMach configure; Test-NYROConfig }
  if ($Stage -in 'Build','All') { Invoke-NYROMach build -j $Jobs }
  if ($Optimized) {
    Test-NYROConfig 'o-both'
    $env:MOZCONFIG = (Resolve-Path "$work\perf\both.mozconfig").Path.Replace('\','/')
    $env:MOZ_SOURCE_CHANGESET = (Select-String -LiteralPath "$work\o-both\dist\bin\platform.ini" -Pattern '^SourceStamp=([a-f0-9]{40})$').Matches.Groups[1].Value
    $env:CARGO_NET_OFFLINE = 'true'
    $env:UV_OFFLINE = '1'
    $env:MOZ_DISABLE_NONLOCAL_CONNECTIONS = '1'
    $exe = "$work\o-both\dist\bin\nyro.exe"
    $expected = "$(Get-NYRORelease)a Preview"
    if ((Get-Item -LiteralPath $exe).VersionInfo.ProductVersion -cne $expected) {
      Set-NYROBranding
      # Gecko's resource rule does not track changes to module.ver.
      $resource = "$root/engine/config/create_rc.py".Replace('\','/')
      & "$work\state\mozmake\mozmake.exe" -C "$work\o-both\browser\app" -W $resource -j $Jobs '../../dist/bin/nyro.exe'
      if ($LASTEXITCODE -or (Get-Item -LiteralPath $exe).VersionInfo.ProductVersion -cne $expected) {
        throw 'Failed to rebuild the native NYRO version resource'
      }
    }
  } elseif ($Stage -in 'Build','Package','All') { Test-NYROConfig }
  if ($Stage -in 'Package','All') {
    if (!$Optimized) { Invoke-NYROMach package }
    $languages = @(Get-NYROLocales).Code
    Invoke-NYROMach package-multi-locale --locales @languages
    & "$PSScriptRoot\Build.ps1" -Optimized:$Optimized
  }
} finally { Pop-Location }
