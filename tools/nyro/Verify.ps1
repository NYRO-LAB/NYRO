# SPDX-License-Identifier: MPL-2.0
#Requires -Version 7.0
param([switch]$TestWindow, [switch]$TestLegacy, [switch]$Optimized)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path "$PSScriptRoot\..\..").Path
& node --check "$PSScriptRoot\smoke.mjs"
if ($LASTEXITCODE) { throw 'Invalid smoke test' }
& node --test "$PSScriptRoot\tests.mjs"
if ($LASTEXITCODE) { throw 'Unit tests failed' }
$objectDir = if ($Optimized) { 'o-both' } else { 'obj' }
$dir = & "$PSScriptRoot\Build.ps1" -TestBuild -TestWindow:$TestWindow -Optimized:$Optimized
Write-Host $dir
$mock = Join-Path $dir 'mock-appdata'
$null = New-Item -ItemType Directory -Path "$mock\Foxxz\Profiles\Test" -Force
& gcc.exe -std=c17 -municode -Wall -Wextra -Werror -static "$PSScriptRoot\test-profile-move.c" -lshell32 -o "$dir\profile-move.exe"
if ($LASTEXITCODE) { throw 'Profile migration test compilation failed' }
& "$dir\profile-move.exe" $mock
if ($LASTEXITCODE) { throw 'Profile migration test failed' }
& gcc.exe -std=c17 -municode -Wall -Wextra -Werror -static "$PSScriptRoot\test-open-target.c" -lshell32 -o "$dir\open-target.exe"
if ($LASTEXITCODE) { throw 'Handler test compilation failed' }
Set-Content -LiteralPath "$dir\local site.html" -Value '<title>NYRO</title>'
& "$dir\open-target.exe" --open "$dir\local site.html"
if ($LASTEXITCODE) { throw 'Handler test failed' }
if ($TestLegacy) {
  @(
    'user_pref("nyro.test.legacy", true);'
    'user_pref("browser.shell.checkDefaultBrowser", true);'
    'user_pref("datareporting.usage.uploadEnabled", true);'
    'user_pref("toolkit.telemetry.enabled", true);'
    'user_pref("datareporting.healthreport.uploadEnabled", true);'
    'user_pref("browser.crashReports.unsubmittedCheck.autoSubmit2", true);'
    'user_pref("browser.search.suggest.enabled", true);'
    'user_pref("browser.urlbar.suggest.clipboard", true);'
    'user_pref("nimbus.rollouts.enabled", true);'
    'user_pref("browser.ai.control.default", "blocked");'
    'user_pref("browser.ai.control.translations", "blocked");'
    'user_pref("browser.translations.enable", false);'
    'user_pref("browser.ml.chat.enabled", true);'
    'user_pref("browser.smartwindow.enabled", true);'
    'user_pref("browser.preferences.aiControls", true);'
    'user_pref("zen.library.enabled", true);'
    'user_pref("browser.download.autohideButton", true);'
    'user_pref("browser.uiCustomization.state", "{\"placements\":{\"widget-overflow-fixed-list\":[\"downloads-button\"],\"zen-sidebar-foot-buttons\":[\"zen-library-button\",\"zen-workspaces-button\",\"zen-create-new-button\"]},\"seen\":[],\"dirtyAreaCache\":[\"widget-overflow-fixed-list\",\"zen-sidebar-foot-buttons\"],\"currentVersion\":28,\"newElementCount\":0}");'
    'user_pref("nyro.toolbar.swapSides", true);'
    'user_pref("nyro.sidebar.push", true);'
    'user_pref("zen.view.compact.enable-at-startup", true);'
    'user_pref("zen.view.compact.hide-tabbar", true);'
    'user_pref("zen.view.use-single-toolbar", false);'
  ) | Set-Content -LiteralPath "$dir\profile\prefs.js" -Encoding utf8NoBOM
}
if ($TestWindow) {
  # Windows can fully cover a test window. Keep Gecko's refresh driver running
  # for real CSS transitions in this disposable profile only.
  'user_pref("widget.windows.window_occlusion_tracking.enabled", false);' |
    Add-Content -LiteralPath "$dir\profile\prefs.js" -Encoding utf8NoBOM
}
$report = Join-Path $dir 'profile\report.json'
if (!$TestWindow) { $env:MOZ_HEADLESS = "1" }
$style = if ($TestWindow) { "Normal" } else { "Hidden" }
# Redirecting the browser's standard handles masks missing pipes in the updater.
$process = Start-Process -FilePath "$dir\NYRO.exe" -WindowStyle $style -PassThru
$exe = "$dir\engine\NYRO.exe"
# WMI can report a child before its executable path resolves.
for ($n = 0; $n -lt 60 -and !(Test-Path -LiteralPath "$dir\profile\browser.png"); $n++) {
  Start-Sleep -Milliseconds 250
}
$tree = @(Get-CimInstance Win32_Process -Filter "Name='NYRO.exe' OR Name='zen.exe'" -Property Name,ProcessId,ParentProcessId,ExecutablePath)
# Each test has its own engine directory.
$browser = @($tree | Where-Object { $_.ExecutablePath -eq $exe })
$workers = @($tree | Where-Object { $_.ParentProcessId -in $browser.ProcessId })
$workers | Select-Object Name, ProcessId, ParentProcessId, ExecutablePath | ConvertTo-Json | Set-Content -LiteralPath "$dir\processes.json"
$timeoutSeconds = if ($TestWindow) { 140 } else { 95 }
for ($n = 0; $n -lt 4 * $timeoutSeconds -and !(Test-Path -LiteralPath $report); $n++) { Start-Sleep -Milliseconds 250 }
if (!$process.WaitForExit(10000) -or $process.ExitCode -ne 0 -or !(Test-Path -LiteralPath $report)) {
  throw "No complete browser test (exit code $($process.ExitCode)). Check $dir."
}
$result = Get-Content -Raw -LiteralPath $report | ConvertFrom-Json
$info = (Get-Item -LiteralPath $exe).VersionInfo
if (!$workers.Count -or ($workers | Where-Object { $_.ExecutablePath -ne $exe }) -or
    $info.ProductName -cne 'NYRO' -or $info.CompanyName -cne 'NYRO-LAB' -or
    $info.OriginalFilename -ine 'nyro.exe' -or
    (Get-FileHash -LiteralPath $exe).Hash -ne (Get-FileHash -LiteralPath "$root\.dotbuild\$objectDir\dist\bin\nyro.exe").Hash) {
  $workers | Format-Table Name, ProcessId, ParentProcessId, ExecutablePath | Out-String | Write-Host
  throw "Windows process identity check failed in $dir"
}
Write-Output "Windows verified NYRO Browser, NYRO.exe and $($workers.Count) child processes."
if ($result.failures.Count -or $result.profile -ne "$dir\profile") {
  throw "Browser check failed. $($result.failures -join ', ') See $report."
}
$env:MOZ_HEADLESS = "1"
$second = Start-Process -FilePath "$dir\NYRO.exe" -WindowStyle Hidden -PassThru -RedirectStandardOutput "$dir\restart-out.txt" -RedirectStandardError "$dir\restart-err.txt"
if (!$second.WaitForExit(30000) -or $second.ExitCode -ne 0 -or !(Test-Path -LiteralPath "$dir\profile\restart.json")) {
  throw "No complete workspace restart test in $dir"
}
$restart = Get-Content -Raw -LiteralPath "$dir\profile\restart.json" | ConvertFrom-Json
if ($restart.failures.Count) { throw "Import after restart failed. $($restart.failures -join ', ') See $dir." }
Write-Output "NYRO test passed with Gecko $($result.version). Report and screenshots in $dir\profile."
