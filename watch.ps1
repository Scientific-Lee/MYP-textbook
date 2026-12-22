# Rebuilds the website every time you save a file, so you can write with the web version open.
#   .\watch.ps1        then open http://127.0.0.1:3000 in a browser; the page reloads after each save
# Stop with Ctrl+C. (This does not make the PDFs: use .\build.ps1 for those.)
$typst = (Get-Command typst -ErrorAction SilentlyContinue).Source
if (-not $typst) { throw "Typst not found. Install it with: winget install Typst.Typst" }
$root = $PSScriptRoot
$env:TYPST_FEATURES = "html,bundle"
Copy-Item "$PSScriptRoot\fonts\*.*" (New-Item -ItemType Directory -Force "$PSScriptRoot\output\site\fonts") -Force
& $typst watch --root $root --font-path (Join-Path $PSScriptRoot "fonts") -f bundle (Join-Path $PSScriptRoot "main.typ") (Join-Path $PSScriptRoot "output\site")
