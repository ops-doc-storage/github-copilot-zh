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

rem Pass the Windows system proxy to GitHub Copilot, so its API and git requests can reach GitHub.
set "PROXY_ENABLE="
set "PROXY_SERVER="
for /f "tokens=3" %%A in ('reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings" /v ProxyEnable 2^>nul ^| findstr /i "ProxyEnable"') do set "PROXY_ENABLE=%%A"
for /f "tokens=2,*" %%A in ('reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Internet Settings" /v ProxyServer 2^>nul ^| findstr /i "ProxyServer"') do set "PROXY_SERVER=%%B"
if /i "%PROXY_ENABLE%"=="0x1" if defined PROXY_SERVER (
  if not defined HTTP_PROXY set "HTTP_PROXY=http://%PROXY_SERVER%"
  if not defined HTTPS_PROXY set "HTTPS_PROXY=http://%PROXY_SERVER%"
  if not defined NO_PROXY set "NO_PROXY=localhost,127.0.0.1,::1"
)

set WEBVIEW2_ADDITIONAL_BROWSER_ARGUMENTS=--remote-debugging-port=9222 --lang=zh-CN
start "" "%APP%"
"%NODE_CMD%" "%~dp0inject.js"
echo [copilot-zh] Injector exited. The app may no longer be localized.
pause
