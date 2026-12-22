# SPDX-License-Identifier: MPL-2.0
# A passive Windows comparison. Never record titles, arguments or page URLs.
param([ValidateRange(4,120)][int]$Seconds = 12)
$ErrorActionPreference = 'Stop'
function Get-BrowserSamples {
  $processes = @(Get-CimInstance Win32_Process -Filter "Name='zen.exe' OR Name='NYRO.exe'" -Property ProcessId,ParentProcessId,CommandLine,Name)
  $roots = @{}
  foreach ($p in $processes) {
    if ($p.CommandLine -and $p.CommandLine -notmatch '-contentproc|-backgroundtask') {
      if ($p.CommandLine -match '\\check-[\da-f]+\\') { continue }
      if ($p.Name -eq 'NYRO.exe' -and $p.CommandLine -notmatch '\\engine\\NYRO\.exe') { continue }
      $roots[[int]$p.ProcessId] = if ($p.Name -eq 'NYRO.exe' -or $p.CommandLine -match '\\(?:NYRO|Foxxz)\\browser[^\\]*\\application.ini') { 'NYRO' } else { 'Zen' }
    }
  }
  $metrics = @{}
  Get-CimInstance Win32_PerfRawData_PerfProc_Process -Filter "Name LIKE 'zen%' OR Name LIKE 'NYRO%'" -Property IDProcess,WorkingSetPrivate,PercentProcessorTime,Name | ForEach-Object {
    $metrics[[int]$_.IDProcess] = $_
  }
  foreach ($p in $processes) {
    $id = [int]$p.ProcessId
    $group = if ($roots.ContainsKey($id)) { $roots[$id] } else { $roots[[int]$p.ParentProcessId] }
    $m = $metrics[$id]
    if ($group -and $m) {
      $type = if ($roots.ContainsKey($id)) { 'Parent' }
        elseif ($p.CommandLine -match '\s(gpu|rdd|socket|tab|utility|gmplugin|vr)\s*$') { $Matches[1] }
        else { 'Child' }
      [pscustomobject]@{Id=$id; Browser=$group; Type=$type; Time=[double]$m.PercentProcessorTime; Memory=[double]$m.WorkingSetPrivate}
    }
  }
}
$start = @(Get-BrowserSamples)
$timer = [Diagnostics.Stopwatch]::StartNew()
Start-Sleep -Seconds $Seconds
$finish = @(Get-BrowserSamples)
$timer.Stop()
foreach ($group in 'NYRO','Zen') {
  $stats = foreach ($p in ($finish | Where-Object Browser -eq $group)) {
    $before = $start | Where-Object Id -eq $p.Id
    if ($before) {
      [pscustomobject]@{
        Type=$p.Type
        Percent=100*($p.Time-$before.Time)/1e7/$timer.Elapsed.TotalSeconds/[Environment]::ProcessorCount
        MiB=($p.Memory+$before.Memory)/2MB
      }
    }
  }
  if (!$stats) { Write-Output "$group - no matching samples"; continue }
  foreach ($kind in @('Total') + @($stats.Type | Sort-Object -Unique)) {
    $rows = if ($kind -eq 'Total') { $stats } else { $stats | Where-Object Type -eq $kind }
    [pscustomobject]@{Browser=$group;Type=$kind;Count=@($rows).Count;
      CPU=[Math]::Round(($rows | Measure-Object Percent -Sum).Sum,2);
      PrivateMiB=[Math]::Round(($rows | Measure-Object MiB -Sum).Sum,1);
      LargestProcessMiB=[Math]::Round(($rows | Measure-Object MiB -Maximum).Maximum,1)}
  }
}
