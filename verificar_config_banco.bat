@echo off
echo ================================================================
echo   VERIFICAR CONFIGURACAO DO BANCO - CLIENTE DIGISAT
echo ================================================================
echo.

set PASTA_SISTEMA=C:\digisat\suiteg5\pedidos
set PASTA_DADOS=C:\digisat\suiteg5\pedidos\dados

echo Verificando configuracao do banco de dados...
echo.

if not exist "%PASTA_DADOS%" (
    echo ERRO: Pasta de dados nao encontrada!
    echo Procurando pasta alternativa...
    for /d %%i in (C:\*digisat* C:\*suiteg5* C:\*dados*) do (
        if exist "%%i" echo Encontrada: %%i
    )
    pause
    exit /b 1
)

echo Pasta de dados encontrada: %PASTA_DADOS%
echo.

echo ================================================================
echo   VERIFICACOES IMPORTANTES
echo ================================================================
echo.

echo 1. VERIFICANDO ARQUIVOS DO BANCO...
echo.
if exist "%PASTA_DADOS%\*.fdb" (
    echo OK - Arquivos do Firebird encontrados
    dir "%PASTA_DADOS%\*.fdb" /b
) else (
    echo ATENCAO - Nenhum arquivo .fdb encontrado
)

echo.
echo 2. VERIFICANDO CONFIGURACAO DO SISTEMA...
echo.
echo IMPORTANTE: Verifique no banco de dados se:
echo.
echo - TIPO_APLICATIVO = 'N' (para NFCe)
echo - AMBIENTE = 0 (Homologacao) ou 1 (Producao)
echo - UF esta configurada corretamente
echo - Certificado digital esta configurado
echo - Caminho do certificado esta correto
echo - IDTOKEN e TOKEN estao configurados
echo.

echo 3. VERIFICANDO LOGS DO SISTEMA...
echo.
if exist "%PASTA_SISTEMA%\*.log" (
    echo OK - Arquivos de log encontrados
    dir "%PASTA_SISTEMA%\*.log" /b
    echo.
    echo Verifique os logs para erros mais especificos
) else (
    echo ATENCAO - Nenhum arquivo de log encontrado
)

echo.
echo ================================================================
echo   SOLUCOES ESPECIFICAS
echo ================================================================
echo.

echo SOLUCAO 1 - VERIFICAR CONFIGURACAO DO BANCO:
echo 1. Abra o sistema
echo 2. Vá em Configurações > NFCe
echo 3. Verifique se:
echo    - TIPO_APLICATIVO = 'N'
echo    - AMBIENTE = 0 (Homologacao) ou 1 (Producao)
echo    - UF esta correta
echo    - Certificado esta configurado
echo    - Caminho do certificado esta correto
echo.

echo SOLUCAO 2 - TESTAR COM HOMOLOGACAO:
echo 1. Mude temporariamente para homologacao (AMBIENTE = 0)
echo 2. Teste se a NFCe funciona
echo 3. Se funcionar, o problema pode ser no certificado de producao
echo.

echo SOLUCAO 3 - VERIFICAR TOKENS:
echo 1. Verifique se IDTOKEN e TOKEN estao configurados
echo 2. Teste se os tokens estao validos
echo 3. Se necessario, gere novos tokens
echo.

echo SOLUCAO 4 - VERIFICAR MSXML5:
echo 1. Abra o Prompt de Comando como Administrador
echo 2. Navegue para: C:\digisat\suiteg5\pedidos\
echo 3. Execute: regsvr32 msxml5.dll
echo 4. Execute: regsvr32 msxml5r.dll
echo 5. Reinicie o computador
echo.

echo ================================================================
echo   TESTE RAPIDO
echo ================================================================
echo.

echo Para testar rapidamente:
echo 1. Execute o sistema como Administrador
echo 2. Vá em Configurações > NFCe
echo 3. Verifique todas as configurações
echo 4. Tente emitir uma NFCe de teste
echo 5. Se der erro, verifique os logs
echo.

pause
