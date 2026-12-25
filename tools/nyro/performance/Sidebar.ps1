# SPDX-License-Identifier: MPL-2.0
#Requires -Version 7.0
param(
  [Parameter(Mandatory)][ValidatePattern('^[a-z0-9-]+$')][string]$Label,
  [ValidatePattern('^\d{14}$')][string]$Build,
  [ValidatePattern('^\d{14}$')][string]$ReferenceBuild,
  [ValidateRange(800,3200)][int]$Width=1440,
  [ValidateRange(1,5000)][int]$Cards=850,
  [ValidateRange(0,20000)][int]$WarmupMs=850,
  [ValidateSet('1','1.25','1.5')][string]$Scale='1',
  [ValidateSet(60,120,165)][int]$Refresh,
  [switch]$Windowed,
  [switch]$CheckTiles,
  [switch]$CheckTitle,
  [switch]$Hover,
  [switch]$Video,
  [ValidateRange(1,8)][int]$Rounds=2
)
. "$PSScriptRoot\..\SourceTools.ps1"
if (!$Build) {
  $Build=(Select-String -LiteralPath "$PSScriptRoot\..\application.ini" -Pattern '^BuildID=(\d{14})$').Matches.Groups[1].Value
}
$local="$root\dist\local\NYRO-$build"
$Control=[bool]$ReferenceBuild
$source="$local\browser-$build"
$dir=Join-Path $root ('dist\check-' + [guid]::NewGuid().ToString('N'))
$profile="$dir\profile"
$app="$dir\browser"
$output="$work\perf\results\$Label-sidebar.json"
if (Test-Path -LiteralPath $output) {throw 'Use a new label'}
if ($CheckTitle) {
  $CheckTiles = $Video = $Hover = $true
  if (!$PSBoundParameters.ContainsKey('Width')) { $Width=1300 }
}
$null=New-Item -ItemType Directory -Path $profile,$app
if ($CheckTiles) {
  $Windowed = $true
  $sysroot = "$work\state\vs"
  $sdk = Get-ChildItem "$sysroot\Windows Kits\10\Include" -Directory |
    Sort-Object { [version]$_.Name } -Descending | Select-Object -First 1
  $compiler = "$work\state\clang\bin\clang-cl.exe"
  $flags = @(
    '/nologo','/std:c++20','/EHsc','/O2','-fuse-ld=lld','-winsysroot',$sysroot,
    '-fms-compatibility-version=19.51',"/I$($sdk.FullName)\cppwinrt",
    "/Fo$dir\tiles.obj","/Fe$dir\tiles.exe","$PSScriptRoot\tile-probe.cpp",
    '/link','windowsapp.lib','user32.lib','d3d11.lib'
  )
  & $compiler @flags
  if ($LASTEXITCODE) {throw 'Could not build the compositor probe'}
}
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
$env:NYRO_SIDEBAR_HOVER=if ($Hover) {'1'} else {'0'}
$env:NYRO_SIDEBAR_VIDEO=if ($Video) {'1'} else {'0'}
$env:NYRO_SIDEBAR_TILES=if ($CheckTiles) {'1'} else {'0'}
$env:NYRO_SIDEBAR_TITLE=if ($CheckTitle) {'1'} else {'0'}
$env:NYRO_SIDEBAR_CARDS="$Cards"
$env:NYRO_SIDEBAR_WARMUP="$WarmupMs"
'user_pref("layout.css.devPixelsPerPx", "' + $Scale + '");' | Set-Content -LiteralPath "$profile\user.js"
if ($Refresh) { 'user_pref("layout.frame_rate", ' + $Refresh + ');' | Add-Content -LiteralPath "$profile\user.js" }
$env:MOZ_HEADLESS_WIDTH="$Width"
$env:MOZ_HEADLESS_HEIGHT='900'
$display = '-headless'
if ($Windowed) {
  $display = '-wait-for-browser'
  $env:MOZ_HEADLESS=$null
  'user_pref("widget.windows.window_occlusion_tracking.enabled", false);' | Add-Content -LiteralPath "$profile\user.js"
} else {
  $env:MOZ_HEADLESS='1'
}
$env:MOZ_CRASHREPORTER_DISABLE='1'
$env:MOZ_NO_REMOTE='1'
$env:NYRO_REGISTERED=$null
$env:NYRO_ADOPT_PROFILE=$null
$arguments="-app ""$app\application.ini"" -no-remote $display -offline -profile ""$profile"""
Write-Host "$Label $dir"
$p=Start-Process -FilePath "$local\engine\NYRO.exe" -ArgumentList $arguments -WorkingDirectory $dir -WindowStyle Hidden -PassThru -RedirectStandardOutput "$dir\sidebar-out.log" -RedirectStandardError "$dir\sidebar-err.log"
if ($CheckTiles) {
  $ready = "$profile\tiles.ready"
  for ($i=0; $i -lt 200 -and !$p.HasExited -and !(Test-Path $ready); $i++) { Start-Sleep -Milliseconds 100 }
  if (!(Test-Path $ready)) { throw "No offline test window. See $dir\sidebar-err.log" }
  $browser = Get-Process -Id ([int](Get-Content -LiteralPath $ready -Raw))
  if ($browser.Path -ine "$local\engine\NYRO.exe" -or !$browser.MainWindowHandle) {throw 'Expected test window'}
  $tileLog = "$dir\tiles.csv"
  $capture = @{
    FilePath = "$dir\tiles.exe"
    ArgumentList = "$($browser.MainWindowHandle) $($browser.Id) ""$($browser.Path)"""
    WorkingDirectory = $profile
    WindowStyle = 'Hidden'
    RedirectStandardOutput = $tileLog
    RedirectStandardError = "$dir\tiles-err.log"
  }
  if ($CheckTitle) { $capture.ArgumentList += ' --title' }
  $probe = Start-Process @capture -PassThru
}
if (!$p.WaitForExit(90000) -or $p.ExitCode -ne 0) {throw "Probe failed. See $dir\sidebar-err.log"}
if ($CheckTiles) {
  if (!$probe.WaitForExit(6000)) {throw 'The compositor probe did not exit'}
  $probe.WaitForExit()
  if ($probe.ExitCode -ne 0) {throw "Probe failed ($($probe.ExitCode)). See $dir\tiles-err.log"}
}
$report=Get-Content -LiteralPath "$profile\sidebar.json" -Raw | ConvertFrom-Json
if ($report.profile -cne $profile -or !$report.offline -or $report.error) {throw "Invalid run. $($report.error)"}
if ($report.tests.Count -ne $Rounds * 4 -or $report.edges.Count -ne 6) {throw 'Incomplete sidebar samples'}
if ($CheckTiles) {
  $tiles = Import-Csv $tileLog
  foreach ($test in $report.tests) {
    $motion = @($tiles | Where-Object { [long]$_.ms -ge $test.begin -and [long]$_.ms -lt $test.finish })
    if ($motion.Count -lt 8) {throw "Too few compositor frames. See $tileLog"}
    $drift = foreach ($edge in 'top','bottom') {
      $bounds = $motion | ForEach-Object { [int]$_.$edge } | Measure-Object -Minimum -Maximum
      $bounds.Maximum - $bounds.Minimum
    }
    if (($motion | Where-Object lines -ne 2) -or $drift[0] -gt 1 -or (!$CheckTitle -and $drift[1] -gt 1)) {
      throw "Tile shift on $($test.side) $($test.action). See $tileLog"
    }
    if ($CheckTitle) {
      $direction = if ($test.action -eq 'open') { -1 } else { 1 }
      $distance = $direction * ([int]$motion[-1].bottom - [int]$motion[0].bottom)
      if ($distance -lt 24) {throw 'Expected a moving title. Use -Width 1120 or 1300.'}
      $peak = $reverse = $jump = $errorPeak = 0
      $dpr = $report.size[2]
      $limit = 1.5 * $report.pageHeight * $dpr
      $baseWidth = [Math]::Min([double]$motion[0].width, $limit)
      if ($baseWidth -lt 1) {throw "Missing initial page edges. See $tileLog"}
      for ($i=1; $i -lt $motion.Count; $i++) {
        $progress = $direction * ([int]$motion[$i].bottom - [int]$motion[0].bottom)
        $peak = [Math]::Max($peak,$progress)
        $reverse = [Math]::Max($reverse,($peak - $progress))
        $step = [Math]::Abs([int]$motion[$i].bottom - [int]$motion[$i-1].bottom)
        # Compare markers within the same captured frame, including after a missed refresh.
        $widthNow = [Math]::Min([double]$motion[$i].width, $limit)
        $expected = $direction * ($widthNow - $baseWidth) * 9 / 16
        $errorPeak = [Math]::Max([double]$errorPeak, [Math]::Abs($progress - $expected))
        $jump = [Math]::Max($jump,$step)
        if ($reverse -gt 3 * $dpr -or $errorPeak -gt 3 * $dpr) {
          throw "Title jump on $($test.side) $($test.action), $errorPeak px off target, $reverse px backward. See $tileLog"
        }
      }
      $test | Add-Member -NotePropertyName titleMotion -NotePropertyValue @{
        travel=$distance; maxStep=$jump; maxReverse=$reverse; maxError=$errorPeak
      }
      if ($jump -gt 12 * $dpr) {Write-Warning "Large frame step of $jump px on $($test.side) $($test.action). See $tileLog"}
    }
    $test | Add-Member -NotePropertyName tileFrames -NotePropertyValue $motion.Count
    $test | Add-Member -NotePropertyName tileDrift -NotePropertyValue $drift
  }
}
foreach ($test in $report.tests) {
  if ($test.drift -gt 1 -or $test.finalError -gt 1 -or $test.maxError -gt 1 -or !$test.resizeCount) {
    throw "Unstable viewport in $profile"
  }
  if (!$Control -and ($test.scaled -or $test.interpolated)) {throw 'Unexpected scaling of live content'}
  if (!$Control -and !$test.compensated) {throw 'No sidebar resize signal for the active tab'}
  if (!$Control -and !$test.ahead) {throw "Missing layout buffer on $($test.action)"}
  if ($Video -and ($test.videoFrames -lt 2 -or $test.centerError -gt 1)) {
    throw "Video playback stalled or did not settle in $profile"
  }
}
if ($report.scroll.Count -ne 16) {throw 'Incomplete scroll samples'}
if ($Windowed -and !($report.tests | Where-Object { $_.presented.Count -gt 1 })) {throw 'No presented frames'}
$report | Add-Member -NotePropertyName control -NotePropertyValue $Control
$report | Add-Member -NotePropertyName referenceBuild -NotePropertyValue $ReferenceBuild
$report | ConvertTo-Json -Depth 12 | Set-Content -LiteralPath $output
Write-Output "$($report.renderer), remote=$($report.remote), scroll samples=$($report.scroll.Count)"
$report.tests | Format-Table side,action,resizeCount,frames,videoFrames,scaled,maxError,drift,work,maxGap,finalError
