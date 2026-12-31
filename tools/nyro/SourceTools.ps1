# SPDX-License-Identifier: MPL-2.0
#Requires -Version 7.0

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$root = (Resolve-Path "$PSScriptRoot\..\..").Path
$work = "$root\.dotbuild"
$sourceVersion = '162.0.1'
$nativePatches = @(
  'src/dom/base/StructuredCloneBlob-h.patch'
  'src/dom/base/nsJSEnvironment-cpp.patch'
  'src/dom/chrome-webidl/StructuredCloneHolder-webidl.patch'
  'src/dom/ipc/BrowserChild-cpp.patch'
  'src/dom/ipc/BrowserParent-cpp.patch'
  'src/dom/ipc/DOMTypes-ipdlh.patch'
  'src/dom/media/mediasource/MediaSourceDecoder-cpp.patch'
  'src/dom/media/mediasource/MediaSourceDecoder-h.patch'
  'src/dom/media/mediasource/TrackBuffersManager-cpp.patch'
  'src/dom/media/mediasource/TrackBuffersManager-h.patch'
  'src/dom/media/mp4/MoofParser-cpp.patch'
  'src/dom/media/mp4/MoofParser-h.patch'
  'src/gfx/layers/wr/WebRenderBridgeParent-cpp.patch'
  'src/gfx/webrender_bindings/WebRenderAPI-cpp.patch'
  'src/gfx/webrender_bindings/WebRenderAPI-h.patch'
  'src/gfx/webrender_bindings/src/bindings-rs.patch'
  'src/gfx/wr/webrender/src/composite-rs.patch'
  'src/gfx/wr/webrender/src/picture-rs.patch'
  'src/gfx/wr/webrender/src/scene_building-rs.patch'
  'src/gfx/wr/webrender/src/spatial_tree-rs.patch'
  'src/gfx/wr/webrender/src/tile_cache/mod-rs.patch'
  'src/gfx/wr/webrender_api/src/display_item-rs.patch'
  'src/gfx/wr/webrender_api/src/display_list-rs.patch'
  'src/js/src/gc/BufferAllocator-cpp.patch'
  'src/layout/generic/nsSubDocumentFrame-cpp.patch'
  'src/layout/generic/nsVideoFrame-cpp.patch'
  'src/memory/build/Arena-h.patch'
  'src/memory/build/mozjemalloc-cpp.patch'
  'src/modules/libpref/init/StaticPrefList-yaml.patch'
  'src/toolkit/components/extensions/ExtensionChild-sys-mjs.patch'
  'src/toolkit/components/extensions/ExtensionParent-sys-mjs.patch'
  'src/toolkit/modules/subprocess/subprocess_common-sys-mjs.patch'
  'src/toolkit/modules/subprocess/subprocess_shared-js.patch'
  'src/toolkit/modules/subprocess/subprocess_win-worker-js.patch'
  'src/toolkit/modules/subprocess/subprocess_worker_common-js.patch'
)
$rustVersion = '1.95.0'
$node = 'node-v22.22.0-win-x64'
$archiveName = "firefox-$sourceVersion.source.tar.xz"
$archiveHash = '1346b00738c3e6ec2fc21203b1b82df9855b1642923cc05ac840d3af3d5301aba6ea44e1f85fd3bb21d6bfebe723a84415e748b93a993b4302820ec2b4ab5f1a'

function Get-NYROBuildInput([string]$url, [string]$name, [string]$hash) {
  $file = "$work\cache\$name"
  $algorithm = if ($hash.Length -eq 128) { 'SHA512' } else { 'SHA256' }
  if (!(Test-Path -LiteralPath $file)) {
    & curl.exe -fsSL --proto '=https' --proto-redir '=https' --retry 3 "$url" -o "$file.part"
    if ($LASTEXITCODE) { throw "Download failed for $name" }
    if ((Get-FileHash -LiteralPath "$file.part" -Algorithm $algorithm).Hash -ne $hash) {
      throw "Invalid download for $name"
    }
    Move-Item -LiteralPath "$file.part" -Destination $file
  } else {
    if ((Get-FileHash -LiteralPath $file -Algorithm $algorithm).Hash -ne $hash) {
      throw "Invalid cache entry for $name"
    }
  }
  return $file
}

