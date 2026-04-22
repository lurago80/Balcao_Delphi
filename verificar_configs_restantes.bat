@echo off
echo ================================================================
echo   VERIFICAR CONFIGURACOES RESTANTES - ERRO XMLNODE
echo ================================================================
echo.

echo Logs verificados - sem erros especificos
echo Vamos verificar outras configuracoes importantes
echo.

echo ================================================================
echo   CONFIGURACOES IMPORTANTES NO BANCO
echo ================================================================
echo.

echo Verifique na tabela VENDAS_PARAMETROS os seguintes campos:
echo.

echo 1. CRYPTLIB - Deve ser 0, 1, 2 ou 3
echo    - 0 = cryOpenSSL (RECOMENDADO)
echo    - 1 = cryCapicom
echo    - 2 = cryWinCrypt
echo    - 3 = cryOpenSSLWin
echo.

echo 2. HTTPLIB - Deve ser 0, 1 ou 2
echo    - 0 = httpOpenSSL (RECOMENDADO)
echo    - 1 = httpWinHttp
echo    - 2 = httpWinInet
echo.

echo 3. XMLSIGN - Teste diferentes valores
echo    - 0 = msxml5 (ja testado)
echo    - 1 = msxml6 (TESTE AGORA)
echo    - 2 = libxml2 (TESTE DEPOIS)
echo.

echo 4. TIPO_EMISSAO - Deve ser 0, 1, 2 ou 3
echo    - 0 = teNormal (ja corrigido)
echo.

echo 5. AMBIENTE - Teste ambos
echo    - 0 = Homologacao (ja testado)
echo    - 1 = Producao (ja testado)
echo.

echo 6. OUTRAS CONFIGURACOES IMPORTANTES:
echo    - UF - Deve estar configurada corretamente
echo    - IDTOKEN - Deve estar configurado
echo    - TOKEN - Deve estar configurado
echo    - CAMINHO_CERTIFICADO - Deve estar correto
echo    - SENHACERTIFICADO - Deve estar correta
echo.

echo ================================================================
echo   TESTE IMEDIATO
echo ================================================================
echo.

echo 1. TESTE XMLSIGN = 1 (msxml6):
echo    - Altere XMLSIGN para 1
echo    - Salve (Commit)
echo    - Reinicie o sistema
echo    - Teste a emissao de NFCe
echo.

echo 2. SE NAO FUNCIONAR, TESTE XMLSIGN = 2 (libxml2):
echo    - Altere XMLSIGN para 2
echo    - Salve (Commit)
echo    - Reinicie o sistema
echo    - Teste a emissao de NFCe
echo.

echo 3. VERIFIQUE OUTRAS CONFIGURACOES:
echo    - CRYPTLIB = 0
echo    - HTTPLIB = 0
echo    - UF configurada
echo    - IDTOKEN e TOKEN configurados
echo.

echo ================================================================
echo   POSSIVEIS CAUSAS RESTANTES
echo ================================================================
echo.

echo 1. PROBLEMA NO CODIGO:
echo    - Funcao StrToTpAmb com problema
echo    - Inicializacao do ACBr incorreta
echo    - Bug na versao do ACBr
echo.

echo 2. PROBLEMA NO CERTIFICADO:
echo    - Certificado corrompido
echo    - Senha incorreta
echo    - Caminho incorreto
echo.

echo 3. PROBLEMA NAS DLLs:
echo    - DLLs corrompidas
echo    - Versoes incompatíveis
echo    - DLLs nao registradas
echo.

echo ================================================================
echo   ULTIMA OPCAO
echo ================================================================
echo.

echo Se nada funcionar:
echo 1. Considere atualizar o sistema
echo 2. Considere reinstalar o ACBr
echo 3. Considere reinstalar o sistema
echo 4. Entre em contato com o suporte do ACBr
echo.

pause
