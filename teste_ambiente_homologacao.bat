@echo off
echo ================================================================
echo   TESTE COM AMBIENTE HOMOLOGACAO - ERRO XMLNODE
echo ================================================================
echo.

echo Vamos testar se o problema é específico do ambiente de produção.
echo.

echo ================================================================
echo   TESTE COM HOMOLOGACAO
echo ================================================================
echo.

echo 1. ABRA O SQL MANAGER
echo 2. Vá para a tabela VENDAS_PARAMETROS
echo 3. ALTERE o campo AMBIENTE para 0 (Homologacao)
echo 4. SALVE as alterações (Commit)
echo 5. REINICIE o sistema
echo 6. TESTE a emissão de NFCe
echo.

echo ================================================================
echo   RESULTADOS POSSIVEIS
echo ================================================================
echo.

echo SE FUNCIONAR COM HOMOLOGACAO:
echo - O problema é no certificado de produção
echo - O certificado de produção pode estar expirado
echo - O certificado de produção pode estar corrompido
echo - A senha do certificado de produção pode estar incorreta
echo.

echo SE NAO FUNCIONAR COM HOMOLOGACAO:
echo - O problema é mais profundo
echo - Pode ser problema nas DLLs
echo - Pode ser problema no ACBr
echo - Pode ser problema no sistema
echo.

echo ================================================================
echo   SOLUCOES BASEADAS NO RESULTADO
echo ================================================================
echo.

echo SE FUNCIONAR COM HOMOLOGACAO:
echo 1. Verifique o certificado de produção
echo 2. Teste o certificado em outra aplicação
echo 3. Reinstale o certificado de produção
echo 4. Verifique se a senha está correta
echo.

echo SE NAO FUNCIONAR COM HOMOLOGACAO:
echo 1. Verifique as DLLs XML
echo 2. Verifique a configuração do ACBr
echo 3. Verifique os logs do sistema
echo 4. Tente reinstalar o sistema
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
echo 5. Me diga o resultado!
echo.

pause
