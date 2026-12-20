@echo off
setlocal
start "InstantQuery backend" /d "%~dp0" cmd /k call "%~dp0RUN_BACKEND.bat"
start "InstantQuery analysis worker" /d "%~dp0" cmd /k call "%~dp0RUN_WORKER.bat"
start "InstantQuery frontend" /d "%~dp0" cmd /k call "%~dp0RUN_FRONTEND.bat"
echo Started backend, worker and frontend in separate windows.
