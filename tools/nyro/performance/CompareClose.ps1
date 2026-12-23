# SPDX-License-Identifier: MPL-2.0
#Requires -Version 7.0
param(
  [Parameter(Mandatory)][ValidatePattern('^[a-z0-9]+$')][string]$Series,
  [ValidateSet(2,4,8)][int]$Pairs=4
)
. "$PSScriptRoot\..\SourceTools.ps1"
$index=0
$cases=for ($pair=0; $pair -lt $Pairs; $pair++) {
  if ($pair % 4 -in 0,3) { 'home-auto'; 'home-off' }
  else { 'home-off'; 'home-auto' }
}
foreach ($case in @($cases) + @('history-auto','video-auto','resume-auto')) {
  $scenario,$policy=$case.Split('-')
  $label="$Series-$index-$case"
  if (!(Test-Path -LiteralPath "$work\perf\results\$label-both.json")) {
    & pwsh -NoProfile -File "$PSScriptRoot\Run.ps1" -Variant both -Label $label -CloseTest $scenario -Policy $policy
    if ($LASTEXITCODE) {throw "Failed close test $label"}
  }
  $index++
}
& node "$PSScriptRoot\close-report.mjs" $Series
if ($LASTEXITCODE) {throw 'Failed close test analysis'}
