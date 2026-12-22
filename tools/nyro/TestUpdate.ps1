# SPDX-License-Identifier: MPL-2.0
#Requires -Version 7.0
param([Parameter(Mandatory)][string]$Installer)
$ErrorActionPreference = 'Stop'
$test = Join-Path $PSScriptRoot '..\..\dist\NYROUpdateTests.exe'
& "$env:WINDIR\Microsoft.NET\Framework64\v4.0.30319\csc.exe" /nologo /target:exe /platform:x64 /main:UpdateTests /codepage:65001 /reference:System.Web.Extensions.dll /reference:System.Windows.Forms.dll "/resource:$PSScriptRoot\release-public.xml,release-public.xml" "/out:$test" "$PSScriptRoot\Updater.cs" "$PSScriptRoot\TestUpdater.cs"
if ($LASTEXITCODE) { throw 'Updater test build failed' }
& $test $Installer
if ($LASTEXITCODE) { throw 'Updater verification failed' }
