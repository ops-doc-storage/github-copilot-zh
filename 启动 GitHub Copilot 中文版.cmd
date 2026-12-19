@echo off
chcp 65001 >nul
title GitHub Copilot ZH Launcher
echo [copilot-zh] Starting GitHub Copilot with Chinese localization...

set "APP=%~dp0..\github.exe"
if not exist "%APP%" set "APP=%LOCALAPPDATA%\Programs\GitHub Copilot\github.exe"
if not exist "%APP%" (
  echo [copilot-zh] ERROR: github.exe not found.
  echo [copilot-zh] Expected: %LOCALAPPDATA%\Programs\GitHub Copilot\github.exe
  pause
  exit /b 1
)

set "NODE_CMD="
where node >nul 2>nul && set "NODE_CMD=node"
if not defined NODE_CMD (
  if exist "%USERPROFILE%\.dsh\dsh-runtimes\dsh-primary-runtime\dependencies\node\bin\node.exe" set "NODE_CMD=%USERPROFILE%\.dsh\dsh-runtimes\dsh-primary-runtime\dependencies\node\bin\node.exe"
)
if not defined NODE_CMD (
  echo [copilot-zh] ERROR: Node.js not found.
  echo [copilot-zh] Please install Node.js: https://nodejs.org
  pause
  exit /b 1
)

set WEBVIEW2_ADDITIONAL_BROWSER_ARGUMENTS=--remote-debugging-port=9222 --lang=zh-CN
start "" "%APP%"
"%NODE_CMD%" "%~dp0inject.js"
echo [copilot-zh] Injector exited. The app may no longer be localized.
pause
