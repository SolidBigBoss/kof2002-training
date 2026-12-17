param([string]$Fightcade = 'D:\Fightcade2')
$ErrorActionPreference = 'Stop'
$src = Join-Path $Fightcade 'emulator\fbneo'
$dest = Join-Path $PSScriptRoot 'Offline'
if (Test-Path $dest) { throw 'Offline ja existe. Para atualizar o Lua, use Iniciar.cmd.' }
$files = @('fcadefbneo.exe','ROMs\kof2002.zip','ROMs\neogeo.zip',
 'config\games\kof2002.ini','config\games\kof2002.fs','savestates\kof2002_fbneo.fs')
foreach ($item in $files + 'config\fcadefbneo.default.ini') {
 if (!(Test-Path -LiteralPath (Join-Path $src $item))) { throw "Falta $item em $src. Abra o jogo offline pelo Fightcade uma vez e feche-o." }
}
foreach ($dir in 'config\games','ROMs','savestates') {
 New-Item -ItemType Directory -Path (Join-Path $dest $dir) -Force | Out-Null
}
foreach ($item in $files) {
 Copy-Item -LiteralPath (Join-Path $src $item) -Destination (Join-Path $dest $item)
}
Copy-Item "$src\*.dll" $dest
(Get-Content "$src\config\fcadefbneo.default.ini") -replace '^(nAudSampleRate\[.\]) .*','$1 0' |
 Set-Content "$dest\config\fcadefbneo.ini" -Encoding ASCII
Write-Host 'Pronto. Abra Iniciar.cmd para treinar.'
