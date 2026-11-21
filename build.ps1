# Builds dist\Mystery.scr - ONE file containing the original Mystery.scr + its three DLLs.
# Usage:  powershell -ExecutionPolicy Bypass -File .\build.ps1
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

dotnet publish MysteryPacked.csproj -c Release -r win-x64 --self-contained true `
    -p:PublishSingleFile=true -p:PublishTrimmed=true -p:EnableCompressionInSingleFile=true `
    -p:IncludeNativeLibrariesForSelfExtract=true -o dist

Copy-Item dist\MysteryPacked.exe dist\Mystery.scr -Force
Remove-Item dist\MysteryPacked.exe, dist\*.pdb -ErrorAction SilentlyContinue
Write-Host "`nBuilt: $PSScriptRoot\dist\Mystery.scr" -ForegroundColor Green
