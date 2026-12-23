# SPDX-License-Identifier: MPL-2.0
#Requires -Version 7.0
param([ValidateRange(1,16)][int]$Jobs=10,[ValidatePattern('^[a-z0-9]+$')][string]$Series='win14')
. "$PSScriptRoot\..\SourceTools.ps1"
$lab="$work\perf"
$null=New-Item -ItemType Directory -Force -Path $lab
$lock=[IO.File]::Open("$lab\sweep.lock",'OpenOrCreate','ReadWrite','None')
function Write-LabStatus([string]$step) {
  "$(Get-Date -Format s) $step" | Add-Content -LiteralPath "$lab\sweep.log"
}
try {
  Set-Location -LiteralPath $root
  foreach($v in 'train','thin','pgo','both') {
    $log="$lab\$v.log"
    if (!(Test-Path -LiteralPath $log) -or !(Select-String -LiteralPath $log -SimpleMatch "NYRO $v compile complete" -Quiet)) {
      Write-LabStatus "Compiling $v"
      & pwsh -NoProfile -File "$PSScriptRoot\Compile.ps1" -Variant $v -Jobs $Jobs *>> $log
      if ($LASTEXITCODE) {throw "Build failed, see $log"}
      Write-LabStatus "Compiled $v"
    }
    if ($v -eq 'train' -and !(Test-Path -LiteralPath "$lab\training.profdata")) {
      Write-LabStatus 'Training'
      & pwsh -NoProfile -File "$PSScriptRoot\Train.ps1" *>> "$lab\training.log"
      if ($LASTEXITCODE) {throw 'Training failed'}
      Write-LabStatus 'Training profile ready'
    }
  }
  Write-LabStatus "Measurement $Series"
  Start-Sleep -Seconds 30
  & pwsh -NoProfile -File "$PSScriptRoot\Compare.ps1" -Series $Series -Rounds 8 *>> "$lab\compare.log"
  if ($LASTEXITCODE) {throw 'Comparison failed'}
  Write-LabStatus "Finished $Series"
} catch {
  Write-LabStatus "Failed $_"
  throw
} finally {
  $lock.Dispose()
}
