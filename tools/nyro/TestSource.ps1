# SPDX-License-Identifier: MPL-2.0
#Requires -Version 7.0
param([string]$Compiler)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$root = (Resolve-Path "$PSScriptRoot\..\..").Path
$test = Join-Path $root ('.dotbuild\check-' + [guid]::NewGuid().ToString('N'))
$build = (Select-String -LiteralPath "$PSScriptRoot\application.ini" -Pattern '^BuildID=(\d{14})$').Matches.Groups[1].Value
$version = (Select-String -LiteralPath "$PSScriptRoot\launcher.rc" -Pattern '"ProductVersion", "(\d+\.\d+\.\d+a) Preview"').Matches.Groups[1].Value
$package = "$test\dist\source\package-$build"
$dist = "$test\.dotbuild\obj\dist"
$source = "$dist\nyro"
$null = New-Item -ItemType Directory -Force -Path "$test\tools\nyro","$test\src\nyro","$test\docs","$dist\bin","$source\browser","$test\helpers"
Copy-Item -LiteralPath "$root\surfer.json" -Destination $test
Copy-Item -LiteralPath "$root\docs\privacy.md" -Destination "$test\docs"
Copy-Item -LiteralPath "$root\src\nyro\nyro.ico" -Destination "$test\src\nyro"
foreach ($item in 'NYRO.iss','PrepareSigning.ps1','launcher.rc','application.ini') {
  Copy-Item -LiteralPath "$PSScriptRoot\$item" -Destination "$test\tools\nyro"
}
& "$test\tools\nyro\PrepareSigning.ps1"
$plan = "$test\dist\source\signpath\$build"
$paths = @()
foreach ($group in 'Application','Engine','Installer') {
  $policy = [xml](Get-Content -LiteralPath "$plan\$group.xml" -Raw)
  foreach ($pe in $policy.'artifact-configuration'.'zip-file'.'pe-file') {
    if ($pe.'product-name' -cne 'NYRO' -or $pe.'product-version' -cne "$version Preview" -or
        $null -eq $pe.'authenticode-sign') { throw 'Incorrect signing restrictions' }
    $paths += $pe.path
  }
}
$expected = @('NYRO.exe',"browser-$build/NYROUpdate.exe",'engine/NYRO.exe',"NYRO-Setup-$version-win64.exe")
if (Compare-Object $expected $paths -CaseSensitive) { throw 'Unexpected signing targets' }

& "$PSScriptRoot\CompileHelpers.ps1" -Destination "$test\helpers" -RuntimeID $build
foreach ($path in $paths[0..1]) {
  $info = (Get-Item -LiteralPath "$test\helpers\$path").VersionInfo
  if ($info.ProductName -cne 'NYRO' -or $info.ProductVersion -cne "$version Preview") { throw "Wrong metadata in $path" }
}
. "$PSScriptRoot\Engine.ps1"
function Assert-Rejected([scriptblock]$action, [string]$reason) {
  try { & $action } catch {
    if ($_.Exception.Message -like "*$reason*") { return }
    throw
  }
  throw "Expected rejection for $reason"
}
Assert-Rejected { Install-NYROEngine "$test\helpers" $package $test } 'local mach package'
Assert-Rejected { Install-NYROEngine $source $package $test } 'Missing nyro.exe'
$milestone = (Get-Content "$test\surfer.json" -Raw | ConvertFrom-Json).version.version
@('[Build]', "BuildID=$build", "Milestone=$milestone") | Set-Content "$source\platform.ini"
foreach ($path in 'xul.dll','dependentlibs.list','omni.ja','browser\omni.ja','plugin-container.exe') {
  'fixture' | Set-Content -LiteralPath "$source\$path"
}
Copy-Item "$test\helpers\NYRO.exe" "$source\nyro.exe"
Copy-Item "$test\helpers\NYRO.exe" "$dist\bin\nyro.exe"
if ((Install-NYROEngine $source $package $test) -cne $build) { throw 'Unexpected build ID' }
Copy-Item "$test\helpers\*" $package -Recurse
Copy-Item "$root\LICENSE" $package
if ($Compiler) {
  & $Compiler --output=no --no-ide-signtools --quiet "/DReleaseVersion=$version" "/DBuildId=$build" "$test\tools\nyro\NYRO.iss"
  if ($LASTEXITCODE) { throw 'Installer validation failed' }
}
'fixture' | Set-Content "$package\engine\unexpected.dll"
Assert-Rejected { Install-NYROEngine $source $package $test } 'Unexpected engine file'
'broken' | Set-Content "$dist\bin\nyro.exe"
Assert-Rejected { Install-NYROEngine $source $package $test } 'executable produced by this build'
Assert-Rejected { & "$test\tools\nyro\PrepareSigning.ps1" -Stage Application } 'Engine hash mismatch'
Write-Host 'Local signing plan, helper metadata and engine integrity checks passed.'