function Get-NYROLocales {
  $map = @{}
  foreach ($line in Get-Content "$root\locales\language-maps") {
    if ($line -match '^([a-zA-Z-]+):([a-zA-Z-]+)$') { $map[$Matches[1]] = $Matches[2] }
  }
  foreach ($id in Get-Content "$root\locales\supported-languages") {
    if (!$id) { continue }
    if ($id -cnotmatch '^[a-zA-Z-]+$') { throw "Invalid locale $id" }
    $code = if ($map.ContainsKey($id)) { $map[$id] } else { $id }
    [pscustomobject]@{ Id = $id; Code = $code }
  }
}

function Import-NYROLocales {
  $id = (Get-Content "$root\build\firefox-cache\l10n-last-commit-hash" -Raw).Trim()
  if ($id -ne '5f8470586993f06c1c10d6515ba86b0a87cf1696') { throw 'Check the localization archive pin' }
  $path = Get-NYROBuildInput "https://codeload.github.com/mozilla-l10n/firefox-l10n/tar.gz/$id" "l10n-$id.tar.gz" '545cf1039991e0afb9876d860047a11e8b8dfacad538a68772170e6562d664ba'
  $locales = @(Get-NYROLocales)
  $folders = @($locales | ForEach-Object { "firefox-l10n-$id/$($_.Code)" })
  $base = "$root\engine\browser\locales"
  & tar.exe -xf $path --strip-components=1 -C $base @folders
  if ($LASTEXITCODE) { throw 'Firefox locale extraction failed' }
  foreach ($locale in $locales) {
    $dest = "$base\$($locale.Code)"
    if (!(Test-Path -LiteralPath "$dest\browser\browser\browser.ftl")) { throw "Incomplete locale $dest" }
    Copy-Item -Path "$root\locales\$($locale.Id)\*" -Destination $dest -Recurse -Force
  }
  Copy-Item -Path "$root\locales\en-US\browser\*" -Destination "$base\en-US" -Recurse -Force
}

function Set-NYROReporting {
  $path = "$root\engine\browser\moz.configure"
  $config = [IO.File]::ReadAllText($path)
  foreach ($flag in 'MOZ_SERVICES_HEALTHREPORT','MOZ_NORMANDY') {
    $line = 'imply_option("' + $flag + '", '
    $config = $config.Replace($line + 'True)', $line + 'False)')
    if (!$config.Contains($line + 'False)')) { throw "Unexpected browser configuration for $flag" }
  }
  [IO.File]::WriteAllText($path, $config)
}

function Test-NYROConfig([ValidateSet('obj','o-both')][string]$ObjectDir='obj') {
  $flags = Get-Content -LiteralPath "$work\$ObjectDir\config\autoconf.mk"
  $header = Get-Content -LiteralPath "$work\$ObjectDir\mozilla-config.h"
  if ($ObjectDir -eq 'o-both' -and (
      $flags -cnotcontains 'MOZ_PROFILE_USE = 1' -or
      $flags -ccontains 'MOZ_PROFILE_GENERATE = 1' -or
      !($flags -cmatch '^MOZ_LTO_CFLAGS = .*-flto=thin( |$)') -or
      !($flags -cmatch '^PROFILE_USE_CFLAGS = .*-fprofile-use=.+\.profdata( |$)'))) {
    throw 'Expected a PGO + ThinLTO build'
  }
  if ($flags -cnotcontains 'MOZ_APP_NAME = nyro' -or $flags -cnotcontains 'MOZ_REQUIRE_SIGNING = 1' -or
      $header -cmatch '^#define MOZ_(SERVICES_HEALTHREPORT|NORMANDY|DATA_REPORTING|TELEMETRY_REPORTING|CRASHREPORTER|UPDATER) 1$' -or
      $flags -cmatch '^MOZ_(SERVICES_HEALTHREPORT|NORMANDY|DATA_REPORTING|TELEMETRY_REPORTING|CRASHREPORTER|UPDATER) = 1$') {
    throw 'Unexpected Gecko branding, extension signing, reporting or update flags'
  }
}

function Test-NYRONativeSource {
  & git -C $root -c core.autocrlf=false apply --check --reverse --ignore-space-change --directory=engine -- @nativePatches
  if ($LASTEXITCODE) { throw 'The engine does not match the NYRO native patches. Import the current source before building.' }
}

