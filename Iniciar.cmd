@echo off
cd /d "%~dp0"
if not exist Offline\config\fcadefbneo.ini (
 echo Execute Instalar.cmd primeiro.
 pause
 exit /b 1
)
copy /Y treino.lua Offline\treino.lua >nul || exit /b 1
cd Offline
start "" fcadefbneo.exe kof2002 -window -lua treino.lua
