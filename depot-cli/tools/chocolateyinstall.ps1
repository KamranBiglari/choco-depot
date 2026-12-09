$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"
$version  = '2.103.41'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url            = "https://github.com/depot/cli/releases/download/v$version/depot_${version}_windows_386.zip"
  checksum       = '48cd411772fe61a4a756550a392aa4714779ed8f4f1a9fb284222ec87349f0bd'
  checksumType   = 'sha256'
  url64bit       = "https://github.com/depot/cli/releases/download/v$version/depot_${version}_windows_amd64.zip"
  checksum64     = '2847cd8c9f21bc53056d7995b489c0ac215ff2ad1ec0adbdcc9f589d72689ebd'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
