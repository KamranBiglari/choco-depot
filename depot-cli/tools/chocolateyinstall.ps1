$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"
$version  = '2.103.55'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url            = "https://github.com/depot/cli/releases/download/v$version/depot_${version}_windows_386.zip"
  checksum       = '5d61fbfdd2dd4cdc41dd1e24f5970f585c32b1a3087ac1052149ea6d9b418d84'
  checksumType   = 'sha256'
  url64bit       = "https://github.com/depot/cli/releases/download/v$version/depot_${version}_windows_amd64.zip"
  checksum64     = 'c2131268036fc4e0761a40d9f6b82a70574f9e33a427277be8677fe5b4de9f73'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
