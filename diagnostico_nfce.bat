@echo off
echo ================================================================
echo   DIAGNOSTICO AVANCADO - ERRO XMLNODE NFCe
echo ================================================================
echo.

echo Verificando DLLs XML na maquina do cliente...
echo.

set PASTA_CLIENTE=C:\Delphi\I9 Informatica\Balcao - G5\BalcaoNovoPedido

if not exist "%PASTA_CLIENTE%" (
    echo ERRO: Pasta do sistema nao encontrada!
    echo Procurando pasta alternativa...
    for /d %%i in (C:\*Balcao* C:\*Delphi* C:\*I9*) do (
        if exist "%%i" echo Encontrada: %%i
    )
    pause
    exit /b 1
)

echo Pasta encontrada: %PASTA_CLIENTE%
echo.

echo Verificando DLLs XML essenciais:
echo.

if exist "%PASTA_CLIENTE%\msxml5.dll" (
    echo OK - msxml5.dll
) else (
    echo FALTA - msxml5.dll
)

if exist "%PASTA_CLIENTE%\msxml5r.dll" (
    echo OK - msxml5r.dll
) else (
    echo FALTA - msxml5r.dll
)

if exist "%PASTA_CLIENTE%\libxml2-2.dll" (
    echo OK - libxml2-2.dll
) else (
    echo FALTA - libxml2-2.dll
)

echo.
echo Verificando versoes das DLLs:
echo.

for %%f in (msxml5.dll libxml2-2.dll) do (
    if exist "%PASTA_CLIENTE%\%%f" (
        echo %%f:
        dir "%PASTA_CLIENTE%\%%f" | findstr "%%f"
    )
)

echo.
echo ================================================================
echo   TESTE DE CONFIGURACAO NFCe
echo ================================================================
echo.

echo Verificando se o sistema esta configurado para NFCe...
echo.

echo 1. Verifique se o TIPO_APLICATIVO esta como 'N' (NFCe)
echo 2. Verifique se o certificado digital esta instalado
echo 3. Verifique se a UF esta configurada corretamente
echo 4. Verifique se o ambiente esta como '1' (Producao) ou '0' (Homologacao)
echo.

echo ================================================================
echo   SOLUCOES ALTERNATIVAS
echo ================================================================
echo.

echo Se o erro persiste, tente:
echo.
echo 1. REINSTALAR MSXML5:
echo    - Baixe: https://www.microsoft.com/en-us/download/details.aspx?id=3988
echo    - Instale na maquina do cliente
echo.
echo 2. VERIFICAR CERTIFICADO:
echo    - Abra o Certificado Digital
echo    - Verifique se nao esta expirado
echo    - Teste se consegue assinar
echo.
echo 3. TESTAR COM AMBIENTE HOMOLOGACAO:
echo    - Mude temporariamente para homologacao
echo    - Teste se funciona
echo.
echo 4. VERIFICAR LOGS:
echo    - Procure por arquivos .log na pasta do sistema
echo    - Verifique se ha erros mais especificos
echo.

pause
