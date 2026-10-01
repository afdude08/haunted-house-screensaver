# Builds dist\HauntedHouse.scr - a single self-contained file (no .NET install required on the target PC).
# Usage:  powershell -ExecutionPolicy Bypass -File .\build.ps1
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

dotnet publish HauntedHouse.csproj -c Release -r win-x64 --self-contained true `
    -p:PublishSingleFile=true -p:IncludeNativeLibrariesForSelfExtract=true -p:EnableCompressionInSingleFile=true `
    -o dist

Copy-Item dist\HauntedHouse.exe dist\HauntedHouse.scr -Force
Remove-Item dist\HauntedHouse.exe, dist\*.pdb, dist\*.xml -ErrorAction SilentlyContinue
Write-Host "`nBuilt: $PSScriptRoot\dist\HauntedHouse.scr" -ForegroundColor Green
Write-Host "Install with:  powershell -ExecutionPolicy Bypass -File .\install.ps1"
