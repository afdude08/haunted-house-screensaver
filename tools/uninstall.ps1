# Removes every installed copy of the screensaver (System32 and SysWOW64) and clears it if it is the active screen saver.
# Self-elevates (the Windows folders need admin).
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) { Start-Process powershell -Verb RunAs -ArgumentList "-ExecutionPolicy Bypass -File `"$PSCommandPath`""; exit }

foreach ($dir in "$env:SystemRoot\System32", "$env:SystemRoot\SysWOW64") {
    $f = Join-Path $dir 'HauntedHouse.scr'
    if (Test-Path $f) { Remove-Item $f -Force; Write-Host "Removed $f" }
}
$active = (Get-ItemProperty 'HKCU:\Control Panel\Desktop' -ErrorAction SilentlyContinue).'SCRNSAVE.EXE'
if ($active -and $active -match 'HAUNTE|HauntedHouse') { Remove-ItemProperty 'HKCU:\Control Panel\Desktop' -Name 'SCRNSAVE.EXE'; Write-Host 'Cleared the active screen saver setting.' }
Write-Host 'Done.' -ForegroundColor Green; Start-Sleep 2
