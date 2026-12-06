# Bible Quiz para Linux 1.0: copia o icone do site (ui\imagens\icone.png, 256 px) para linux\bible-quiz.png
# (janela e menu do Linux).
# Uso (na raiz do repositorio): powershell -ExecutionPolicy Bypass -File ferramentas\gerar-icones.ps1
$app = Split-Path -Parent $PSScriptRoot  # raiz deste repositorio
$origem = Join-Path $app 'ui\imagens\icone.png'
# Linux: 256 px para a janela e o menu (.desktop)
$destPng = Join-Path $app 'linux\bible-quiz.png'
Copy-Item $origem $destPng -Force
"$destPng"