function Set-NYROBuildDependencies {
  $lock = [IO.File]::ReadAllText("$root\engine\taskcluster\requirements.txt")
  $wheel = [regex]::Match($lock, '(?m)^zstandard==0\.25\.0 \\\r?\n(?:    --hash=sha256:[a-f0-9]{64} \\\r?\n)+    --hash=sha256:[a-f0-9]{64}\r?$')
  if (!$wheel.Success) { throw 'Unexpected zstandard dependency' }
  $wheel.Value | Set-Content -LiteralPath "$work\zstandard.txt" -Encoding ascii
  & "$work\moz\python3\Scripts\uv.exe" pip install --target "$work\mach-packages" --only-binary :all: --require-hashes --no-deps -r "$work\zstandard.txt"
  if ($LASTEXITCODE) { throw 'Failed to prepare archive decompression' }
  $mach = "$root\engine\python\sites\mach.txt"
  $entry = 'pth:../.dotbuild/mach-packages'
  if (!(Select-String -LiteralPath $mach -SimpleMatch $entry -Quiet)) {
    Add-Content -LiteralPath $mach -Value ([Environment]::NewLine + $entry)
  }
  $site = "$root\engine\python\sites\build.txt"
  $file = [IO.File]::ReadAllText($site)
  $pinned = 'requirements-txt:taskcluster/requirements.txt'
  if ($file.Contains($pinned)) { return }
  $optional = 'pypi-optional:taskcluster-taskgraph==24.1.1:toolchain artifacts will not be bootstrapped'
  if (!$file.Contains($optional)) { throw 'Unexpected Gecko build dependencies' }
  [IO.File]::WriteAllText($site, $file.Replace($optional, $pinned))
}

function Get-NYRORelease {
  $release = (Select-String -LiteralPath "$root\tools\nyro\launcher.rc" -Pattern '"ProductVersion", "(\d+\.\d+\.\d+)a Preview"').Matches.Groups[1].Value
  if (!$release) { throw 'Missing launcher version' }
  return $release
}

function Set-NYROBranding {
  $brand = "$root\engine\browser\branding\release"
  foreach ($icon in 'firefox.ico','firefox64.ico') {
    Copy-Item -LiteralPath "$root\src\nyro\nyro.ico" -Destination "$brand\$icon" -Force
  }
  @(
    '// SPDX-License-Identifier: MPL-2.0'
    'pref("app.update.url.manual", "https://github.com/NYRO-LAB/NYRO/releases");'
  ) | Set-Content -LiteralPath "$brand\pref\firefox-branding.js" -Encoding utf8NoBOM
  $module = "$root\engine\browser\app\module.ver"
  $text = [IO.File]::ReadAllText($module, [Text.Encoding]::Latin1)
  $text = $text.Replace('WIN32_MODULE_COMPANYNAME=Mozilla Corporation', 'WIN32_MODULE_COMPANYNAME=NYRO-LAB')
  $release = Get-NYRORelease
  $numeric = $release.Replace('.', ',') + ',0'
  $text = $text -replace '(?m)^WIN32_MODULE_PRODUCTVERSION=[^\r\n]+', "WIN32_MODULE_PRODUCTVERSION=$numeric"
  $text = $text -replace '(?m)^WIN32_MODULE_PRODUCTVERSION_STRING=[^\r\n]+', "WIN32_MODULE_PRODUCTVERSION_STRING=$($release)a Preview"
  if (!$text.Contains('WIN32_MODULE_COMPANYNAME=NYRO-LAB')) { throw 'Unexpected Gecko resources' }
  [IO.File]::WriteAllText($module, $text, [Text.Encoding]::Latin1)
}

