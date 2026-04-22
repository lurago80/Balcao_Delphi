@echo off
echo ================================================================
echo   VERIFICAR LOGS DETALHADOS - ERRO XMLNODE
echo ================================================================
echo.

set PASTA_SISTEMA=C:\digisat\suiteg5\pedidos

echo Procurando arquivos de log na pasta do sistema...
echo.

if not exist "%PASTA_SISTEMA%" (
    echo ERRO: Pasta do sistema nao encontrada!
    pause
    exit /b 1
)

echo Pasta encontrada: %PASTA_SISTEMA%
echo.

echo ================================================================
echo   PROCURANDO ARQUIVOS DE LOG
echo ================================================================
echo.

echo 1. ARQUIVOS .LOG:
dir "%PASTA_SISTEMA%\*.log" /b 2>nul
if %errorlevel% equ 0 (
    echo.
    echo Arquivos de log encontrados!
    echo.
    echo Verificando conteudo dos logs...
    echo.
    for %%f in ("%PASTA_SISTEMA%\*.log") do (
        echo ========================================
        echo Arquivo: %%f
        echo ========================================
        type "%%f" | findstr /i "xmlnode xml error erro nfe acbr" 2>nul
        echo.
    )
) else (
    echo Nenhum arquivo .log encontrado
)

echo.
echo 2. ARQUIVOS .TXT:
dir "%PASTA_SISTEMA%\*.txt" /b 2>nul
if %errorlevel% equ 0 (
    echo.
    echo Arquivos .txt encontrados!
    echo.
    for %%f in ("%PASTA_SISTEMA%\*.txt") do (
        echo ========================================
        echo Arquivo: %%f
        echo ========================================
        type "%%f" | findstr /i "xmlnode xml error erro nfe acbr" 2>nul
        echo.
    )
) else (
    echo Nenhum arquivo .txt encontrado
)

echo.
echo 3. ARQUIVOS .ERR:
dir "%PASTA_SISTEMA%\*.err" /b 2>nul
if %errorlevel% equ 0 (
    echo.
    echo Arquivos .err encontrados!
    echo.
    for %%f in ("%PASTA_SISTEMA%\*.err") do (
        echo ========================================
        echo Arquivo: %%f
        echo ========================================
        type "%%f" | findstr /i "xmlnode xml error erro nfe acbr" 2>nul
        echo.
    )
) else (
    echo Nenhum arquivo .err encontrado
)

echo.
echo ================================================================
echo   VERIFICANDO LOGS DO WINDOWS
echo ================================================================
echo.

echo Verificando Event Viewer para erros relacionados...
echo.

echo 1. ERROS DE APLICACAO:
wevtutil qe Application /c:10 /rd:true /f:text | findstr /i "xmlnode xml error erro nfe acbr" 2>nul

echo.
echo 2. ERROS DO SISTEMA:
wevtutil qe System /c:10 /rd:true /f:text | findstr /i "xmlnode xml error erro nfe acbr" 2>nul

echo.
echo ================================================================
echo   INSTRUCOES
echo ================================================================
echo.

echo Se encontrou erros nos logs:
echo 1. Anote a mensagem de erro exata
echo 2. Anote o arquivo onde o erro apareceu
echo 3. Anote a data e hora do erro
echo 4. Entre em contato com o suporte
echo.

echo Se nao encontrou erros nos logs:
echo 1. O problema pode estar no codigo
echo 2. O problema pode estar na versao do ACBr
echo 3. O problema pode estar na inicializacao do ACBr
echo.

pause
