# SPDX-License-Identifier: MPL-2.0
function Install-NYROEngine([string]$source, [string]$destination, [string]$root,
                            [ValidateSet('obj','o-both')][string]$ObjectDir='obj') {
  $dist = "$root\.dotbuild\$ObjectDir\dist"
  if ($source -ne "$dist\nyro" -or (Get-Item -LiteralPath $source).LinkType -or
      (Get-ChildItem -LiteralPath $source -Force -Recurse -Attributes ReparsePoint | Select-Object -First 1)) {
    throw 'Expected a local mach package without links'
  }
  foreach ($name in 'nyro.exe','xul.dll','platform.ini','dependentlibs.list','omni.ja','browser\omni.ja','plugin-container.exe') {
    if (!(Test-Path -LiteralPath "$source\$name" -PathType Leaf)) { throw "Missing $name in Gecko package" }
  }
  $platform = Get-Content -LiteralPath "$source\platform.ini"
  $version = (Get-Content -LiteralPath "$root\surfer.json" -Raw | ConvertFrom-Json).version.version
  $ids = @($platform -cmatch '^BuildID=\d{14}$')
  if ($ids.Count -ne 1 -or $platform -cnotcontains "Milestone=$version") { throw 'Unexpected Gecko version or build ID' }
  $hash = (Get-FileHash -LiteralPath "$dist\bin\nyro.exe").Hash
  if ($hash -ne (Get-FileHash -LiteralPath "$source\nyro.exe").Hash -or
      (Get-Item -LiteralPath "$source\nyro.exe").VersionInfo.ProductName -notlike 'NYRO*') {
    throw 'Expected the NYRO executable produced by this build'
  }

  $engine = "$destination\engine"
  $files = @('platform.ini','dependentlibs.list','omni.ja','plugin-container.exe') +
    @(Get-ChildItem -LiteralPath $source -File -Filter '*.dll' | ForEach-Object Name)
  foreach ($item in 'notification-helper.exe','nmhproxy.exe','defaults','fonts','gmp-clearkey','installation_dir_layout') {
    if (Test-Path -LiteralPath "$source\$item") { $files += $item }
  }
  if (Test-Path -LiteralPath $engine) {
    if ((Get-Item -LiteralPath $engine).LinkType -or
        (Get-ChildItem -LiteralPath $engine -Force -Recurse -Attributes ReparsePoint | Select-Object -First 1) -or
        (Get-Content -LiteralPath "$engine\NYRO.sha256" -Raw).Trim() -ne $hash) {
      throw 'Use an empty output directory for a new runtime'
    }
  } else {
    $stage = Join-Path $destination ('stage-' + [guid]::NewGuid().ToString('N'))
    $null = New-Item -ItemType Directory -Path $stage
    Copy-Item -LiteralPath "$source\nyro.exe" -Destination "$stage\NYRO.exe"
    foreach ($name in $files) { Copy-Item -LiteralPath "$source\$name" -Destination $stage -Recurse }
    $hash | Set-Content -LiteralPath "$stage\NYRO.sha256"
    Rename-Item -LiteralPath $stage -NewName 'engine'
  }
  $expected = @{}
  foreach ($name in $files + 'nyro.exe') {
    foreach ($file in Get-ChildItem -LiteralPath "$source\$name" -File -Force -Recurse) {
      $expected[[IO.Path]::GetRelativePath($source, $file.FullName)] = $file.FullName
    }
  }
  foreach ($file in Get-ChildItem -LiteralPath $engine -File -Force -Recurse) {
    $key = [IO.Path]::GetRelativePath($engine, $file.FullName)
    if ($key -eq 'NYRO.sha256') { continue }
    if (!$expected.ContainsKey($key) -or (Get-FileHash -LiteralPath $file.FullName).Hash -ne
        (Get-FileHash -LiteralPath $expected[$key]).Hash) { throw "Unexpected engine file $key" }
    $expected.Remove($key)
  }
  if ($expected.Count) { throw 'Incomplete engine copy' }
  return $ids[0].Substring(8)
}
