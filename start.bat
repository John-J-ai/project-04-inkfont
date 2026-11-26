@echo off
cd /d "%~dp0"
where python >nul 2>nul
if %errorlevel%==0 (
  start /b python -m http.server 8080
) else (
  start /b py -m http.server 8080
)
timeout /t 2 >nul
start "" msedge http://localhost:8080/index.html
echo Server running at http://localhost:8080/index.html
pause
