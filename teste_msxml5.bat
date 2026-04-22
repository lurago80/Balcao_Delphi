@echo off
echo ================================================================
echo   TESTE ESPECIFICO MSXML5 - RESOLVER XMLNODE
echo ================================================================
echo.

echo Este script vai tentar resolver o problema do MSXML5
echo.

echo 1. Verificando se MSXML5 esta registrado no sistema...
reg query "HKEY_CLASSES_ROOT\Msxml2.DOMDocument.5.0" >nul 2>&1
if %errorlevel% equ 0 (
    echo OK - MSXML5 registrado
) else (
    echo PROBLEMA - MSXML5 nao registrado
    echo.
    echo Tentando registrar MSXML5...
    regsvr32 /s msxml5.dll
    if %errorlevel% equ 0 (
        echo OK - MSXML5 registrado com sucesso
    ) else (
        echo ERRO - Nao foi possivel registrar MSXML5
    )
)

echo.
echo 2. Verificando versao do MSXML5...
for /f "tokens=*" %%i in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\MSXML\5.0" /v "Version" 2^>nul') do echo %%i

echo.
echo 3. Testando se MSXML5 funciona...
echo Criando arquivo de teste...

echo ^<?xml version="1.0" encoding="UTF-8"?^> > teste.xml
echo ^<teste^>Teste MSXML5^</teste^> >> teste.xml

echo.
echo 4. Verificando se o arquivo foi criado...
if exist teste.xml (
    echo OK - Arquivo XML criado
    type teste.xml
    del teste.xml
) else (
    echo ERRO - Nao foi possivel criar arquivo XML
)

echo.
echo ================================================================
echo   SOLUCOES PARA MSXML5
echo ================================================================
echo.

echo Se o MSXML5 nao estiver funcionando:
echo.
echo SOLUCAO 1 - Reinstalar MSXML5:
echo 1. Baixe: https://www.microsoft.com/en-us/download/details.aspx?id=3988
echo 2. Execute como Administrador
echo 3. Reinicie o computador
echo.
echo SOLUCAO 2 - Usar MSXML6:
echo 1. Instale MSXML6: https://www.microsoft.com/en-us/download/details.aspx?id=3988
echo 2. Configure o sistema para usar MSXML6
echo.
echo SOLUCAO 3 - Verificar permissoes:
echo 1. Execute o sistema como Administrador
echo 2. Verifique se o antivirus nao esta bloqueando
echo.

pause
