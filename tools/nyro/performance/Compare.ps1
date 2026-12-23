# SPDX-License-Identifier: MPL-2.0
#Requires -Version 7.0
param(
  [Parameter(Mandatory)][ValidatePattern('^[a-z0-9]+$')][string]$Series,
  [ValidateSet(4,8,12,16)][int]$Rounds=8,
  [switch]$Settle
)
. "$PSScriptRoot\..\SourceTools.ps1"
$lab="$work\perf"
$all=@('base','pgo','thin','both')
$training=(Get-FileHash -LiteralPath "$lab\training.profdata").Hash
$extra=@(if ($Settle) {'-Settle'})
foreach ($variant in $all) {
  & pwsh -NoProfile -File "$PSScriptRoot\Stage.ps1" -Variant $variant
  if ($LASTEXITCODE) {throw "Cannot stage $variant"}
  $info=Get-Content -LiteralPath "$lab\$variant\build.json" -Raw | ConvertFrom-Json
  if ($variant -in 'pgo','both' -and $info.training -cne $training) {throw 'Expected identical training data'}
}
$orders='0132','1203','2310','3021'
for ($i=0; $i -lt $Rounds; $i++) {
  $label='{0}-{1:00}' -f $Series,($i+1)
  foreach ($index in $orders[$i%4].ToCharArray()) {
    $variant=$all[[int]::Parse($index)]
    $output="$lab\results\$label-$variant.json"
    if (Test-Path -LiteralPath $output) {
      $prior=Get-Content -LiteralPath $output -Raw | ConvertFrom-Json
      $current=Get-Content -LiteralPath "$lab\$variant\build.json" -Raw | ConvertFrom-Json
      if ($prior.metadata.probe -ne $current.probe -or $prior.metadata.xul -ne $current.xul -or
          [bool]$prior.measure.phases.PSObject.Properties['settled'] -ne [bool]$Settle) {throw 'Series changed'}
      continue
    }
    & pwsh -NoProfile -File "$PSScriptRoot\Run.ps1" -Variant $variant -Label $label @extra
    if ($LASTEXITCODE) {throw "Measurement failed in $label for $variant"}
  }
}
& node "$PSScriptRoot\report.mjs" $Series $Rounds
if ($LASTEXITCODE) {throw 'Analysis failed'}
