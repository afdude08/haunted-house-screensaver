# bake.ps1 - re-renders the static scenery layers into wwwroot\baked\ (house.webp, fg.webp, baked.js).
# Run this whenever js\scenery.js changes the house, yard, trees or rocks, then run build.ps1.
# Needs Google Chrome, Python 3 with Pillow (pip install pillow), and nothing else.
$ErrorActionPreference = 'Continue'
$root = Split-Path -Parent $PSScriptRoot
$chrome = "$env:ProgramFiles\Google\Chrome\Application\chrome.exe"
if (-not (Test-Path $chrome)) { throw "Chrome not found at $chrome" }
$port = 8199
$server = Start-Process python -ArgumentList "-m", "http.server", $port, "--directory", $root -PassThru -WindowStyle Hidden
Start-Sleep 2
try {
  $tmp = Join-Path $env:TEMP 'hh_bake'; New-Item -ItemType Directory -Force $tmp | Out-Null
  foreach ($layer in 'house', 'fg', 'moon', 'clouds') {
    $png = Join-Path $tmp "$layer.png"
    & $chrome --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=1 --default-background-color=00000000 `
      --window-size=3866,2260 --virtual-time-budget=60000 --run-all-compositor-stages-before-draw "--screenshot=$png" "http://localhost:$port/tools/bake.html?layer=$layer" 2>$null
  }
  $title = & $chrome --headless=new --disable-gpu --window-size=3866,2260 --virtual-time-budget=60000 --dump-dom "http://localhost:$port/tools/bake.html?layer=fg" 2>$null | Select-String '<title>baked (.*)</title>'
  $perch = $title.Matches[0].Groups[1].Value
  $out = Join-Path $root 'wwwroot\baked'; New-Item -ItemType Directory -Force $out | Out-Null
  python (Join-Path $PSScriptRoot 'bake_convert.py') $tmp $out
  "// baked.js - written by tools/bake.ps1. perch = where the owl sits (found while drawing the right-hand tree).`n(function () { window.HH = window.HH || {}; HH.baked = { perch: $perch }; })();" | Set-Content (Join-Path $out 'baked.js') -Encoding UTF8
  Write-Host "Baked layers written to $out"
} finally { Stop-Process -Id $server.Id -Force -ErrorAction SilentlyContinue }
