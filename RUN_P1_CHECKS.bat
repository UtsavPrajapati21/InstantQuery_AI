@echo off
setlocal
pushd "%~dp0backend"
if not exist ".venv\Scripts\python.exe" (
 echo Run SETUP_WINDOWS.bat first.
 pause
 exit /b 2
)
if not exist validation_results mkdir validation_results
".venv\Scripts\python.exe" -m unittest discover -s tests -v > validation_results\p1-unittest.log 2>&1
set "result=%errorlevel%"
type validation_results\p1-unittest.log
if not "%result%"=="0" goto finish
".venv\Scripts\python.exe" -m validation.evaluate --output validation_results\acceptance.json
set "result=%errorlevel%"
if not "%result%"=="0" goto finish
".venv\Scripts\python.exe" -m validation.load_jobs --output validation_results\job_load.json
set "result=%errorlevel%"
:finish
popd
echo Checks finished with exit code %result%.
pause
exit /b %result%
