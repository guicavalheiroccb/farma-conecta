@echo off
setlocal
cd /d "%~dp0"

if not exist .venv (
  python -m venv .venv
)

call .venv\Scripts\activate
python -m pip install --quiet --disable-pip-version-check -r requirements-dev.txt

if not exist .env copy .env.example .env >nul
if "%PORT%"=="" set PORT=8000

start "" http://127.0.0.1:%PORT%
python -m uvicorn app.main:app --host 127.0.0.1 --port %PORT% --reload

pause
