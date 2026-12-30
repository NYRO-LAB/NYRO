# SPDX-License-Identifier: MPL-2.0
#Requires -Version 7.0
param(
  [Parameter(Mandatory)][ValidateSet('train','pgo','thin','both')][string]$Variant,
  [ValidateRange(1,16)][int]$Jobs=8,
  [switch]$ConfigureOnly
)
. "$PSScriptRoot\..\SourceTools.ps1"
Set-NYROBuildEnvironment
$lab = Join-Path $work 'perf'
$null = New-Item -ItemType Directory -Force -Path $lab
$obj = "o-$Variant"
$use = $Variant -in 'pgo','both'
$thin = $Variant -in 'thin','both'
$config = [IO.File]::ReadAllText("$root\tools\nyro\mozconfig.win").Replace('/.dotbuild/obj',"/.dotbuild/$obj")
if ($thin) { $config = $config.Replace('--disable-lto','--enable-lto=thin') }
if ($Variant -eq 'train') { $config += "`nac_add_options --enable-profile-generate`n" }
if ($use) {
  $data = (Resolve-Path -LiteralPath "$lab\training.profdata").Path.Replace('\','/')
  $config += "`nac_add_options --enable-profile-use`nac_add_options --with-pgo-profile-path=$data`n"
}
if (!$config.Contains("/.dotbuild/$obj")) { throw 'Expected an isolated object directory' }
$env:MOZCONFIG = "$lab\$Variant.mozconfig".Replace('\','/')
$config=$config.Replace("`r`n","`n")
$reuse=(Test-Path -LiteralPath $env:MOZCONFIG) -and [IO.File]::ReadAllText($env:MOZCONFIG) -ceq $config
if (!$reuse) { [IO.File]::WriteAllText($env:MOZCONFIG,$config) }
$env:CARGO_NET_OFFLINE='true'
$env:UV_OFFLINE='1'
$env:MOZ_DISABLE_NONLOCAL_CONNECTIONS='1'
$env:MOZ_CRASHREPORTER_DISABLE='1'
$env:MOZ_SOURCE_CHANGESET=(Select-String -LiteralPath "$work\obj\dist\nyro\platform.ini" -Pattern '^SourceStamp=([a-f0-9]{40})$').Matches.Groups[1].Value
if(!$env:MOZ_SOURCE_CHANGESET){throw 'Missing source revision'}
# Build.ps1 replaces these resources in the application archive.
$overrides = 'src/nyro/Windows.mjs','src/nyro/NYROUpdate.sys.mjs','src/zen/common/modules/ZenStartup.mjs',
             'src/nyro/browser.css','src/zen/compact-mode/ZenCompactMode.mjs',
             'src/zen/tabs/ZenPinnedTabManager.mjs','src/zen/folders/ZenFolders.mjs',
             'src/nyro/settings.inc.xhtml','src/zen/common/sys/ZenActorsManager.sys.mjs',
             'src/nyro/NYRODislikes.sys.mjs','src/nyro/NYRODislikesParent.sys.mjs',
             'src/nyro/NYRODislikesChild.sys.mjs',
             'src/nyro/Profiles.mjs','src/nyro/profiles.inc.xhtml','src/nyro/import.inc.xhtml',
             'src/nyro/SettingsBackup.mjs','src/nyro/SettingsTransfer.mjs',
             'src/zen/settings/zen-settings-window.css','src/zen/settings/jar.inc.mn',
             'src/zen/common/sys/ZenCustomizableUI.sys.mjs',
             'src/nyro/newtab-start.inc.js','src/zen/spaces/ZenSpaceManager.mjs'
$removedDocs = 'src/browser/components/newtab/README.md','src/browser/themes/shared/zen-icons/fluent/NOTE.md',
               'src/browser/themes/shared/zen-icons/sf/NOTE.md','src/external-patches/firefox/README.md',
               'src/external-patches/librewolf/README.md'
Test-NYRONativeSource
$exclude = ($overrides + $nativePatches + $removedDocs + 'src/zen/tests/folders/browser_folder_move_tab_menu.js') | ForEach-Object { ":(exclude)$_" }
git -C $root diff --quiet $env:MOZ_SOURCE_CHANGESET -- src configs tools/nyro/mozconfig.win @exclude
if($LASTEXITCODE){throw 'Baseline source or configuration changed'}
Push-Location -LiteralPath "$root\engine"
try {
  function Invoke-ExperimentMach {
    & "$work\moz\python3\python.exe" mach @args
    if ($LASTEXITCODE) {throw "mach $args failed ($LASTEXITCODE)"}
  }
  if (!$reuse -or !(Test-Path -LiteralPath "$work\$obj\config\autoconf.mk") -or $ConfigureOnly) {
    Invoke-ExperimentMach configure
  }
  $flags=Get-Content -LiteralPath "$work\$obj\config\autoconf.mk"
  if (($flags -contains 'MOZ_PROFILE_GENERATE = 1') -ne ($Variant -eq 'train') -or
      ($flags -contains 'MOZ_PROFILE_USE = 1') -ne $use -or
      [bool]($flags -match '^MOZ_LTO_CFLAGS = .*flto=thin') -ne $thin -or
      $flags -notcontains 'MOZ_REQUIRE_SIGNING = 1' -or
      $flags -notcontains 'MOZ_OPTIMIZE_FLAGS = -O2' -or
      $flags -match '^MOZ_(SERVICES_HEALTHREPORT|NORMANDY|DATA_REPORTING|TELEMETRY_REPORTING|CRASHREPORTER|UPDATER) = 1$') {
    throw 'Unexpected experiment configuration'
  }
  if (!$ConfigureOnly) {
    Invoke-ExperimentMach build -j $Jobs
    Write-Output "NYRO $Variant compile complete"
  }
} finally { Pop-Location }
