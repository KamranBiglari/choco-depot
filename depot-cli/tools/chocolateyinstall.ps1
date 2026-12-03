$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"
$version  = '2.103.34'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url            = "https://github.com/depot/cli/releases/download/v$version/depot_${version}_windows_386.zip"
  checksum       = '4fd9853ad675b18e386f60734d61d72646e01dcb91cc632ee7bce517d6049b27'
  checksumType   = 'sha256'
  url64bit       = "https://github.com/depot/cli/releases/download/v$version/depot_${version}_windows_amd64.zip"
  checksum64     = '05f280cb666c47ce2686351076868333fbd45b3491899c1f4631fa6e16a61190'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
