@echo off
cd /d "%~dp0"
title Talker Box - dev

if not exist "venv\Scripts\python.exe" (
    echo [ERROR] venv not found: venv\Scripts\python.exe
    echo Run install_dev.bat first.
    pause
    exit /b 1
)
if not exist "src\main.py" (
    echo [ERROR] src\main.py not found
    pause
    exit /b 1
)

set "TALKER_DEBUG_CARET=1"
start "Talker Box dev" "venv\Scripts\python.exe" "src\main.py"
exit /b 0
