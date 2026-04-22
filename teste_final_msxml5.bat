@echo off
echo ================================================================
echo   TESTE FINAL - REGISTRAR MSXML5 CORRETAMENTE
echo ================================================================
echo.

echo Problema identificado: ACBr compilado sem suporte completo
echo Vamos tentar a ultima solucao possivel
echo.

set PASTA_SISTEMA=C:\digisat\suiteg5\pedidos

echo ================================================================
echo   REGISTRANDO MSXML5 CORRETAMENTE
echo ================================================================
echo.

echo 1. NAVEGANDO PARA A PASTA DO SISTEMA...
cd /d "%PASTA_SISTEMA%"

echo 2. VERIFICANDO SE MSXML5.DLL EXISTE...
if exist "msxml5.dll" (
    echo OK - msxml5.dll encontrada
) else (
    echo ERRO - msxml5.dll nao encontrada
    echo Copie a DLL da pasta de origem
    pause
    exit /b 1
)

echo 3. REGISTRANDO MSXML5.DLL...
regsvr32 /s msxml5.dll
if %errorlevel% equ 0 (
    echo OK - msxml5.dll registrada com sucesso
) else (
    echo ERRO - Nao foi possivel registrar msxml5.dll
)

echo 4. VERIFICANDO REGISTRO...
reg query "HKEY_CLASSES_ROOT\Msxml2.DOMDocument.5.0" >nul 2>&1
if %errorlevel% equ 0 (
    echo OK - MSXML5 registrado no sistema
) else (
    echo ATENCAO - MSXML5 pode nao estar registrado corretamente
)

echo.
echo ================================================================
echo   CONFIGURACAO FINAL
echo ================================================================
echo.

echo Configuracao recomendada no banco:
echo - TIPO_EMISSAO = 0 (teNormal)
echo - XMLSIGN = 0 (msxml5)
echo - CRYPTLIB = 0 (cryOpenSSL)
echo - HTTPLIB = 0 (httpOpenSSL)
echo - AMBIENTE = 0 (Homologacao) ou 1 (Producao)
echo.

echo ================================================================
echo   TESTE FINAL
echo ================================================================
echo.

echo 1. Reinicie o computador
echo 2. Abra o sistema
echo 3. Tente emitir uma NFCe de teste
echo 4. Se funcionar, problema resolvido!
echo 5. Se nao funcionar, o problema e na versao do ACBr
echo.

echo ================================================================
echo   SE AINDA NAO FUNCIONAR
echo ================================================================
echo.

echo O problema e na versao do ACBr compilada sem suporte completo.
echo Solucoes:
echo 1. Contate o desenvolvedor do sistema
echo 2. Solicite versao atualizada com ACBr completo
echo 3. Considere atualizacao do sistema
echo 4. Considere recompilacao com ACBr atualizado
echo.

pause
