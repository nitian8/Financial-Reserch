@echo off
rem Double-click to start the workbench. First run installs dependencies automatically.
cd /d "%~dp0"

if not exist .venv\Scripts\activate.bat (
  echo [first run] creating virtual environment and installing packages, please wait...
  python -m venv .venv
  if errorlevel 1 goto :err
  call .venv\Scripts\activate.bat
  python -m pip install -U pip
  pip install -r requirements.txt
  if errorlevel 1 goto :err
) else (
  call .venv\Scripts\activate.bat
)

if not exist .env (
  copy .env.example .env >nul
  echo.
  echo .env created. Fill in LLM_API_KEY and TUSHARE_TOKEN in the file that opens, save it, then run start.bat again.
  notepad .env
  pause
  exit /b
)

echo Starting... browser will open at http://localhost:8501  (close this window to stop)
streamlit run app.py
goto :eof

:err
echo.
echo Install failed. Make sure Python 3.10+ is installed and added to PATH.
pause
