@echo off
setlocal
pushd "%~dp0backend"
if not exist ".venv\Scripts\python.exe" (
 echo Run SETUP_WINDOWS.bat first.
 pause
 exit /b 1
)
".venv\Scripts\python.exe" worker.py
set "worker_exit=%errorlevel%"
popd
pause
exit /b %worker_exit%
