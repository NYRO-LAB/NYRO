# SPDX-License-Identifier: MPL-2.0
function Get-NYROProbeEngine([string]$root, [string]$build, [switch]$Optimized) {
  if ($build -notmatch '^\d{14}$') { throw 'Invalid build ID' }
  $dir = Join-Path $root "dist\source\package-$build\engine"
  $exe = Join-Path $dir 'NYRO.exe'
  if (Select-String -LiteralPath "$PSScriptRoot\application.ini" -Pattern "^BuildID=$build$" -Quiet) {
    $objectDir = if ($Optimized) { 'o-both' } else { 'obj' }
    $expected = (Get-FileHash -LiteralPath "$root\.dotbuild\$objectDir\dist\bin\nyro.exe").Hash
  } else {
    $inventory = Get-Content -LiteralPath "$root\dist\source\signpath\$build\Application.json" -Raw | ConvertFrom-Json
    if ($inventory.build -ne $build) { throw 'Mismatched build inventory' }
    $expected = ($inventory.files | Where-Object path -eq 'engine/NYRO.exe').sha256
  }
  if (!$expected -or (Get-FileHash -LiteralPath $exe).Hash -ne $expected -or
      $expected -ne (Get-Content -LiteralPath "$dir\NYRO.sha256" -Raw).Trim()) {
    throw 'Unexpected NYRO engine'
  }
  return $exe
}

# Only instrument a private copy. Never attach probes to the normal app or profile.
function Copy-NYROProbe([string]$root, [string]$dir, [string]$build, [string]$probe, [switch]$Local) {
  $package = if ($Local) { "$root\dist\local\NYRO-$build" } else { "$root\dist\source\package-$build" }
  $source = Join-Path $package "browser-$build"
  $runtime = (Select-String -LiteralPath "$package\engine\platform.ini" -Pattern '^BuildID=(\d{14})$').Matches.Groups[1].Value
  $ini = Get-Content -LiteralPath "$source\application.ini"
  if (!$runtime -or $ini -notcontains "BuildID=$build" -or $ini -notcontains "RuntimeBuildID=$runtime" -or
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
