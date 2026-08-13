# Local package helper (Windows). Requires: .NET 9 SDK, Python 3, pip install jprm
# Output: artifacts/playback-reporting_18.0.0.0.zip

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

$version = '18.0.0.0'
$out = Join-Path $root 'artifacts'
New-Item -ItemType Directory -Force -Path $out | Out-Null

jprm plugin build $root --output $out --version $version --dotnet-framework net9.0
Get-ChildItem $out -Filter '*.zip' | ForEach-Object { $_.FullName }
