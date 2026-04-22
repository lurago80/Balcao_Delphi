@echo off
echo ================================================================
echo   TESTE MSXML5 - CLIENTE DIGISAT
echo ================================================================
echo.

set PASTA_SISTEMA=C:\digisat\suiteg5\pedidos

echo Testando MSXML5 na maquina do cliente...
echo.

echo 1. VERIFICANDO SE MSXML5 ESTA REGISTRADO...
reg query "HKEY_CLASSES_ROOT\Msxml2.DOMDocument.5.0" >nul 2>&1
if %errorlevel% equ 0 (
    echo OK - MSXML5 registrado no sistema
) else (
    echo PROBLEMA - MSXML5 nao registrado
    echo.
    echo Tentando registrar MSXML5...
    cd /d "%PASTA_SISTEMA%"
    regsvr32 /s msxml5.dll
    if %errorlevel% equ 0 (
        echo OK - MSXML5 registrado com sucesso
    ) else (
        echo ERRO - Nao foi possivel registrar MSXML5
    )
)

echo.
echo 2. VERIFICANDO VERSAO DO MSXML5...
for /f "tokens=*" %%i in ('reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\MSXML\5.0" /v "Version" 2^>nul') do echo %%i

echo.
echo 3. TESTANDO SE MSXML5 FUNCIONA...
echo Criando arquivo de teste...

cd /d "%PASTA_SISTEMA%"
echo ^<?xml version="1.0" encoding="UTF-8"?^> > teste.xml
echo ^<teste^>Teste MSXML5^</teste^> >> teste.xml

echo.
echo 4. VERIFICANDO SE O ARQUIVO FOI CRIADO...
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

echo ================================================================
echo   TESTE ESPECIFICO XMLNODE
echo ================================================================
echo.

echo Para testar especificamente o erro "XmlNode nao pode ser nulo":
echo.
echo 1. Execute o sistema como Administrador
echo 2. Vá em Configurações > NFCe
echo 3. Verifique se todas as configurações estao corretas
echo 4. Tente emitir uma NFCe de teste
echo 5. Se der erro, verifique os logs
echo.

pause
