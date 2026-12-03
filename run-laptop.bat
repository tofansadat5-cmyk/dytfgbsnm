@echo off
setlocal
cd /d "%~dp0"
where py >nul 2>nul
if not errorlevel 1 goto use_py
where python >nul 2>nul
if not errorlevel 1 goto use_python
echo Python 3 was not found. Install Python 3, then run this file again.
pause
exit /b 1

:use_py
start "" /b py -m http.server 8000 --bind 127.0.0.1
goto open_page

:use_python
start "" /b python -m http.server 8000 --bind 127.0.0.1

:open_page
timeout /t 2 /nobreak >nul
start "" http://127.0.0.1:8000/
echo Close this window to stop the local server.
pause
