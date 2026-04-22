@echo off
echo ================================================================
echo   SOLUCAO FINAL - ERRO XMLNODE PERSISTENTE
echo ================================================================
echo.

echo Todas as configuracoes estao corretas, mas o erro persiste...
echo Vamos investigar causas mais profundas.
echo.

echo ================================================================
echo   POSSIVEIS CAUSAS FINAIS
echo ================================================================
echo.

echo 1. PROBLEMA NA FUNCAO StrToTpAmb:
echo - A funcao StrToTpAmb pode estar retornando valor invalido
echo - Isso pode causar erro na inicializacao do ACBr
echo.

echo 2. PROBLEMA NA INICIALIZACAO DO ACBr:
echo - O ACBr pode nao estar sendo inicializado corretamente
echo - As configuracoes podem nao estar sendo aplicadas
echo.

echo 3. PROBLEMA NA VERSAO DO ACBr:
echo - Versao incompativel do ACBr
echo - Componentes desatualizados
echo.

echo 4. PROBLEMA NO CERTIFICADO:
echo - Certificado pode estar corrompido
echo - Senha pode estar incorreta
echo - Caminho pode estar errado
echo.

echo ================================================================
echo   SOLUCOES ESPECIFICAS
echo ================================================================
echo.

echo SOLUCAO 1 - VERIFICAR FUNCAO StrToTpAmb:
echo 1. No SQL Manager, verifique o campo AMBIENTE
echo 2. Deve ser 0 (Homologacao) ou 1 (Producao)
echo 3. Se estiver 0, mude para 1
echo 4. Se estiver 1, mude para 0
echo 5. Teste novamente
echo.

echo SOLUCAO 2 - VERIFICAR CERTIFICADO:
echo 1. Verifique se o certificado esta acessivel
echo 2. Teste o certificado em outra aplicacao
echo 3. Verifique se a senha esta correta
echo 4. Verifique se o caminho esta correto
echo.

echo SOLUCAO 3 - VERIFICAR LOGS DETALHADOS:
echo 1. Procure por arquivos .log em: C:\digisat\suiteg5\pedidos\
echo 2. Verifique se ha erros mais especificos
echo 3. Procure por "XmlNode" ou "XML" nos logs
echo 4. Procure por "ACBr" ou "NFe" nos logs
echo.

echo SOLUCAO 4 - TESTAR COM DIFERENTES CONFIGURACOES:
echo 1. Teste com AMBIENTE = 0 (Homologacao)
echo 2. Teste com AMBIENTE = 1 (Producao)
echo 3. Teste com XMLSIGN = 1 (msxml6)
echo 4. Teste com XMLSIGN = 2 (libxml2)
echo.

echo SOLUCAO 5 - VERIFICAR VERSAO DO ACBr:
echo 1. Verifique se a versao do ACBr esta atualizada
echo 2. Verifique se os componentes estao atualizados
echo 3. Tente reinstalar o ACBr
echo.

echo ================================================================
echo   TESTE RAPIDO
echo ================================================================
echo.

echo Para testar rapidamente:
echo 1. Mude AMBIENTE para 1 (Producao)
echo 2. Salve as configuracoes
echo 3. Reinicie o sistema
echo 4. Tente emitir uma NFCe de teste
echo.

echo ================================================================
echo   ULTIMA OPCAO
echo ================================================================
echo.

echo Se nada funcionar:
echo 1. Verifique os logs detalhados
echo 2. Entre em contato com o suporte do ACBr
echo 3. Considere atualizar o sistema
echo 4. Considere reinstalar o sistema
echo.

pause
