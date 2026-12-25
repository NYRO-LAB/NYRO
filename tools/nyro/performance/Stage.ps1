# SPDX-License-Identifier: MPL-2.0
#Requires -Version 7.0
param([Parameter(Mandatory)][ValidateSet('base','train','thin','pgo','both')][string]$Variant,
      [ValidatePattern('^\d{14}$')][string]$ReferenceBuild)
. "$PSScriptRoot\..\SourceTools.ps1"
$build=if ($ReferenceBuild) { $ReferenceBuild } else {
  (Select-String -LiteralPath "$PSScriptRoot\..\application.ini" -Pattern '^BuildID=(\d{14})$').Matches.Groups[1].Value
}
$base="$root\dist\source\package-$build"
$lab="$work\perf"
$target="$lab\$Variant"
$obj=if($Variant -eq 'base'){'obj'}else{"o-$Variant"}
$bin="$work\$obj\dist\bin"
$reference="$work\obj\dist\bin"
$flags=Get-Content -LiteralPath "$work\$obj\config\autoconf.mk"
$stamp=(Select-String -LiteralPath "$base\engine\platform.ini" -Pattern '^SourceStamp=([a-f0-9]{40})$').Matches.Groups[1].Value
$runtime=Get-Content -LiteralPath "$bin\platform.ini"
$id=@(($runtime -cmatch '^BuildID=\d{14}$') -replace '^BuildID=','')
if (!$stamp -or $id.Count -ne 1 -or $runtime -cnotcontains "SourceStamp=$stamp" -or
    $runtime -cnotcontains "Milestone=$sourceVersion" -or
    ($flags -contains 'MOZ_PROFILE_GENERATE = 1') -ne ($Variant -eq 'train') -or
    ($flags -contains 'MOZ_PROFILE_USE = 1') -ne ($Variant -in 'pgo','both') -or
    [bool]($flags -match '^MOZ_LTO_CFLAGS = .*flto=thin') -ne ($Variant -in 'thin','both') -or
    $flags -notcontains 'MOZ_REQUIRE_SIGNING = 1' -or
    $flags -notcontains 'MOZ_OPTIMIZE_FLAGS = -O2' -or
    $flags -match '^MOZ_(SERVICES_HEALTHREPORT|NORMANDY|DATA_REPORTING|TELEMETRY_REPORTING|CRASHREPORTER|UPDATER) = 1$') {
  throw "Invalid compiler inputs for $Variant"
}
if ($Variant -ne 'base' -and !(Select-String -LiteralPath "$lab\$Variant.log" -SimpleMatch "NYRO $Variant compile complete" -Quiet)) {
  throw 'Build did not finish'
}
$null=New-Item -ItemType Directory -Force -Path "$target\engine","$target\browser\chrome\icons\default"
if ((Get-Item -LiteralPath $target).LinkType -or (Get-ChildItem -LiteralPath $target -Force -Recurse -Attributes ReparsePoint | Select-Object -First 1)) {
  throw 'Expected a private experiment folder without links'
}
# Use identical packaged resources, with each build supplying its own native files.
foreach ($file in Get-ChildItem -LiteralPath "$base\engine" -File -Recurse) {
  $key=[IO.Path]::GetRelativePath("$base\engine",$file.FullName)
  if ($key -eq 'NYRO.sha256') {continue}
  $src=$file.FullName
  if ($key -ne 'omni.ja') {
    if ((Get-FileHash -LiteralPath "$reference\$key").Hash -ne (Get-FileHash -LiteralPath $src).Hash) {
      throw "Reference no longer matches packaged $key"
    }
    $src="$bin\$key"
  }
  $out="$target\engine\$key"
  $null=New-Item -ItemType Directory -Force -Path (Split-Path -Parent $out)
  Copy-Item -LiteralPath $src -Destination $out -Force
  if ((Get-FileHash -LiteralPath $src).Hash -ne (Get-FileHash -LiteralPath $out).Hash) {throw "Mismatch in $key"}
}
$source="$base\browser-$build"
$app="$target\browser"
$ini=[IO.File]::ReadAllText("$source\application.ini") -replace '(?m)^RuntimeBuildID=\d{14}',"RuntimeBuildID=$id"
[IO.File]::WriteAllText("$app\application.ini",$ini)
Copy-Item -LiteralPath "$source\chrome\icons\default\main-window.ico" -Destination "$app\chrome\icons\default" -Force
Copy-Item -LiteralPath "$source\omni.ja" -Destination "$app\omni.ja" -Force
$zip=[IO.Compression.ZipFile]::Open("$app\omni.ja",'Update')
try {
  $stream=$zip.GetEntry('chrome/browser/content/browser/ZenStartup.mjs').Open()
  try {
    $stream.Position=$stream.Length
    $stream.Write([Text.Encoding]::UTF8.GetBytes([Environment]::NewLine+[IO.File]::ReadAllText("$PSScriptRoot\probe.mjs")))
  } finally { $stream.Dispose() }
} finally { $zip.Dispose() }
if (Test-Path -LiteralPath "$target\browser-$build\NYROUpdate.exe") {throw 'No updater expected in lab'}
$native = Get-ChildItem -LiteralPath "$target\engine" -File -Recurse | Where-Object Extension -in '.dll','.exe'
[ordered]@{
  variant=$Variant; revision=$stamp; build=$build; runtime=$id[0]
  nativeBytes=($native | Measure-Object Length -Sum).Sum
  xulBytes=(Get-Item -LiteralPath "$target\engine\xul.dll").Length
  probe=(Get-FileHash -LiteralPath "$PSScriptRoot\probe.mjs").Hash
  xul=(Get-FileHash -LiteralPath "$target\engine\xul.dll").Hash
  exe=(Get-FileHash -LiteralPath "$target\engine\NYRO.exe").Hash
  training=if ($Variant -in 'pgo','both') {(Get-FileHash -LiteralPath "$lab\training.profdata").Hash}
} | ConvertTo-Json | Set-Content -LiteralPath "$target\build.json"
Write-Output "Staged $Variant ($id) for $build"