function Initialize-NYROBuildTools {
  if (!$IsWindows -or [Runtime.InteropServices.RuntimeInformation]::OSArchitecture -ne 'X64') {
    throw 'This build requires Windows x64.'
  }
  if ($root -notmatch '^[A-Za-z]:\\[A-Za-z0-9._\\-]+$') {
    throw 'Choose a short checkout path without spaces, e.g. D:\NYRO.'
  }
  $null = New-Item -ItemType Directory -Force -Path "$work\cache"
  $moz = Get-NYROBuildInput 'https://ftp.mozilla.org/pub/mozilla/libraries/win32/MozillaBuildSetup-4.2.1.exe' 'MozillaBuildSetup.exe' '8ef5b3d2087e4867dc75bf19f5e62f12e917f518239415723cc70896b6f1e3d8'
  if (!(Test-Path -LiteralPath "$work\moz\VERSION")) {
    $signature = Get-AuthenticodeSignature -LiteralPath $moz
    if ($signature.Status -ne 'Valid' -or $signature.SignerCertificate.Subject -notmatch '^CN=Mozilla Corporation,') {
      throw 'Invalid MozillaBuild publisher'
    }
    & 7z.exe x -tNSIS -bd -bso0 "-o$work\moz" $moz
    if ($LASTEXITCODE) { throw 'MozillaBuild extraction failed' }
  }
  $zip = Get-NYROBuildInput "https://nodejs.org/dist/v22.22.0/$node.zip" "$node.zip" 'c97fa376d2becdc8863fcd3ca2dd9a83a9f3468ee7ccf7a6d076ec66a645c77a'
  if (!(Test-Path -LiteralPath "$work\$node\node.exe")) {
    & tar.exe -xf $zip -C $work
    if ($LASTEXITCODE) { throw 'Node extraction failed' }
  }
  $env:PATH = "$work\$node;$env:PATH"
  $env:npm_config_cache = "$work\npm"
  & npm.cmd ci --ignore-scripts --no-audit --no-fund --no-progress
  if ($LASTEXITCODE) { throw 'npm ci failed' }
  & npm.cmd rebuild sharp --no-audit --no-fund
  if ($LASTEXITCODE) { throw 'Cannot prepare Surfer image dependencies' }
  $rustup = Get-Command rustup.exe -ErrorAction SilentlyContinue
  $rustupPath = if ($rustup) { $rustup.Source } else { "$env:USERPROFILE\.cargo\bin\rustup.exe" }
  $env:CARGO_HOME = "$work\cargo-host"
  $env:RUSTUP_HOME = "$work\rustup"
  $env:RUSTUP_NO_UPDATE_CHECK = '1'
  foreach ($abi in 'msvc','gnu') {
    & $rustupPath toolchain install "$rustVersion-x86_64-pc-windows-$abi" --profile minimal --no-self-update
    if ($LASTEXITCODE) { throw "Rust toolchain unavailable for $abi" }
  }
  $env:PATH = "$work\rustup\toolchains\$rustVersion-x86_64-pc-windows-gnu\bin;$env:PATH"
  & cargo.exe build --locked --manifest-path tools/ffprefs/Cargo.toml --target-dir "$work\ffprefs"
  if ($LASTEXITCODE) { throw 'Preference compiler build failed' }
}

function Set-NYROBuildEnvironment {
  $env:MOZILLABUILD = "$work\moz\"
  $env:MOZBUILD_STATE_PATH = "$work\state".Replace('\','/')
  $env:MOZCONFIG = "$PSScriptRoot\mozconfig.win".Replace('\','/')
  $env:CARGO_HOME = "$work\cargo"
  $env:RUSTUP_HOME = "$work\rustup"
  $env:DISABLE_TELEMETRY = '1'
  $env:MOZ_CRASHREPORTER_DISABLE = '1'
  $env:PIP_DISABLE_PIP_VERSION_CHECK = '1'
  $env:GIT_CEILING_DIRECTORIES = $root
  $env:SURFER_COMPAT = 'x86_64'
  $env:ZEN_RELEASE = '1'
  $env:UV_CACHE_DIR = "$work\uv"
  $env:UV_NO_PROGRESS = '1'
  $env:PYTHONUTF8 = '1'
  $env:MSYSTEM = 'MSYS'
  $env:TMP = $env:TEMP = "$work\tmp"
  $env:MOZ_SOURCE_CHANGESET = git -C $root rev-parse HEAD
  if ($LASTEXITCODE) { throw 'Build from a Git working tree' }
  $null = New-Item -ItemType Directory -Force -Path "$work\state","$work\tmp","$work\cargo","$work\moz\msys2\tmp"
  $env:PATH = @(
    "$work\$node", "$work\rustup\toolchains\$rustVersion-x86_64-pc-windows-msvc\bin",
    "$work\moz\python3", "$work\moz\python3\Scripts", "$work\moz\bin",
    (Split-Path (Get-Command git.exe).Source),
    "$work\moz\msys2\usr\bin", "$work\moz\msys2\mingw64\bin", $env:PATH
  ) -join ';'
}
