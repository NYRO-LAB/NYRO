# SPDX-License-Identifier: MPL-2.0
#Requires -Version 7.0
param([string]$Compiler = 'ISCC.exe', [switch]$Optimized)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path "$PSScriptRoot\..\..").Path
$source = & "$PSScriptRoot\Build.ps1" -Package -Optimized:$Optimized
$build = (Select-String -Path "$PSScriptRoot\application.ini" -Pattern '^BuildID=(\d{14})$').Matches.Groups[1].Value
$version = (Get-Item "$source\NYRO.exe").VersionInfo.ProductVersion.Split(' ')[0]
if ($version -cnotmatch '^\d+\.\d+\.\d+a$' -or
    (Get-Item "$source\engine\NYRO.exe").VersionInfo.ProductVersion -ne "$version Preview" -or
    !(Test-Path -LiteralPath "$source\browser-$build\NYROUpdate.exe")) { throw 'Check application versions' }
& "$PSScriptRoot\PrepareSigning.ps1" -Stage Application -Optimized:$Optimized
& $Compiler /Qp "/DReleaseVersion=$version" "/DBuildId=$build" "$PSScriptRoot\NYRO.iss"
if ($LASTEXITCODE) { throw 'Installer compilation failed' }
$path = "$root\dist\source\installers\NYRO-Setup-$version-win64.exe"
& "$PSScriptRoot\PrepareSigning.ps1" -Stage Installer -Optimized:$Optimized
Write-Output $path
