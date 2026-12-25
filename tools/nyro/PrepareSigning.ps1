# SPDX-License-Identifier: MPL-2.0
#Requires -Version 7.0
param([ValidateSet('Plan','Application','Installer')][string]$Stage = 'Plan', [switch]$Optimized)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$root = (Resolve-Path "$PSScriptRoot\..\..").Path
$base = "$root\dist\source"
$build = (Select-String -LiteralPath "$PSScriptRoot\application.ini" -Pattern '^BuildID=(\d{14})$').Matches.Groups[1].Value
$version = (Select-String -LiteralPath "$PSScriptRoot\launcher.rc" -Pattern '"ProductVersion", "(\d+\.\d+\.\d+a) Preview"').Matches.Groups[1].Value
if (!$build -or !$version) { throw 'Missing version' }

$files = [ordered]@{
  Application = @("NYRO.exe", "browser-$build/NYROUpdate.exe")
  Engine = @("engine/NYRO.exe")
  Installer = @("NYRO-Setup-$version-win64.exe")
}
$target = "$base\signpath\$build"
$null = New-Item -ItemType Directory -Force -Path $target
foreach ($group in $files.Keys) {
  $config = @(
    '<artifact-configuration xmlns="http://signpath.io/artifact-configuration/v1">'
    '  <zip-file>'
    foreach ($file in $files[$group]) {
      '    <pe-file path="{0}" product-name="NYRO" product-version="{1} Preview">' -f $file,$version
      '      <authenticode-sign/>'
      '    </pe-file>'
    }
    '  </zip-file>'
    '</artifact-configuration>'
  )
  $config | Set-Content -LiteralPath "$target\$group.xml" -Encoding utf8NoBOM
}
if ($Stage -eq 'Plan') {
  Write-Host "Local SignPath configuration drafts in $target"
  return
}

$package = "$base\package-$build"
$inputs = if ($Stage -eq 'Installer') { "$base\installers" } else { $package }
$groups = if ($Stage -eq 'Installer') { @('Installer') } else { @('Application','Engine') }
if ($Stage -eq 'Application') {
  $objectDir = if ($Optimized) { 'o-both' } else { 'obj' }
  $hash = (Get-FileHash -LiteralPath "$package\engine\NYRO.exe").Hash
  if ($hash -ne (Get-FileHash -LiteralPath "$root\.dotbuild\$objectDir\dist\bin\nyro.exe").Hash -or
      $hash -ne (Get-Content -LiteralPath "$package\engine\NYRO.sha256" -Raw).Trim()) {
    throw 'Engine hash mismatch'
  }
}
$records = foreach ($group in $groups) {
  foreach ($path in $files[$group]) {
    $file = Get-Item -LiteralPath "$inputs\$path"
    for ($dir = $file; $dir.FullName -ne $root; $dir = Get-Item -LiteralPath (Split-Path -Parent $dir.FullName)) {
      if ($dir.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw "Linked input $path" }
    }
    # Inno Setup pads the string fields in the setup loader with ASCII spaces.
    $product = $file.VersionInfo.ProductName
    $productVersion = $file.VersionInfo.ProductVersion
    if ($group -eq 'Installer') {
      $product = $product.TrimEnd(' ')
      $productVersion = $productVersion.TrimEnd(' ')
    }
    if ($product -cne 'NYRO' -or $productVersion -cne "$version Preview") {
      throw "Invalid product metadata in $path"
    }
    if ((Get-AuthenticodeSignature -LiteralPath $file.FullName).Status -ne 'NotSigned') {
      throw "Expected unsigned input $path"
    }
    [ordered]@{ group = $group; path = $path; sha256 = (Get-FileHash -LiteralPath $file.FullName).Hash }
  }
}
$revision = git -C $root rev-parse HEAD
if ($LASTEXITCODE) { throw 'Missing source revision' }
$changes = @(git -C $root status --porcelain --untracked-files=normal -- . ':(exclude)android')
if ($LASTEXITCODE) { throw 'Cannot determine local changes' }
[ordered]@{
  localOnly = $true
  signed = $false
  version = $version
  build = $build
  baseCommit = $revision
  localChanges = $changes.Count -gt 0
  files = @($records)
} | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath "$target\$Stage.json" -Encoding utf8NoBOM
Write-Host "Local $Stage inventory in $target"
