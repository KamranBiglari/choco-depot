$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"
$version  = '2.103.40'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url            = "https://github.com/depot/cli/releases/download/v$version/depot_${version}_windows_386.zip"
  checksum       = 'fc933d1a7d97ac594f0341547f23d21adb9f55edf5dd3c8fc583e21216cdd61e'
  checksumType   = 'sha256'
  url64bit       = "https://github.com/depot/cli/releases/download/v$version/depot_${version}_windows_amd64.zip"
  checksum64     = '808cd2cc8b1ee906c571980f8179b1563e62b1225e8388d358e796382091f8d7'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
