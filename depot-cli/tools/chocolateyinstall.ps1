$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"
$version  = '2.103.48'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url            = "https://github.com/depot/cli/releases/download/v$version/depot_${version}_windows_386.zip"
  checksum       = '65a2fe3f7d69efdcb5fd6ed0150490316c8bc15c60daddf447db24c5c745595b'
  checksumType   = 'sha256'
  url64bit       = "https://github.com/depot/cli/releases/download/v$version/depot_${version}_windows_amd64.zip"
  checksum64     = 'dc8f30a934a35e4e1fad3ab2dadb62f30a4be05c81de2579660117f51e7f0e50'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
