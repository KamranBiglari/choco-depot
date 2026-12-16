$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"
$version  = '2.103.53'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url            = "https://github.com/depot/cli/releases/download/v$version/depot_${version}_windows_386.zip"
  checksum       = '89d2ae22fe18b52cfcbece7b505b021a71936b8fce4652300b11ed39e1f0bc09'
  checksumType   = 'sha256'
  url64bit       = "https://github.com/depot/cli/releases/download/v$version/depot_${version}_windows_amd64.zip"
  checksum64     = '7088758397c2aedf7eba04f67c030447d8e11a3d8b79cf1fe2348e681bf87833'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
