@echo off
title Urungkan Pemindahan File
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\rapikan.ps1" -Undo
echo.
pause
