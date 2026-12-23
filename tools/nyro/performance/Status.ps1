# SPDX-License-Identifier: MPL-2.0
#Requires -Version 7.0
param([switch]$Watch)
$ErrorActionPreference='Stop'
$root=(Resolve-Path "$PSScriptRoot\..\..\..\.dotbuild").Path
$lab="$root\perf"
function Get-ObjectNames([string]$name) {
  $dir="$root\$name"
  if (!(Test-Path -LiteralPath $dir)) {return}
  if (Get-Command rg -CommandType Application -ErrorAction SilentlyContinue) {
    Push-Location -LiteralPath $dir
    try { rg --files --hidden --no-ignore -g '*.obj' -g '!conftest*.obj' }
    finally { Pop-Location }
  } else {
    foreach ($path in [IO.Directory]::EnumerateFiles($dir,'*.obj','AllDirectories')) {
      if ([IO.Path]::GetFileName($path) -notlike 'conftest*') {[IO.Path]::GetRelativePath($dir,$path)}
    }
  }
}
$reference=[Collections.Generic.HashSet[string]]::new([string[]]@(Get-ObjectNames 'obj'),[StringComparer]::OrdinalIgnoreCase)
if (!$reference.Count) {throw 'Build the reference first'}
$names=[ordered]@{train='Training build';thin='ThinLTO';pgo='PGO';both='PGO + ThinLTO'}
do {
  $events=Get-Content -LiteralPath "$lab\sweep.log"
  $series=($events | Select-String ' Measurement ([a-z0-9]+)(?: (\d+))?$' | Select-Object -Last 1)
  $rows=foreach ($key in $names.Keys) {
    $log="$lab\$key.log"
    $done=(Test-Path -LiteralPath $log) -and (Select-String -LiteralPath $log -SimpleMatch "NYRO $key compile complete" -Quiet)
    $state='Waiting'
    $progress='-'
    if ($done) {
      $state='Done'
      $progress='100%'
    } elseif (Test-Path -LiteralPath $log) {
      $count=@(Get-ObjectNames "o-$key" | Where-Object {$reference.Contains($_)}).Count
      $progress='{0:P1} ({1}/{2})' -f ($count/$reference.Count),$count,$reference.Count
      $state=if ($events[-1] -match " Compiling $key$") {'Building'} else {'Incomplete'}
    }
    [pscustomobject]@{Phase=$names[$key];Status=$state;Objects=$progress}
  }
  if ($Watch) {Clear-Host}
  Write-Output "NYRO | $(Get-Date -Format 'HH:mm:ss') | $($events[-1])"
  $rows | Format-Table -AutoSize
  if ($series) {
    $pattern=$series.Matches[0].Groups[1].Value+'-??-*.json'
    $runs=@(Get-ChildItem -LiteralPath "$lab\results" -Filter $pattern -File).Count
    $total=if ($series.Matches[0].Groups[2].Success) {$series.Matches[0].Groups[2].Value} else {32}
    Write-Output "Measurements $runs/$total"
  }
  Write-Output 'Object counts exclude Rust compilation, linking and final verification.'
  if (!$Watch -or $events[-1] -match ' Finished | Failed | Paused ') {break}
  Start-Sleep -Seconds 30
} while ($true)
