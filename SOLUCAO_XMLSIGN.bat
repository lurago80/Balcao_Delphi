@echo off
echo ================================================================
echo   SOLUCAO ESPECIFICA - ERRO XMLNODE (XMLSIGN)
echo ================================================================
echo.

echo PROBLEMA IDENTIFICADO:
echo O erro "XmlNode nao pode ser nulo" esta relacionado ao XMLSIGN
echo.

echo ================================================================
echo   EXPLICACAO DO PROBLEMA
echo ================================================================
echo.

echo O sistema usa a configuracao XMLSIGN do banco de dados para:
echo - 0 = msxml5 (Microsoft XML 5.0)
echo - 1 = msxml6 (Microsoft XML 6.0)
echo - 2 = libxml2 (LibXML2)
echo.

echo Se o XMLSIGN estiver configurado incorretamente, o ACBr nao consegue
echo processar o XML e gera o erro "XmlNode nao pode ser nulo".
echo.

echo ================================================================
echo   SOLUCAO DEFINITIVA
echo ================================================================
echo.

echo SOLUCAO 1 - VERIFICAR CONFIGURACAO ATUAL:
echo 1. Abra o sistema
echo 2. Vá em Configurações > NFCe
echo 3. Verifique o valor do XMLSIGN
echo 4. Anote o valor atual
echo.

echo SOLUCAO 2 - TESTAR DIFERENTES VALORES:
echo 1. Mude XMLSIGN para 0 (msxml5)
echo 2. Salve e teste
echo 3. Se nao funcionar, mude para 1 (msxml6)
echo 4. Salve e teste
echo 5. Se nao funcionar, mude para 2 (libxml2)
echo 6. Salve e teste
echo.

echo SOLUCAO 3 - VERIFICAR MSXML5:
echo 1. Se XMLSIGN = 0, verifique se msxml5.dll esta registrado
echo 2. Execute: regsvr32 msxml5.dll
echo 3. Execute: regsvr32 msxml5r.dll
echo 4. Reinicie o computador
echo.

echo SOLUCAO 4 - VERIFICAR MSXML6:
echo 1. Se XMLSIGN = 1, verifique se msxml6.dll esta instalado
echo 2. Instale MSXML6 se necessario
echo 3. Reinicie o computador
echo.

echo SOLUCAO 5 - VERIFICAR LIBXML2:
echo 1. Se XMLSIGN = 2, verifique se libxml2-2.dll esta presente
echo 2. Verifique se libxml2-2.dll esta funcionando
echo 3. Teste com outras DLLs do libxml2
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
echo 7. Se funcionar, problema resolvido!
echo.

echo ================================================================
echo   VALORES RECOMENDADOS
echo ================================================================
echo.

echo XMLSIGN = 0 (msxml5) - RECOMENDADO:
echo - Mais compativel com Windows
echo - Funciona na maioria dos casos
echo - Requer msxml5.dll registrado
echo.

echo XMLSIGN = 1 (msxml6) - ALTERNATIVA:
echo - Mais moderno
echo - Requer msxml6.dll instalado
echo - Pode ser mais estavel
echo.

echo XMLSIGN = 2 (libxml2) - ULTIMA OPCAO:
echo - Mais complexo
echo - Requer libxml2-2.dll funcionando
echo - Pode ter problemas de compatibilidade
echo.

pause
