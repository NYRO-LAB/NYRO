# SPDX-License-Identifier: MPL-2.0
#Requires -Version 7.0
param(
  [Parameter(Mandatory)][ValidateSet('base','train','thin','pgo','both')][string]$Variant,
  [Parameter(Mandatory)][ValidatePattern('^[a-z0-9-]+$')][string]$Label,
  [switch]$Settle,
  [ValidateSet('history','home','video','resume')][string]$CloseTest,
  [ValidateSet('off','auto')][string]$Policy='auto'
)
. "$PSScriptRoot\..\SourceTools.ps1"
$lab="$work\perf"
$target="$lab\$Variant"
$meta=Get-Content -LiteralPath "$target\build.json" -Raw | ConvertFrom-Json
$exe="$target\engine\NYRO.exe"
$app="$target\browser"
if ($meta.variant -cne $Variant -or
    $meta.exe -cne (Get-FileHash -LiteralPath $exe).Hash -or
    $meta.xul -cne (Get-FileHash -LiteralPath "$target\engine\xul.dll").Hash -or
    (!$CloseTest -and $meta.probe -cne (Get-FileHash -LiteralPath "$PSScriptRoot\probe.mjs").Hash)) {
  throw 'Stage this build and probe again'
}
$null=New-Item -ItemType Directory -Force -Path "$lab\results"
$output="$lab\results\$Label-$Variant.json"
if (Test-Path -LiteralPath $output) {throw "Duplicate result $output"}
$dir=Join-Path $root ('dist\check-' + [guid]::NewGuid().ToString('N'))
$profile="$dir\profile"
$null=New-Item -ItemType Directory -Path $profile
$env:NYRO_PERF_CLOSE=$null
if ($CloseTest) {
  if ($Variant -ne 'both' -or $Settle) {throw 'Use the local optimized build for close tests'}
  $meta.build=(Select-String -LiteralPath "$PSScriptRoot\..\application.ini" -Pattern '^BuildID=(\d{14})$').Matches.Groups[1].Value
  $local="$root\dist\local\NYRO-$($meta.build)"
  $exe="$local\engine\NYRO.exe"
  $source="$local\browser-$($meta.build)"
  $meta.exe=(Get-FileHash -LiteralPath "$work\o-both\dist\bin\nyro.exe").Hash
  if ($meta.exe -cne (Get-FileHash -LiteralPath $exe).Hash -or
      $meta.xul -cne (Get-FileHash -LiteralPath "$local\engine\xul.dll").Hash) {
    throw 'Optimized engine mismatch'
  }
  $env:NYRO_PERF_CLOSE=$CloseTest
  $app="$dir\browser"
  $null=New-Item -ItemType Directory -Path $app
  Copy-Item -LiteralPath "$source\application.ini","$source\omni.ja","$source\chrome" -Destination $app -Recurse
  $meta.probe=(Get-FileHash -LiteralPath "$PSScriptRoot\probe.mjs").Hash
  $meta | Add-Member -NotePropertyMembers @{
    policy=$Policy; scenario=$CloseTest; archive=(Get-FileHash -LiteralPath "$source\omni.ja").Hash
  }
  $zip=[IO.Compression.ZipFile]::Open("$app\omni.ja",'Update')
  try {
    $stream=$zip.GetEntry('chrome/browser/content/browser/ZenStartup.mjs').Open()
    try {
      $stream.Position=$stream.Length
      $stream.Write([Text.Encoding]::UTF8.GetBytes([Environment]::NewLine+[IO.File]::ReadAllText("$PSScriptRoot\probe.mjs")))
    } finally { $stream.Dispose() }
    if ($Policy -eq 'off') {
      $stream=$zip.GetEntry('chrome/browser/content/browser/nyro/Windows.mjs').Open()
      try {
        $reader=[IO.StreamReader]::new($stream,[Text.Encoding]::UTF8,$true,4096,$true)
        try { $code=$reader.ReadToEnd() } finally { $reader.Dispose() }
        if (!$code.Contains('schedule(false);')) { throw 'Unexpected idle policy' }
        $stream.SetLength(0)
        $stream.Write([Text.Encoding]::UTF8.GetBytes($code.Replace('schedule(false);','')))
      } finally { $stream.Dispose() }
    }
  } finally { $zip.Dispose() }
}
Copy-Item -LiteralPath "$PSScriptRoot\..\measure-page.html" -Destination "$dir\media.html"
Copy-Item -LiteralPath "$PSScriptRoot\training.html","$PSScriptRoot\cards.html" -Destination $dir
Copy-Item -LiteralPath "$root\src\zen\welcome\welcome-background.mp4" -Destination "$dir\clip.mp4"
$env:NYRO_PERF_PROFILE=$profile
$env:NYRO_PERF_SETTLE=if ($Settle) {$profile} else {$null}
$env:MOZ_HEADLESS_WIDTH='1440'
$env:MOZ_HEADLESS_HEIGHT='900'
$env:MOZ_HEADLESS='1'
$env:MOZ_CRASHREPORTER_DISABLE='1'
$env:MOZ_CRASHREPORTER_NO_REPORT='1'
$env:MOZ_NO_REMOTE='1'
$env:NYRO_ADOPT_PROFILE=$null
$env:LLVM_PROFILE_FILE=$null
$modes=@('warm','measure')
if ($Variant -eq 'train') {
  $modes=@('warm','train')
  $null=New-Item -ItemType Directory -Path "$lab\raw-$Label"
  $env:LLVM_PROFILE_FILE="$lab\raw-$Label\default_%p_random_%m.profraw"
}
Write-Output "$Label $Variant $dir"
$result=[ordered]@{metadata=$meta; label=$Label}
foreach ($mode in $modes) {
  $env:NYRO_PERF_MODE=$mode
  $arguments="-app ""$app\application.ini"" -no-remote -headless -offline -profile ""$profile"""
  $p=Start-Process -FilePath $exe -ArgumentList $arguments -WorkingDirectory $dir -WindowStyle Hidden -PassThru -RedirectStandardOutput "$dir\$mode-out.log" -RedirectStandardError "$dir\$mode-err.log"
  if (!$p.WaitForExit(210000) -or $p.ExitCode -ne 0) {throw "Probe failed or timed out. See $dir\$mode-err.log"}
  $report=Get-Content -LiteralPath "$profile\lab.json" -Raw | ConvertFrom-Json
  if ($report.mode -cne $mode -or $report.profile -cne $profile -or !$report.offline -or $report.failures.Count) {
    throw "Invalid $mode probe. $($report.failures -join ' ')"
  }
  $result[$mode]=$report
  Write-Output "$mode completed. Ready after $($report.readyMS) ms"
}
$result | ConvertTo-Json -Depth 14 | Set-Content -LiteralPath $output
