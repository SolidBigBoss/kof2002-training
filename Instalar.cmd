@echo off
cd /d "%~dp0"
set "fc=D:\Fightcade2"
if not exist "%fc%\emulator\fbneo\fcadefbneo.exe" set /p "fc=Pasta do Fightcade sem aspas: "
powershell.exe -NoProfile -ExecutionPolicy Bypass -File instalar.ps1 -Fightcade "%fc%"
pause
