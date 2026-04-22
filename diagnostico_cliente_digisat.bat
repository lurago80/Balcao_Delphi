@echo off
echo ================================================================
echo   DIAGNOSTICO CLIENTE DIGISAT - ERRO XMLNODE NFCe
echo ================================================================
echo.

echo Verificando DLLs XML na maquina do cliente DIGISAT...
echo.

set PASTA_CLIENTE=C:\digisat\suiteg5\pedidos

if not exist "%PASTA_CLIENTE%" (
    echo ERRO: Pasta do sistema nao encontrada!
    echo Procurando pasta alternativa...
    for /d %%i in (C:\*digisat* C:\*suiteg5* C:\*pedidos*) do (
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

if exist "%PASTA_CLIENTE%\libxslt-1.dll" (
    echo OK - libxslt-1.dll
) else (
    echo FALTA - libxslt-1.dll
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
echo   VERIFICACOES ESPECIFICAS DIGISAT
echo ================================================================
echo.

echo 1. VERIFICANDO ESTRUTURA DE PASTAS...
echo.
if exist "%PASTA_CLIENTE%\dados" (
    echo OK - Pasta de dados encontrada
) else (
    echo ATENCAO - Pasta de dados nao encontrada
)

if exist "%PASTA_CLIENTE%\*.exe" (
    echo OK - Executavel encontrado
    dir "%PASTA_CLIENTE%\*.exe" /b
) else (
    echo ATENCAO - Nenhum executavel encontrado
)

echo.
echo 2. VERIFICANDO CERTIFICADO DIGITAL...
echo.
if exist "%PASTA_CLIENTE%\*.pfx" (
    echo OK - Arquivo de certificado encontrado
    dir "%PASTA_CLIENTE%\*.pfx" /b
) else (
    echo ATENCAO - Nenhum certificado .pfx encontrado
    echo Verifique se o certificado esta configurado no banco de dados
)

echo.
echo 3. VERIFICANDO CONFIGURACAO DO BANCO...
echo.
echo Verifique no banco de dados (pasta dados):
echo - TIPO_APLICATIVO = 'N' (para NFCe)
echo - AMBIENTE = 0 (Homologacao) ou 1 (Producao)
echo - UF esta configurada corretamente
echo - Certificado digital esta configurado
echo - Caminho do certificado esta correto
echo.

echo ================================================================
echo   SOLUCOES ESPECIFICAS PARA DIGISAT
echo ================================================================
echo.

echo SOLUCAO 1 - COPIAR DLLs CORRETAS:
echo 1. Copie as DLLs para: C:\digisat\suiteg5\pedidos\
echo 2. Sobrescreva se ja existirem
echo 3. Reinicie o sistema
echo.

echo SOLUCAO 2 - VERIFICAR MSXML5:
echo 1. Abra o Prompt de Comando como Administrador
echo 2. Navegue para: C:\digisat\suiteg5\pedidos\
echo 3. Execute: regsvr32 msxml5.dll
echo 4. Execute: regsvr32 msxml5r.dll
echo 5. Reinicie o computador
echo.

echo SOLUCAO 3 - VERIFICAR CERTIFICADO:
echo 1. Abra o certificado digital
echo 2. Verifique se nao esta expirado
echo 3. Teste se consegue assinar um documento
echo 4. Verifique se a senha esta correta
echo 5. Verifique se o caminho no banco esta correto
echo.

echo SOLUCAO 4 - TESTAR AMBIENTE HOMOLOGACAO:
echo 1. Mude temporariamente para homologacao (AMBIENTE = 0)
echo 2. Teste se a NFCe funciona
echo 3. Se funcionar, o problema pode ser no certificado de producao
echo.

echo SOLUCAO 5 - VERIFICAR LOGS:
echo 1. Procure por arquivos .log em: C:\digisat\suiteg5\pedidos\
echo 2. Verifique se ha erros mais especificos
echo 3. Procure por "XmlNode" ou "XML" nos logs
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
