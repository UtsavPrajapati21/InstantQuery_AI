@echo off
setlocal
cd /d "%~dp0backend"
if not exist ".venv\Scripts\python.exe" (
  echo Run SETUP_WINDOWS.bat first.
  pause
  exit /b 2
)
if not exist "validation_results" mkdir "validation_results"
set "IQ_TEST_GEMINI="
".venv\Scripts\python.exe" -m unittest discover -s tests -v > validation_results\unittest.log 2>&1
set "check_exit=%errorlevel%"
type validation_results\unittest.log
:finish
echo.
echo Exit code: %check_exit%
echo Evidence saved in backend\validation_results
pause
exit /b %check_exit%
