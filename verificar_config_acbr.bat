@echo off
echo ================================================================
echo   VERIFICAR CONFIGURACAO ACBr - CLIENTE DIGISAT
echo ================================================================
echo.

echo Verificando configuracao do ACBr na maquina do cliente...
echo.

echo ================================================================
echo   VERIFICACOES IMPORTANTES
echo ================================================================
echo.

echo 1. VERIFICANDO CONFIGURACAO DO BANCO...
echo.
echo IMPORTANTE: Verifique no banco de dados se:
echo.
echo - TIPO_APLICATIVO = 'N' (para NFCe)
echo - AMBIENTE = 0 (Homologacao) ou 1 (Producao)
echo - UF esta configurada corretamente
echo - Certificado digital esta configurado
echo - Caminho do certificado esta correto
echo - IDTOKEN e TOKEN estao configurados
echo - XMLSIGN esta configurado (0 = msxml5, 1 = msxml6)
echo.

echo 2. VERIFICANDO CONFIGURACAO DO CERTIFICADO...
echo.
echo IMPORTANTE: Verifique se:
echo.
echo - Certificado nao esta expirado
echo - Senha do certificado esta correta
echo - Caminho do certificado esta correto
echo - Certificado esta acessivel pelo sistema
echo.

echo 3. VERIFICANDO CONFIGURACAO DO AMBIENTE...
echo.
echo IMPORTANTE: Verifique se:
echo.
echo - AMBIENTE = 0 (Homologacao) ou 1 (Producao)
echo - UF esta correta para o ambiente
echo - Tokens estao corretos para o ambiente
echo.

echo ================================================================
echo   SOLUCOES ESPECIFICAS
echo ================================================================
echo.

echo SOLUCAO 1 - VERIFICAR CONFIGURACAO DO BANCO:
echo 1. Abra o sistema
echo 2. Vá em Configurações > NFCe
echo 3. Verifique todas as configurações
echo 4. Salve as configurações
echo 5. Reinicie o sistema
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
echo 2. Vá em Configurações > NFCe
echo 3. Verifique todas as configurações
echo 4. Tente emitir uma NFCe de teste
echo 5. Se der erro, verifique os logs
echo.

pause
