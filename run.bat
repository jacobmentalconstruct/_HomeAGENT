@echo off
setlocal

set "SCRIPT_DIR=%~dp0"

REM Initialize environment if missing
if not exist "%SCRIPT_DIR%.venv\Scripts\python.exe" (
    call "%SCRIPT_DIR%setup_env.bat"
)

REM Verify environment exists
if not exist "%SCRIPT_DIR%.venv\Scripts\python.exe" (
    echo [ERROR] Environment setup failed.
    pause
    exit /b 1
)

REM Activate environment
call "%SCRIPT_DIR%.venv\Scripts\activate.bat"

REM Configure source path
set "PYTHONPATH=%SCRIPT_DIR%src;%PYTHONPATH%"

REM Launch Mapper
python -m mapper %*

set "EXIT_CODE=%ERRORLEVEL%"
endlocal & exit /b %EXIT_CODE%