@echo off
cd /d "%~dp0"
where node >nul 2>nul || (echo Instale o Node.js primeiro: https://nodejs.org & pause & exit /b 1)
if not exist node_modules (
  echo Instalando na primeira vez, aguarde...
  call npm install || (pause & exit /b 1)
)
start "" "node_modules\electron\dist\electron.exe" .
