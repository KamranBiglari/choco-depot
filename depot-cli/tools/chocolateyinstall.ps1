$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"
$version  = '2.103.44'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url            = "https://github.com/depot/cli/releases/download/v$version/depot_${version}_windows_386.zip"
  checksum       = 'a718179abd019847539891eaf60be19332d7c2376455c5510eb53575fe9142ea'
  checksumType   = 'sha256'
  url64bit       = "https://github.com/depot/cli/releases/download/v$version/depot_${version}_windows_amd64.zip"
  checksum64     = '02b3783e0e7afec1514a1f3fe13845c98140e3f9b28892bda9197018da6dbc12'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
