@echo off
setlocal
set "SRV=%~dp0server.ps1"
start "SaralHisab Localhost Server" powershell -NoProfile -ExecutionPolicy Bypass -File "%SRV%" -OpenBrowser
