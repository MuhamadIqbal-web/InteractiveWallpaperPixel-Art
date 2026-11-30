@echo off
title Update Kalender
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\pasang.ps1" -Refresh
echo.
pause
