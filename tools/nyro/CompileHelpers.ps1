# SPDX-License-Identifier: MPL-2.0
#Requires -Version 7.0
param(
  [Parameter(Mandatory)][string]$Destination,
  [Parameter(Mandatory)][ValidatePattern('^\d{14}$')][string]$RuntimeID,
  [switch]$TestBuild, [switch]$TestWindow, [switch]$Isolated
)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path "$PSScriptRoot\..\..").Path
$dest = (Resolve-Path -LiteralPath $Destination).Path
$build = (Select-String -LiteralPath "$PSScriptRoot\application.ini" -Pattern '^BuildID=(\d{14})$').Matches.Groups[1].Value
$app = Join-Path $dest "browser-$build"
$null = New-Item -ItemType Directory -Force -Path $app
Push-Location $PSScriptRoot
try {
  $object = "$dest\launcher.res"
  & windres.exe -I "$root\src\nyro" -O coff launcher.rc $object
  if ($LASTEXITCODE) { throw 'Resource compiler failed' }
  $flags = @('-std=c17','-municode','-mwindows','-Os','-s','-Wall','-Wextra','-Werror','-static','-Wl,--nxcompat,--dynamicbase,--high-entropy-va')
  if ($TestBuild) { $flags += '-DNYRO_TEST' }
  if ($Isolated) { $flags += '-DNYRO_LOCAL' }
  if ($TestWindow) { $flags += '-DNYRO_WINDOW_CHECK' }
  $flags += '-DNYRO_BUILD=L"' + $build + '"'
  $flags += '-DNYRO_RUNTIME_BUILD=L"' + $runtimeID + '"'
  & gcc.exe @flags launcher.c $object -lshell32 -o "$dest\NYRO.exe"
  if ($LASTEXITCODE) { throw 'Launcher compilation failed' }
  [IO.File]::Delete($object)
} finally { Pop-Location }
if ($TestBuild -or $Isolated) {
  $null = New-Item -ItemType Directory -Path "$dest\profile" -Force
}
$defines = @()
if ($TestBuild) { $defines += '/define:NYRO_TEST' }
& "$env:WINDIR\Microsoft.NET\Framework64\v4.0.30319\csc.exe" @defines /nologo /target:winexe /platform:x64 /optimize+ /codepage:65001 /reference:System.Web.Extensions.dll /reference:System.Windows.Forms.dll "/resource:$PSScriptRoot\release-public.xml,release-public.xml" "/win32icon:$root\src\nyro\nyro.ico" "/out:$app\NYROUpdate.exe" "$PSScriptRoot\Updater.cs"
if ($LASTEXITCODE) { throw 'Update utility compilation failed' }
