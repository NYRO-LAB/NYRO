# SPDX-License-Identifier: MPL-2.0
#Requires -Version 7.0
. "$PSScriptRoot\..\SourceTools.ps1"
$lab="$work\perf"
$output="$lab\training.profdata"
if (Test-Path -LiteralPath $output) {throw 'Keep the training profile fixed across comparisons'}
$label='training-'+[guid]::NewGuid().ToString('N').Substring(0,8)
& pwsh -NoProfile -File "$PSScriptRoot\Stage.ps1" -Variant train
if ($LASTEXITCODE) {throw 'Cannot stage the instrumented build'}
& pwsh -NoProfile -File "$PSScriptRoot\Run.ps1" -Variant train -Label $label
if ($LASTEXITCODE) {throw 'Training run failed'}
$r=Get-Content -LiteralPath "$lab\results\$label-train.json" -Raw | ConvertFrom-Json
foreach($mode in 'warm','train') {
  $dir=Split-Path -Parent $r.$mode.profile
  if (Select-String -LiteralPath "$dir\$mode-err.log","$dir\$mode-out.log" -SimpleMatch 'LLVM Profile Error' -Quiet) {
    throw "Training profile error in $dir"
  }
}
$raw=@(Get-ChildItem -LiteralPath "$lab\raw-$label" -File -Filter '*.profraw')
if ($raw.Count -lt 2 -or $raw.Length -eq 0) {throw 'Missing process profiles'}
$profdata="$work\state\clang\bin\llvm-profdata.exe"
$merged="$lab\$label.profdata"
& $profdata merge -o $merged $raw.FullName
if ($LASTEXITCODE -or (Get-Item -LiteralPath $merged).Length -eq 0) {throw 'Profile merge failed'}
& $profdata show --counts $merged | Select-Object -Last 9
if ($LASTEXITCODE) {throw 'Invalid profile'}
Copy-Item -LiteralPath $merged -Destination $output
Write-Output "Merged $($raw.Count) profiles for $label"
Get-FileHash -LiteralPath $output | Select-Object -ExpandProperty Hash
