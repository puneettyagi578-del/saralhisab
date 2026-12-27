@echo off
setlocal
set "SARAL_DIR=%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$dir = $env:SARAL_DIR.TrimEnd('\');" ^
  "$html = Join-Path $dir 'index.html';" ^
  "$uri = [System.Uri]::new($html).AbsoluteUri;" ^
  "$ico = Join-Path $dir 'app-icon.ico';" ^
  "$desktop = [Environment]::GetFolderPath('Desktop');" ^
  "$lnk = Join-Path $desktop 'SaralHisab.lnk';" ^
  "$pf86 = [Environment]::GetEnvironmentVariable('ProgramFiles(x86)');" ^
  "$pf64 = [Environment]::GetEnvironmentVariable('ProgramFiles');" ^
  "$candidates = @();" ^
  "if ($pf86) { $candidates += (Join-Path $pf86 'Microsoft\Edge\Application\msedge.exe') };" ^
  "if ($pf64) { $candidates += (Join-Path $pf64 'Microsoft\Edge\Application\msedge.exe') };" ^
  "if ($pf64) { $candidates += (Join-Path $pf64 'Google\Chrome\Application\chrome.exe') };" ^
  "if ($pf86) { $candidates += (Join-Path $pf86 'Google\Chrome\Application\chrome.exe') };" ^
  "$target = $candidates | Where-Object { Test-Path $_ } | Select-Object -First 1;" ^
  "$ws = New-Object -ComObject WScript.Shell;" ^
  "$sc = $ws.CreateShortcut($lnk);" ^
  "if ($target) { $sc.TargetPath = $target; $sc.Arguments = '--app=\"' + $uri + '\"'; } else { $sc.TargetPath = (Join-Path $dir 'Start_SaralHisab.bat'); }" ^
  "$sc.WorkingDirectory = $dir;" ^
  "if (Test-Path $ico) { $sc.IconLocation = $ico + ',0'; }" ^
  "$sc.Description = 'SaralHisab - Simple Offline Accounting & Billing';" ^
  "$sc.Save();" ^
  "Write-Host ('Desktop shortcut created: ' + $lnk)"
pause
