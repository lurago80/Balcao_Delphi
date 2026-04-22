@echo off
echo ================================================================
echo   VERIFICAR OUTRAS CONFIGURACOES - ERRO XMLNODE PERSISTENTE
echo ================================================================
echo.

echo XMLSIGN ja foi corrigido para 0, mas o erro persiste...
echo Vamos verificar outras configuracoes importantes.
echo.

echo ================================================================
echo   CONFIGURACOES IMPORTANTES NO BANCO
echo ================================================================
echo.

echo Verifique na tabela VENDAS_PARAMETROS os seguintes campos:
echo.

echo 1. CRYPTLIB - Deve ser 0, 1, 2 ou 3
echo 2. HTTPLIB - Deve ser 0, 1 ou 2
echo 3. XMLSIGN - Deve ser 0 (ja corrigido)
echo 4. TIPO_EMISSAO - Deve ser 0, 1, 2 ou 3
echo 5. AMBIENTE - Deve ser 0 (Homologacao) ou 1 (Producao)
echo 6. UF - Deve estar configurada corretamente
echo 7. IDTOKEN - Deve estar configurado
echo 8. TOKEN - Deve estar configurado
echo.

echo ================================================================
echo   POSSIVEIS CAUSAS RESTANTES
echo ================================================================
echo.

echo 1. PROBLEMA NO CERTIFICADO:
echo - Certificado pode estar corrompido
echo - Senha do certificado pode estar incorreta
echo - Caminho do certificado pode estar errado
echo.

echo 2. PROBLEMA NAS DLLs:
echo - DLLs podem estar corrompidas
echo - Versoes incompatíveis
echo - DLLs não registradas corretamente
echo.

echo 3. PROBLEMA NO ACBr:
echo - Versao do ACBr incompatível
echo - Configuração incorreta do componente
echo - Inicialização incorreta do ACBr
echo.

echo 4. PROBLEMA NO SISTEMA:
echo - Permissões insuficientes
echo - Antivírus bloqueando
echo - Conflito com outras aplicações
echo.

echo ================================================================
echo   SOLUCOES ESPECIFICAS
echo ================================================================
echo.

echo SOLUCAO 1 - VERIFICAR OUTRAS CONFIGURACOES:
echo 1. No SQL Manager, verifique todos os campos da tabela VENDAS_PARAMETROS
echo 2. Anote os valores de CRYPTLIB, HTTPLIB, TIPO_EMISSAO, AMBIENTE
echo 3. Verifique se estão corretos
echo.

echo SOLUCAO 2 - TESTAR COM HOMOLOGACAO:
echo 1. Mude AMBIENTE para 0 (Homologacao)
echo 2. Teste se a NFCe funciona
echo 3. Se funcionar, o problema é no certificado de produção
echo.

echo SOLUCAO 3 - VERIFICAR CERTIFICADO:
echo 1. Teste o certificado em outra aplicação
echo 2. Verifique se a senha está correta
echo 3. Verifique se o caminho está correto
echo 4. Tente reinstalar o certificado
echo.

echo SOLUCAO 4 - VERIFICAR DLLs:
echo 1. Verifique se todas as DLLs estão na pasta correta
echo 2. Verifique se as DLLs não estão corrompidas
echo 3. Tente copiar as DLLs novamente
echo.

echo SOLUCAO 5 - VERIFICAR LOGS:
echo 1. Procure por arquivos .log em: C:\digisat\suiteg5\pedidos\
echo 2. Verifique se há erros mais específicos
echo 3. Procure por "XmlNode" ou "XML" nos logs
echo.

echo ================================================================
echo   TESTE RAPIDO
echo ================================================================
echo.

echo Para testar rapidamente:
echo 1. Mude AMBIENTE para 0 (Homologacao)
echo 2. Salve as configurações
echo 3. Reinicie o sistema
echo 4. Tente emitir uma NFCe de teste
echo.

pause
