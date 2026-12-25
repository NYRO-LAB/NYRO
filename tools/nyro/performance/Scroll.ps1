# SPDX-License-Identifier: MPL-2.0
#Requires -Version 7.0
param(
  [Parameter(Mandatory)][ValidatePattern('^\d{14}$')][string]$Build,
  [ValidateRange(4,180)][int]$Seconds=24,
  [switch]$Optimized,
  [switch]$Local,
  [switch]$WithoutLayers
)
$ErrorActionPreference='Stop'
$root=(Resolve-Path "$PSScriptRoot\..\..\..").Path
. "$PSScriptRoot\..\Probe.ps1"
$exe=Get-NYROProbeEngine $root $Build -Optimized:$Optimized
$dir=Join-Path $root ('dist\check-' + [guid]::NewGuid().ToString('N'))
$profile="$dir\profile"
$null=New-Item -ItemType Directory -Path $profile
Write-Output $dir
if ($Local) {
  $candidate="$root\dist\local\NYRO-$Build"
  if ((Get-FileHash "$candidate\engine\NYRO.exe").Hash -cne (Get-FileHash $exe).Hash -or
      (Get-FileHash "$candidate\engine\xul.dll").Hash -cne (Get-FileHash (Join-Path (Split-Path $exe) 'xul.dll')).Hash) {
    throw 'Local and release engines differ'
  }
}
Copy-NYROProbe $root $dir $Build 'performance\scroll-probe.mjs' -Local:$Local
Copy-Item -LiteralPath "$PSScriptRoot\feed.html" -Destination $dir
Copy-Item -LiteralPath "$root\src\zen\welcome\welcome-background.mp4" -Destination "$dir\clip.mp4"
@(
  'user_pref("widget.windows.window_occlusion_tracking.enabled", false);'
  'user_pref("nyro.sidebar.behavior", "push");'
  if ($WithoutLayers) { 'user_pref("gfx.webrender.compositor", false);' }
) | Set-Content -LiteralPath "$profile\user.js"
$env:NYRO_SCROLL_PROFILE=$profile
$env:NYRO_SCROLL_SECONDS="$Seconds"
$env:MOZ_HEADLESS=$null
$env:MOZ_NO_REMOTE='1'
$env:MOZ_CRASHREPORTER_DISABLE='1'
$env:NYRO_REGISTERED=$null
$env:NYRO_ADOPT_PROFILE=$null
$arguments="-app ""$dir\browser-$Build\application.ini"" -wait-for-browser -no-remote -offline -profile ""$profile"""
$p=Start-Process -FilePath $exe -ArgumentList $arguments -WindowStyle Hidden -WorkingDirectory $dir -PassThru -RedirectStandardOutput "$dir\out.log" -RedirectStandardError "$dir\err.log"
if (!$p.WaitForExit(($Seconds+40)*1000) -or $p.ExitCode) {throw "Scroll probe failed in $dir"}
$report=Get-Content -LiteralPath "$profile\scroll.json" -Raw | ConvertFrom-Json
if ($report.profile -cne $profile -or !$report.offline -or $report.error -or $report.transitions) {throw "Invalid run in $dir. $($report.error) Sidebar transitions $($report.transitions)"}
if ($WithoutLayers -and $report.renderer -cne 'WebRender') {throw "Expected GPU WebRender without the layer compositor, got $($report.renderer)"}
$report | Select-Object renderer,remote,transitions,build,viewport
$report.samples | Format-Table ms,scroll,frames,maximum,paused,stale,preloaded
if ($report.samples.Count -lt 3 -or ($report.samples | Where-Object { $_.stale -or $_.paused -or !$_.frames })) {throw "Stalled scroll in $dir"}
