# SPDX-License-Identifier: MPL-2.0
function Get-NYROProbeEngine([string]$root, [string]$build) {
  if ([long]$build -lt 20261221190011) {
    # Historical packages for the cross-upgrade tests used the installed host.
    $exe = Join-Path $env:ProgramFiles 'Zen Browser\zen.exe'
    if ((Get-AuthenticodeSignature -LiteralPath $exe).Status -ne 'Valid') { throw 'Invalid runtime signature' }
    return $exe
  }
  $dir = Join-Path $root 'dist\NYRO\engine'
  $exe = Join-Path $dir 'NYRO.exe'
  if ((Get-FileHash -LiteralPath $exe).Hash -ne (Get-Content -LiteralPath "$dir\NYRO.sha256") -or
      (Get-Item -LiteralPath $exe).VersionInfo.FileDescription -ne 'NYRO Browser') {
    throw 'Unexpected NYRO engine'
  }
  return $exe
}

# Only instrument a private copy. Never attach probes to the normal app or profile.
function Copy-NYROProbe([string]$root, [string]$dir, [string]$build, [string]$runtime, [string]$probe) {
  $source = Join-Path $root "dist\NYRO\browser-$build"
  if ($build -eq '20261221190002') { $source = Join-Path $root 'dist\Foxxz\browser' }
  $ini = Get-Content -LiteralPath "$source\application.ini"
  if ($ini -notcontains "BuildID=$build" -or $ini -notcontains "RuntimeBuildID=$runtime" -or
      (Get-Item -LiteralPath $source).LinkType -or
      (Get-ChildItem -LiteralPath $source -Recurse -Force -Attributes ReparsePoint | Select-Object -First 1)) {
    throw "Invalid or incompatible build $build"
  }
  $app = Join-Path $dir "browser-$build"
  Copy-Item -LiteralPath $source -Destination $app -Recurse
  $zip = [IO.Compression.ZipFile]::Open("$app\omni.ja", 'Update')
  try {
    $stream = $zip.GetEntry('chrome/browser/content/browser/ZenStartup.mjs').Open()
    try {
      $stream.Position = $stream.Length
      $stream.Write([Text.Encoding]::UTF8.GetBytes([Environment]::NewLine + [IO.File]::ReadAllText("$PSScriptRoot\$probe")))
    } finally { $stream.Dispose() }
  } finally { $zip.Dispose() }
}
