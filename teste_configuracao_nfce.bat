@echo off
echo ================================================================
echo   TESTE DE CONFIGURACAO NFCe - DIAGNOSTICO XMLNODE
echo ================================================================
echo.

echo Este script vai verificar a configuracao do NFCe na maquina do cliente
echo.

set PASTA_SISTEMA=C:\Delphi\I9 Informatica\Balcao - G5\BalcaoNovoPedido

if not exist "%PASTA_SISTEMA%" (
    echo ERRO: Pasta do sistema nao encontrada!
    echo Procurando pasta alternativa...
    for /d %%i in (C:\*Balcao* C:\*Delphi* C:\*I9*) do (
        if exist "%%i" echo Encontrada: %%i
    )
    pause
    exit /b 1
)

echo Pasta encontrada: %PASTA_SISTEMA%
echo.

echo ================================================================
echo   VERIFICACOES ESSENCIAIS
echo ================================================================
echo.

echo 1. VERIFICANDO CERTIFICADO DIGITAL...
echo.
if exist "%PASTA_SISTEMA%\*.pfx" (
    echo OK - Arquivo de certificado encontrado
    dir "%PASTA_SISTEMA%\*.pfx" /b
) else (
    echo ATENCAO - Nenhum certificado .pfx encontrado na pasta
    echo Verifique se o certificado esta configurado corretamente
)

echo.
echo 2. VERIFICANDO CONFIGURACAO DO BANCO...
echo.
echo Verifique se no banco de dados:
echo - TIPO_APLICATIVO = 'N' (para NFCe)
echo - AMBIENTE = 0 (Homologacao) ou 1 (Producao)
echo - UF esta configurada corretamente
echo - Certificado digital esta configurado
echo.

echo 3. VERIFICANDO DLLs XML...
echo.
set CONTADOR=0
for %%f in (msxml5.dll msxml5r.dll libxml2-2.dll libxslt-1.dll) do (
    if exist "%PASTA_SISTEMA%\%%f" (
        set /a CONTADOR+=1
        echo OK - %%f
    ) else (
        echo FALTA - %%f
    )
)

if %CONTADOR% equ 4 (
    echo OK - Todas as DLLs XML essenciais estao presentes
) else (
    echo PROBLEMA - Faltam DLLs XML essenciais
)

echo.
echo ================================================================
echo   SOLUCOES ESPECIFICAS PARA XMLNODE
echo ================================================================
echo.

echo SOLUCAO 1 - VERIFICAR MSXML5:
echo 1. Abra o Prompt de Comando como Administrador
echo 2. Execute: regsvr32 msxml5.dll
echo 3. Execute: regsvr32 msxml5r.dll
echo 4. Reinicie o computador
echo.

echo SOLUCAO 2 - VERIFICAR CERTIFICADO:
echo 1. Abra o certificado digital
echo 2. Verifique se nao esta expirado
echo 3. Teste se consegue assinar um documento
echo 4. Verifique se a senha esta correta
echo.

echo SOLUCAO 3 - TESTAR AMBIENTE HOMOLOGACAO:
echo 1. Mude temporariamente para homologacao (AMBIENTE = 0)
echo 2. Teste se a NFCe funciona
echo 3. Se funcionar, o problema pode ser no certificado de producao
echo.

echo SOLUCAO 4 - VERIFICAR LOGS:
echo 1. Procure por arquivos .log na pasta do sistema
echo 2. Verifique se ha erros mais especificos
echo 3. Procure por "XmlNode" ou "XML" nos logs
echo.

echo SOLUCAO 5 - REINSTALAR MSXML5:
echo 1. Baixe: https://www.microsoft.com/en-us/download/details.aspx?id=3988
echo 2. Execute como Administrador
echo 3. Reinicie o computador
echo 4. Teste novamente
echo.

echo ================================================================
echo   TESTE RAPIDO
echo ================================================================
echo.

echo Para testar rapidamente:
echo 1. Execute o sistema como Administrador
echo 2. Tente emitir uma NFCe de teste
echo 3. Se der erro, verifique os logs
echo.

pause
