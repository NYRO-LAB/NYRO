# SPDX-License-Identifier: MPL-2.0
#Requires -Version 7.0
param([switch]$Initialize, [string]$Installer)
$ErrorActionPreference = 'Stop'
$keyName = 'NYRO-LAB.NYRO.Windows.Releases.v1'
$public = Join-Path $PSScriptRoot 'release-public.xml'
if ($Initialize) {
  if ((Test-Path -LiteralPath $public) -or [Security.Cryptography.CngKey]::Exists($keyName)) {
    throw 'The release key already exists.'
  }
  $params = [Security.Cryptography.CngKeyCreationParameters]::new()
  $params.KeyUsage = [Security.Cryptography.CngKeyUsages]::Signing
  $params.ExportPolicy = [Security.Cryptography.CngExportPolicies]::AllowExport
  $params.Parameters.Add([Security.Cryptography.CngProperty]::new('Length',[BitConverter]::GetBytes([int]3072),0))
  $key = [Security.Cryptography.CngKey]::Create([Security.Cryptography.CngAlgorithm]::Rsa,$keyName,$params)
} else {
  $key = [Security.Cryptography.CngKey]::Open($keyName)
}
$rsa = [Security.Cryptography.RSACng]::new($key)
try {
  if ($Initialize) {
    $rsa.ToXmlString($false) | Set-Content -Encoding ascii -LiteralPath $public
    return
  }
  if ($rsa.ToXmlString($false) -cne (Get-Content -LiteralPath $public -Raw).Trim()) { throw 'Wrong release key' }
  $file = Get-Item -LiteralPath $Installer
  if ($file.Name -cnotmatch '^NYRO-Setup-[0-9]+\.[0-9]+\.[0-9]+a-win64\.exe$') { throw 'Unexpected installer name' }
  $hash = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
  $data = [Text.Encoding]::ASCII.GetBytes("NYRO-LAB/NYRO win64 " + $file.Name + " " + $hash)
  $signature = $rsa.SignData($data,[Security.Cryptography.HashAlgorithmName]::SHA256,[Security.Cryptography.RSASignaturePadding]::Pkcs1)
  [IO.File]::WriteAllBytes($file.FullName + '.sig',$signature)
  "$hash  $($file.Name)" | Set-Content -LiteralPath ($file.FullName + '.sha256') -Encoding ascii
} finally {
  $rsa.Dispose()
  $key.Dispose()
}
