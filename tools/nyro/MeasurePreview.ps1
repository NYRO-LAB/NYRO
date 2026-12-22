# SPDX-License-Identifier: MPL-2.0
#Requires -Version 7.0
param([ValidatePattern('^\d{14}$')][string]$Build, [switch]$Offline, [switch]$Settle,
      [switch]$Startup, [switch]$TestWindow, [switch]$Reclaim)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path "$PSScriptRoot\..\..").Path
$current = (Select-String -Path "$PSScriptRoot\application.ini" -Pattern '^BuildID=(\d{14})$').Matches.Groups[1].Value
if (!$Build) { $Build = $current }
$runtime = (Select-String -Path "$PSScriptRoot\application.ini" -Pattern '^RuntimeBuildID=(\d{14})$').Matches.Groups[1].Value
. "$PSScriptRoot\Probe.ps1"
$exe = Get-NYROProbeEngine $root $Build
$dir = Join-Path $root ('dist\check-' + [guid]::NewGuid().ToString('N'))
$profile = Join-Path $dir 'profile'
$null = New-Item -ItemType Directory -Path $profile
Write-Output $dir
Copy-NYROProbe $root $dir $Build $runtime 'measure-preview.mjs'
Copy-Item -LiteralPath "$root\src\zen\welcome\welcome-background.mp4" -Destination "$dir\clip.mp4"
Copy-Item -LiteralPath "$PSScriptRoot\measure-page.html" -Destination "$dir\test.html"
$env:NYRO_MEASURE_PROFILE = $profile
try {
  $argsList = "-app ""$dir\browser-$Build\application.ini"" -no-remote -profile ""$profile"""
  if (!$TestWindow) { $argsList += ' -headless' }
  $style = if ($TestWindow) { "Normal" } else { "Hidden" }
  if ($Offline) { $argsList += ' -offline' }
  if ($Startup) { $env:NYRO_MEASURE_STARTUP = $profile }
  if ($Reclaim) { $env:NYRO_MEASURE_RECLAIM = $profile }
  if ($Settle) { $env:NYRO_MEASURE_SETTLE = $profile }
  $process = Start-Process -FilePath $exe -ArgumentList $argsList -WindowStyle $style -PassThru
  if (!$process.WaitForExit(110000) -or $process.ExitCode -ne 0) { throw "Probe did not exit in $dir" }
  # In windowed mode the Windows launcher can exit before the browser.
  if ($TestWindow) {
    for ($i = 0; $i -lt 440 -and !(Test-Path -LiteralPath "$profile\report.json"); $i++) {
      Start-Sleep -Milliseconds 250
    }
  }
  $report = Get-Content -LiteralPath "$profile\report.json" -Raw | ConvertFrom-Json
  if ($report.profile -ne $profile -or $report.failures.Count -or $report.build -ne $Build -or
      ($Offline -and !$report.offline)) {
    throw "Measurement failed in $dir. $($report.failures -join ', ')"
  }
  $report.samples | Format-Table
  $report.memory
  $report.requests
  if ($report.blocked) {
    Write-Output "Intercepted telemetry in test copy: $($report.blocked -join ', ')"
    if ($Build -eq $current) { throw "Unexpected telemetry request in build $Build" }
  }
} finally {
  Remove-Item -LiteralPath Env:NYRO_MEASURE_PROFILE
  if ($Startup) { Remove-Item -LiteralPath Env:NYRO_MEASURE_STARTUP }
  if ($Reclaim) { Remove-Item -LiteralPath Env:NYRO_MEASURE_RECLAIM }
  if ($Settle) { Remove-Item -LiteralPath Env:NYRO_MEASURE_SETTLE }
}
