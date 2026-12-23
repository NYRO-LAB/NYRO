# SPDX-License-Identifier: MPL-2.0
#Requires -Version 7.0
param(
  [Parameter(Mandatory)][ValidatePattern('^[a-z0-9-]+$')][string]$Label,
  [ValidatePattern('^\d{14}$')][string]$ReferenceBuild,
  [ValidateRange(800,3200)][int]$Width=1440,
  [ValidateRange(1,5000)][int]$Cards=850,
  [ValidateSet('1','1.25','1.5')][string]$Scale='1',
  [ValidateSet(60,120,165)][int]$Refresh,
  [ValidateRange(1,8)][int]$Rounds=2
)
. "$PSScriptRoot\..\SourceTools.ps1"
$build=(Select-String -LiteralPath "$PSScriptRoot\..\application.ini" -Pattern '^BuildID=(\d{14})$').Matches.Groups[1].Value
$local="$root\dist\local\NYRO-$build"
$Control=[bool]$ReferenceBuild
$source="$local\browser-$build"
$dir=Join-Path $root ('dist\check-' + [guid]::NewGuid().ToString('N'))
$profile="$dir\profile"
$app="$dir\browser"
$output="$work\perf\results\$Label-sidebar.json"
if (Test-Path -LiteralPath $output) {throw 'Use a new label'}
$null=New-Item -ItemType Directory -Path $profile,$app
Copy-Item -LiteralPath "$source\application.ini","$source\omni.ja","$source\chrome" -Destination $app -Recurse
Copy-Item -LiteralPath "$PSScriptRoot\responsive.html" -Destination $dir
$zip=[IO.Compression.ZipFile]::Open("$app\omni.ja",'Update')
function Write-TestModule([string]$path,[string]$file,[switch]$Append) {
  $stream=$zip.GetEntry("chrome/browser/content/browser/$path").Open()
  try {
    if ($Append) { $stream.Position=$stream.Length } else { $stream.SetLength(0) }
    $stream.Write([Text.Encoding]::UTF8.GetBytes([Environment]::NewLine+[IO.File]::ReadAllText($file)))
  } finally { $stream.Dispose() }
}
try {
  Write-TestModule 'ZenStartup.mjs' "$PSScriptRoot\sidebar-probe.mjs" -Append
  if ($Control) {
    $base=[IO.Compression.ZipFile]::OpenRead("$root\dist\source\package-$ReferenceBuild\browser-$ReferenceBuild\omni.ja")
    try {
      foreach ($key in 'zen-components/ZenCompactMode.mjs','nyro/browser.css') {
        $path="chrome/browser/content/browser/$key"
        $inFile=$base.GetEntry($path).Open()
        $outFile=$zip.GetEntry($path).Open()
        try {
          $outFile.SetLength(0)
          $inFile.CopyTo($outFile)
        } finally { $inFile.Dispose(); $outFile.Dispose() }
      }
    } finally { $base.Dispose() }
  } else {
    Write-TestModule 'zen-components/ZenCompactMode.mjs' "$root\src\zen\compact-mode\ZenCompactMode.mjs"
    Write-TestModule 'nyro/browser.css' "$root\src\nyro\browser.css"
  }
} finally { $zip.Dispose() }
$env:NYRO_SIDEBAR_PROFILE=$profile
$env:NYRO_SIDEBAR_ROUNDS="$Rounds"
$env:NYRO_SIDEBAR_CARDS="$Cards"
'user_pref("layout.css.devPixelsPerPx", "' + $Scale + '");' | Set-Content -LiteralPath "$profile\user.js"
if ($Refresh) { 'user_pref("layout.frame_rate", ' + $Refresh + ');' | Add-Content -LiteralPath "$profile\user.js" }
$env:MOZ_HEADLESS_WIDTH="$Width"
$env:MOZ_HEADLESS_HEIGHT='900'
$env:MOZ_HEADLESS='1'
$env:MOZ_CRASHREPORTER_DISABLE='1'
$env:MOZ_NO_REMOTE='1'
$env:NYRO_REGISTERED=$null
$env:NYRO_ADOPT_PROFILE=$null
$arguments="-app ""$app\application.ini"" -no-remote -headless -offline -profile ""$profile"""
Write-Host "$Label $dir"
$p=Start-Process -FilePath "$local\engine\NYRO.exe" -ArgumentList $arguments -WorkingDirectory $dir -WindowStyle Hidden -PassThru -RedirectStandardOutput "$dir\sidebar-out.log" -RedirectStandardError "$dir\sidebar-err.log"
if (!$p.WaitForExit(90000) -or $p.ExitCode -ne 0) {throw "Probe failed. See $dir\sidebar-err.log"}
$report=Get-Content -LiteralPath "$profile\sidebar.json" -Raw | ConvertFrom-Json
if ($report.profile -cne $profile -or !$report.offline -or $report.error) {throw "Invalid run. $($report.error)"}
if ($report.tests.Count -ne $Rounds * 4 -or $report.edges.Count -ne 6) {throw 'Incomplete sidebar samples'}
foreach ($test in $report.tests) {
  if ($test.drift -gt 1 -or $test.finalError -gt 1 -or $test.maxError -gt 1 -or !$test.resizeCount) {
    throw "Unstable viewport in $profile"
  }
  if (!$Control -and !$test.interpolated) {throw 'Missing intermediate sizes'}
}
$report | Add-Member -NotePropertyName control -NotePropertyValue $Control
$report | Add-Member -NotePropertyName referenceBuild -NotePropertyValue $ReferenceBuild
$report | ConvertTo-Json -Depth 12 | Set-Content -LiteralPath $output
$report.tests | Format-Table side,action,resizeCount,frames,interpolated,maxError,drift,work,maxGap,finalError
