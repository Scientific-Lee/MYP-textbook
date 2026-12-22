# Build the book from main.typ into output\: the website (output\site), the PDF and the answers PDF.
#   .\build.ps1
# (GitHub builds the website by itself after each push: see .github\workflows\pages.yml.)
$typst = (Get-Command typst -ErrorAction SilentlyContinue).Source
if (-not $typst) {
  # no Typst on PATH: use the compiler inside the VS Code Tinymist extension
  $typst = Get-ChildItem "$HOME\.vscode\extensions\myriad-dreamin.tinymist-*\out\tinymist.exe" |
    Sort-Object LastWriteTime | Select-Object -Last 1 -ExpandProperty FullName
}
if (-not $typst) { throw "Neither typst nor the Tinymist extension was found." }

$src   = Join-Path $PSScriptRoot "main.typ"
$root  = $PSScriptRoot                             # the folder builds on its own (ws.typ is copied in)
$fonts = Join-Path $PSScriptRoot "fonts"
$out   = Join-Path $PSScriptRoot "output"
New-Item -ItemType Directory -Force $out | Out-Null
$env:TYPST_FEATURES = "html,bundle"

& $typst compile --root $root --font-path $fonts -f bundle $src "$out\site"
Copy-Item "$PSScriptRoot\fonts\*.*" "$out\site\fonts" -Force    # web font, see web.css
& $typst compile --root $root --font-path $fonts -f pdf $src "$out\textbook.pdf"
& $typst compile --root $root --font-path $fonts -f pdf --input version=answers $src "$out\textbook (answers).pdf"
