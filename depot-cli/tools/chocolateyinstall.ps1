$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"
$version  = '2.103.54'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url            = "https://github.com/depot/cli/releases/download/v$version/depot_${version}_windows_386.zip"
  checksum       = 'df3f015a863e1187e8be115cb8594d1ee92721d4d3c7bde62a79cb96727a58a3'
  checksumType   = 'sha256'
  url64bit       = "https://github.com/depot/cli/releases/download/v$version/depot_${version}_windows_amd64.zip"
  checksum64     = '0e649e6ddbe627226fa94fe6697a42b47951e9fed8f753812b4f8041755b2929'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
