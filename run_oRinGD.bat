@echo off
setlocal

REM Ensure we run from the project folder (where this .bat lives)
cd /d "%~dp0"

REM Activate local venv
if not exist ".venv\Scripts\activate.bat" (
  echo ERROR: venv not found at .venv\Scripts\activate.bat
  echo Create it with:  python -m venv .venv
  pause
  exit /b 1
)
call ".venv\Scripts\activate.bat"

REM Run the program
python "main.py"
set "EC=%ERRORLEVEL%"

REM Keep window open if it failed (so they can read the error)
if not "%EC%"=="0" (
  echo.
  echo main.py exited with code %EC%
  pause
)

exit /b %EC%