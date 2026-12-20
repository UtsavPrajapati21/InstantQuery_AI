@echo off
setlocal
cd /d "%~dp0backend"
if not exist ".venv\Scripts\python.exe" (
  echo Run SETUP_WINDOWS.bat first.
  pause
  exit /b 2
)
if not exist "validation_results" mkdir "validation_results"
echo Running 18 live Gemini cases. This consumes API quota and uses isolated sample data.
".venv\Scripts\python.exe" -m validation.accuracy --output validation_results\gemini_accuracy.json
set "check_exit=%errorlevel%"
:finish
echo.
echo Exit code: %check_exit%
echo Evidence saved in backend\validation_results
pause
exit /b %check_exit%
