@echo off
setlocal
where npm >nul 2>&1
if errorlevel 1 (
 echo Node.js or npm was not found. Install Node.js 22.12 or newer and reopen the terminal.
 pause
 exit /b 1
)
node -e "const [major,minor]=process.versions.node.split('.').map(Number); process.exit(major>22 || (major===22 && minor>=12) ? 0 : 1)"
if errorlevel 1 (
 echo Node.js 22.12 or newer is required.
 pause
 exit /b 1
)
pushd "%~dp0frontend"
if errorlevel 1 goto failed
if not exist "node_modules\.bin\vite.cmd" (
 echo Installing frontend dependencies in the frontend folder...
 call npm ci
 if errorlevel 1 goto install_failed
)
call npm run dev
set "frontend_exit=%errorlevel%"
popd
pause
exit /b %frontend_exit%
:install_failed
popd
:failed
echo Frontend did not start. Read the error above.
pause
exit /b 1
