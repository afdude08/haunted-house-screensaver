# Installs dist\HauntedHouse.scr into System32 and opens the Screen Saver Settings dialog.
# Self-elevates (System32 needs admin). Uninstall = delete C:\Windows\System32\HauntedHouse.scr.
$scr = Join-Path $PSScriptRoot 'dist\HauntedHouse.scr'
if (-not (Test-Path $scr)) { Write-Error "Run build.ps1 first ($scr not found)."; exit 1 }

$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Start-Process powershell -Verb RunAs -ArgumentList "-ExecutionPolicy Bypass -File `"$PSCommandPath`""
    exit
}

Copy-Item $scr "$env:SystemRoot\System32\HauntedHouse.scr" -Force
Write-Host 'Installed. Opening Screen Saver Settings - pick "HauntedHouse" from the list.' -ForegroundColor Green
Start-Process control.exe -ArgumentList 'desk.cpl,,@screensaver'
