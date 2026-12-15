$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"
$version  = '2.103.49'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url            = "https://github.com/depot/cli/releases/download/v$version/depot_${version}_windows_386.zip"
  checksum       = 'd47f3d961fcf91f8d1e6305c6d25f518efeba5a2cd7c44b635ada589891aadd5'
  checksumType   = 'sha256'
  url64bit       = "https://github.com/depot/cli/releases/download/v$version/depot_${version}_windows_amd64.zip"
  checksum64     = '12c89b73ce94c45ac322fa24d58957614ba725f779a510f10ac60ccdbc6d1743'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
