@echo off
setlocal
where npm >nul 2>&1
if errorlevel 1 (
 echo Install Node.js 22.12 or newer and reopen the terminal.
 pause
 exit /b 1
)
call "%~dp0INIT_P0_WINDOWS.bat"
if errorlevel 1 goto failed
pushd "%~dp0frontend"
if errorlevel 1 goto failed
call npm ci
set "setup_exit=%errorlevel%"
popd
if not "%setup_exit%"=="0" goto failed
echo Setup complete. Run START_LOCAL.bat to start backend, worker and frontend.
pause
exit /b 0
:failed
echo Setup did not complete. Read the error above.
pause
exit /b 1
