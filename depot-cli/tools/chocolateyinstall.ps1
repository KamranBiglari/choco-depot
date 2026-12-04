$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"
$version  = '2.103.37'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url            = "https://github.com/depot/cli/releases/download/v$version/depot_${version}_windows_386.zip"
  checksum       = 'dedd9fd2f30d5097a3b66181efc91aca2ee3e6589d3d433ac416d2bd25b42617'
  checksumType   = 'sha256'
  url64bit       = "https://github.com/depot/cli/releases/download/v$version/depot_${version}_windows_amd64.zip"
  checksum64     = 'a128107abfbbb01a6b11af1fea46f5c9b2656a25573475cb7fd77408555e3785'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
