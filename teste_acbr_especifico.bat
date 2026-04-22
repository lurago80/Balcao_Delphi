@echo off
echo ================================================================
echo   TESTE ESPECIFICO ACBr - ERRO XMLNODE
echo ================================================================
echo.

echo Investigando causas especificas do erro XmlNode...
echo.

echo ================================================================
echo   VERIFICACOES AVANCADAS
echo ================================================================
echo.

echo 1. VERIFICANDO VERSAO DO ACBr...
echo.
echo IMPORTANTE: O erro "XmlNode nao pode ser nulo" pode ser causado por:
echo - Versao incompativel do ACBr
echo - Configuracao incorreta do XMLSIGN
echo - Problema na inicializacao do componente
echo.

echo 2. VERIFICANDO CONFIGURACAO XMLSIGN...
echo.
echo IMPORTANTE: Verifique no banco de dados se:
echo - XMLSIGN = 0 (para msxml5)
echo - XMLSIGN = 1 (para msxml6)
echo - XMLSIGN = 2 (para libxml2)
echo.

echo 3. VERIFICANDO INICIALIZACAO DO ACBr...
echo.
echo IMPORTANTE: O ACBr pode nao estar sendo inicializado corretamente
echo - Verifique se o componente esta sendo criado
echo - Verifique se as configuracoes estao sendo aplicadas
echo - Verifique se o certificado esta sendo carregado
echo.

echo ================================================================
echo   SOLUCOES ESPECIFICAS
echo ================================================================
echo.

echo SOLUCAO 1 - ALTERAR XMLSIGN:
echo 1. Abra o sistema
echo 2. Vá em Configurações > NFCe
echo 3. Mude XMLSIGN para:
echo    - 0 (msxml5) - se estiver em 1 ou 2
echo    - 1 (msxml6) - se estiver em 0 ou 2
echo    - 2 (libxml2) - se estiver em 0 ou 1
echo 4. Salve e teste
echo.

echo SOLUCAO 2 - VERIFICAR INICIALIZACAO:
echo 1. Verifique se o ACBr esta sendo inicializado
echo 2. Verifique se as configuracoes estao sendo aplicadas
echo 3. Verifique se o certificado esta sendo carregado
echo.

echo SOLUCAO 3 - TESTAR COM DIFERENTES CONFIGURACOES:
echo 1. Teste com XMLSIGN = 0 (msxml5)
echo 2. Teste com XMLSIGN = 1 (msxml6)
echo 3. Teste com XMLSIGN = 2 (libxml2)
echo 4. Veja qual funciona
echo.

echo SOLUCAO 4 - VERIFICAR LOGS DETALHADOS:
echo 1. Procure por arquivos .log em: C:\digisat\suiteg5\pedidos\
echo 2. Verifique se ha erros mais especificos
echo 3. Procure por "XmlNode" ou "XML" nos logs
echo 4. Procure por "ACBr" ou "NFe" nos logs
echo.

echo ================================================================
echo   TESTE RAPIDO
echo ================================================================
echo.

echo Para testar rapidamente:
echo 1. Execute o sistema como Administrador
echo 2. Vá em Configurações > NFCe
echo 3. Mude XMLSIGN para 0 (msxml5)
echo 4. Salve as configurações
echo 5. Reinicie o sistema
echo 6. Tente emitir uma NFCe de teste
echo.

pause
