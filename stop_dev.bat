@echo off
cd /d "%~dp0"
title Talker Box - dev (stop)

powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-CimInstance Win32_Process | Where-Object { $_.Name -like 'python*' -and $_.CommandLine -like '*src\main.py*' } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }"
echo dev stopped.
ping -n 2 127.0.0.1 >nul
exit /b 0
