@echo off
setlocal
pushd "%~dp0backend"
if errorlevel 1 exit /b 1
if not exist ".venv\Scripts\python.exe" (
 py -3.12 -m venv .venv
 if errorlevel 1 goto failed
)
".venv\Scripts\python.exe" -m pip install -r requirements-dev.txt
if errorlevel 1 goto failed
if not exist .env (
 ".venv\Scripts\python.exe" manage.py init
 if errorlevel 1 goto failed
)
".venv\Scripts\python.exe" -c "from dotenv import load_dotenv; load_dotenv(); from app.security.core import control; import sys; ctx=control(); c=ctx.__enter__(); found=c.execute('SELECT 1 FROM users WHERE role=? AND enabled=1',('admin',)).fetchone(); ctx.__exit__(None,None,None); sys.exit(0 if found else 1)"
if errorlevel 1 (
 ".venv\Scripts\python.exe" manage.py add-admin
 if errorlevel 1 goto failed
) else (
 echo Existing administrator and configuration preserved.
)
popd
exit /b 0
:failed
popd
exit /b 1
