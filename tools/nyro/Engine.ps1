# SPDX-License-Identifier: MPL-2.0
function Install-NYROEngine([string]$source, [string]$destination, [string]$root) {
  # Gecko keys the default profile by engine path.
  $engine = Join-Path $destination 'engine'
  $files = @('platform.ini','dependentlibs.list','omni.ja','plugin-container.exe',
    'notification-helper.exe','nmhproxy.exe','defaults','fonts','gmp-clearkey',
    'installation_dir_layout') + (Get-ChildItem -LiteralPath $source -File -Filter '*.dll').Name
  if (Test-Path -LiteralPath $engine) {
    if ((Get-Item -LiteralPath $engine).LinkType -or
        (Get-Content -LiteralPath "$engine\platform.ini") -notcontains 'BuildID=20261219014157' -or
        (Get-Item -LiteralPath "$engine\NYRO.exe").VersionInfo.FileDescription -ne 'NYRO Browser' -or
        (Get-FileHash -LiteralPath "$engine\NYRO.exe").Hash -ne (Get-Content -LiteralPath "$engine\NYRO.sha256")) {
      throw 'Unexpected NYRO engine. A runtime change needs a separate upgrade.'
    }
    foreach ($name in $files) {
      $item = Get-Item -LiteralPath (Join-Path $source $name)
      if (!$item.PSIsContainer -and
          (Get-FileHash -LiteralPath "$engine\$name").Hash -ne (Get-FileHash -LiteralPath $item.FullName).Hash) {
        throw "Unexpected NYRO engine file $name"
      }
    }
    return
  }
  $stage = Join-Path $destination ('stage-' + [guid]::NewGuid().ToString('N'))
  $null = New-Item -ItemType Directory -Path $stage
  Push-Location -LiteralPath $stage
  try {
    & windres.exe -DNYRO_ENGINE -I "$root\src\nyro" -O coff "$PSScriptRoot\launcher.rc" engine.res
    if ($LASTEXITCODE) { throw 'Engine resource compilation failed' }
    & gcc.exe -std=c17 -municode -Os -Wall -Wextra -Werror -static '-Wl,--nxcompat,--dynamicbase,--high-entropy-va' "$PSScriptRoot\brand-engine.c" engine.res -limagehlp -o brand-engine.exe
    if ($LASTEXITCODE) { throw 'Engine branding tool compilation failed' }
    & "$stage\brand-engine.exe" "$source\zen.exe"
    if ($LASTEXITCODE) { throw "Engine branding failed at step $LASTEXITCODE" }
    $info = (Get-Item -LiteralPath "$stage\NYRO.exe").VersionInfo
    if ($info.FileDescription -ne 'NYRO Browser' -or $info.OriginalFilename -cne 'NYRO.exe' -or
        (Get-AuthenticodeSignature -LiteralPath "$stage\NYRO.exe").Status -ne 'NotSigned') {
      throw 'Unexpected engine metadata'
    }
    (Get-FileHash -LiteralPath "$stage\NYRO.exe").Hash | Set-Content -LiteralPath "$stage\NYRO.sha256"
    foreach ($name in $files) {
      $from = Join-Path $source $name
      if ((Get-Item -LiteralPath $from).LinkType) { throw "Unexpected runtime link $name" }
      Copy-Item -LiteralPath $from -Destination $stage -Recurse
    }
  } finally {
    Pop-Location
    Remove-Item -LiteralPath "$stage\engine.res", "$stage\brand-engine.exe" -ErrorAction SilentlyContinue
  }
  if ((Resolve-Path -LiteralPath $stage).Path -ne $stage -or
      (Split-Path -Parent $stage) -ne $destination -or (Get-Item -LiteralPath $stage).LinkType) {
    throw 'Unexpected engine directory'
  }
  Rename-Item -LiteralPath $stage -NewName 'engine'
}
