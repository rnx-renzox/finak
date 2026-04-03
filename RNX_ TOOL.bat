@echo off
title RNX TOOL PRO

:: Verificar si ya se ejecuta como administrador
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Solicitando permisos de administrador...
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit
)

echo.
echo ============================
echo      INICIANDO RNX TOOL
echo ============================
echo.

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0RNX_TOOL_PRO.ps1"

pause
