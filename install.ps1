# install.ps1
# Copia los comandos y el subagente de este repo a ~/.claude, que es de donde
# la APLICACION de Claude Code los lee (no usa /plugin).
#
# Uso en cada maquina, despues de un 'git clone' o 'git pull':
#   powershell -ExecutionPolicy Bypass -File .\install.ps1
#
# Luego reinicia Claude Code para que tome los cambios.

$src    = Join-Path $PSScriptRoot "plugins\feature-flow"
$cmdSrc = Join-Path $src "commands"
$agtSrc = Join-Path $src "agents"

$cmdDst = Join-Path $env:USERPROFILE ".claude\commands"
$agtDst = Join-Path $env:USERPROFILE ".claude\agents"

New-Item -ItemType Directory -Force -Path $cmdDst | Out-Null
New-Item -ItemType Directory -Force -Path $agtDst | Out-Null

$n = 0
Get-ChildItem -Path $cmdSrc -Filter *.md | ForEach-Object {
    Copy-Item $_.FullName -Destination $cmdDst -Force
    Write-Host "  comando: $($_.Name)"
    $n++
}
Get-ChildItem -Path $agtSrc -Filter *.md | ForEach-Object {
    Copy-Item $_.FullName -Destination $agtDst -Force
    Write-Host "  agente:  $($_.Name)"
    $n++
}

Write-Host ""
Write-Host "Listo. $n archivos instalados en ~/.claude. Reinicia Claude Code."
