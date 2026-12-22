# SPDX-License-Identifier: MPL-2.0
#Requires -Version 7.0
param([string]$Compiler = 'ISCC.exe', [switch]$Sign)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path "$PSScriptRoot\..\..").Path
$source = & "$PSScriptRoot\Build.ps1" -Package
$build = (Select-String -Path "$PSScriptRoot\application.ini" -Pattern '^BuildID=(\d{14})$').Matches.Groups[1].Value
$version = (Get-Item "$source\NYRO.exe").VersionInfo.ProductVersion.Split(' ')[0]
if ($version -cnotmatch '^\d+\.\d+\.\d+a$' -or
    (Get-Item "$source\engine\NYRO.exe").VersionInfo.ProductVersion -ne "$version Preview" -or
    !(Test-Path -LiteralPath "$source\browser-$build\NYROUpdate.exe")) { throw 'Check application versions' }
& $Compiler /Qp "/DReleaseVersion=$version" "/DBuildId=$build" "$PSScriptRoot\NYRO.iss"
if ($LASTEXITCODE) { throw 'Installer compilation failed' }
$path = "$root\dist\releases\NYRO-Setup-$version-win64.exe"
if ($Sign) {
  & "$PSScriptRoot\Signing.ps1" -Installer $path
  & "$PSScriptRoot\TestUpdate.ps1" -Installer $path
}
Write-Output $path
