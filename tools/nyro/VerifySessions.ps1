# SPDX-License-Identifier: MPL-2.0
#Requires -Version 7.0
param(
  [Parameter(Mandatory)][ValidatePattern('^\d{14}$')][string]$PreviousBuild,
  [switch]$IncludeIntermediate,
  [switch]$TestCapture
)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path "$PSScriptRoot\..\..").Path
$current = (Select-String -Path "$PSScriptRoot\application.ini" -Pattern '^BuildID=(\d{14})$').Matches.Groups[1].Value
if ([long]$PreviousBuild -ge [long]$current) { throw 'Expected an older NYRO build' }
$builds = @($PreviousBuild)
if ($IncludeIntermediate) {
  foreach ($folder in Get-ChildItem -LiteralPath "$root\dist\NYRO" -Directory | Sort-Object Name) {
    if ($folder.Name -match '^browser-(\d{14})$' -and
        $Matches[1] -gt $PreviousBuild -and $Matches[1] -lt $current) {
      $builds += $Matches[1]
    }
  }
}
$builds += $current
$runtime = (Select-String -Path "$PSScriptRoot\application.ini" -Pattern '^RuntimeBuildID=(\d{14})$').Matches.Groups[1].Value
$dir = Join-Path $root ('dist\check-' + [guid]::NewGuid().ToString('N'))
$profile = Join-Path $dir 'profile'
$null = New-Item -ItemType Directory -Path $profile
# Older builds still enable the independent daily ping on a fresh profile.
@('user_pref("datareporting.usage.uploadEnabled", false);',
  'user_pref("browser.privacySegmentation.createdShortcut", true);') | Set-Content -LiteralPath "$profile\prefs.js"
Write-Output $dir
. "$PSScriptRoot\Probe.ps1"
foreach ($build in $builds) {
  Copy-NYROProbe $root $dir $build $runtime 'session-smoke.mjs'
}
$env:NYRO_SESSION_TEST_PROFILE = $profile
try {
  # Each build runs twice. The second launch is the ordinary-restart control.
  $run = 0
  foreach ($build in ($builds | ForEach-Object { $_; $_ })) {
    $run++
    $exe = Get-NYROProbeEngine $root $build
    if ($TestCapture -and $build -eq $current) { $env:NYRO_TEST_FAKE_CAMERA = $profile }
    & node "$PSScriptRoot\session-site.mjs" $build $exe
    if ($LASTEXITCODE) { throw "Session probe did not exit in $dir" }
    $report = Get-Content -LiteralPath "$profile\report.json" -Raw | ConvertFrom-Json
    if ($report.profile -ne $profile -or $report.failures.Count -or
        $report.runs.Count -ne $run -or $report.runs[-1].build -ne $build -or !$report.runs[-1].sameTab) {
      throw "Session check failed in $dir. $($report.failures -join ', ')"
    }
  }
  if ($report.runs.Count -ne (2 * $builds.Count)) { throw 'Missing session run' }
  $report.runs | Format-Table
} finally {
  Remove-Item -LiteralPath Env:NYRO_SESSION_TEST_PROFILE
  if ($TestCapture) { Remove-Item -LiteralPath Env:NYRO_TEST_FAKE_CAMERA -ErrorAction SilentlyContinue }
}
