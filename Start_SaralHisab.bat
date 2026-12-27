@echo off
setlocal
set "SARAL_HTML=%~dp0index.html"
for /f "usebackq delims=" %%U in (`powershell -NoProfile -Command "[System.Uri]::new($env:SARAL_HTML).AbsoluteUri"`) do set "APP_URI=%%U"

set "EDGE_EXE=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if exist "%EDGE_EXE%" goto launch_edge
set "EDGE_EXE=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
if exist "%EDGE_EXE%" goto launch_edge

set "CHROME_EXE=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if exist "%CHROME_EXE%" goto launch_chrome
set "CHROME_EXE=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if exist "%CHROME_EXE%" goto launch_chrome

start "" "%SARAL_HTML%"
goto :eof

:launch_edge
start "" "%EDGE_EXE%" --app="%APP_URI%"
goto :eof

:launch_chrome
start "" "%CHROME_EXE%" --app="%APP_URI%"
goto :eof
