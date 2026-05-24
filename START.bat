@echo off
cd /d "%~dp0"
title LeadsGenox Local Server

set "NODE=node"
where node >nul 2>&1
if %errorlevel% neq 0 (
  set "NODE=%LOCALAPPDATA%\Programs\cursor\resources\app\resources\helpers\node.exe"
)

if not exist "%NODE%" (
  if "%NODE%"=="node" set "NODE="
)
if not exist "%NODE%" (
  echo.
  echo  Could not find Node.js. Opening index.html directly...
  echo  If styles look broken, install Node or double-check the folder path.
  echo.
  start "" "%~dp0index.html"
  pause
  exit /b 0
)

echo.
echo  Starting LeadsGenox at http://127.0.0.1:5500/
echo.
start "" "http://127.0.0.1:5500/"
"%NODE%" "%~dp0server.js"
pause
