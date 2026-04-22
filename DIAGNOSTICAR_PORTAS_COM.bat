@echo off
echo ========================================
echo DIAGNOSTICO DE PORTAS COM
echo ========================================
echo.
echo Executando diagnostico...
echo.
powershell -ExecutionPolicy Bypass -File "%~dp0diagnosticar_portas_com.ps1"
pause
