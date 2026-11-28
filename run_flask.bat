@echo off
setlocal EnableExtensions
cd /d "%~dp0"

set PY=.venv\Scripts\python.exe
if not exist "%PY%" if exist ".venv.local\Scripts\python.exe" set PY=.venv.local\Scripts\python.exe
if exist "%PY%" (
  "%PY%" -c "import flask" >nul 2>nul
  if errorlevel 1 (
    if exist ".venv.local\Scripts\python.exe" set PY=.venv.local\Scripts\python.exe
  )
)

echo Starting Smart Campus Placement System (Flask)...
echo URL: http://127.0.0.1:5000
timeout /t 2 /nobreak >nul
start "" "http://127.0.0.1:5000"
"%PY%" app.py
