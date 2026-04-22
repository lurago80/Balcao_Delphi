@echo off
echo ================================================================
echo   COPIAR BIBLIOTECAS ACBr DA MAQUINA COM DELPHI
echo ================================================================
echo.

set ORIGEM=C:\Delphi\I9 Informatica\Balcao - G5\BalcaoNovoPedido
set DESTINO=%USERPROFILE%\Desktop\Bibliotecas_ACBr_Para_Cliente

echo Criando pasta no Desktop...
if not exist "%DESTINO%" mkdir "%DESTINO%"

echo.
echo Copiando bibliotecas ACBr necessarias...
echo.

echo 1. BIBLIOTECAS ACBr PRINCIPAIS:
copy "%ORIGEM%\ACBrNFe.dll" "%DESTINO%\" >nul 2>&1 && echo OK ACBrNFe.dll || echo ERRO ACBrNFe.dll
copy "%ORIGEM%\ACBrDFe.dll" "%DESTINO%\" >nul 2>&1 && echo OK ACBrDFe.dll || echo ERRO ACBrDFe.dll
copy "%ORIGEM%\ACBrBase.dll" "%DESTINO%\" >nul 2>&1 && echo OK ACBrBase.dll || echo ERRO ACBrBase.dll
copy "%ORIGEM%\ACBrUtil.dll" "%DESTINO%\" >nul 2>&1 && echo OK ACBrUtil.dll || echo ERRO ACBrUtil.dll
copy "%ORIGEM%\ACBrValidador.dll" "%DESTINO%\" >nul 2>&1 && echo OK ACBrValidador.dll || echo ERRO ACBrValidador.dll

echo.
echo 2. BIBLIOTECAS DELPHI:
copy "%ORIGEM%\rtl100.bpl" "%DESTINO%\" >nul 2>&1 && echo OK rtl100.bpl || echo ERRO rtl100.bpl
copy "%ORIGEM%\vcl100.bpl" "%DESTINO%\" >nul 2>&1 && echo OK vcl100.bpl || echo ERRO vcl100.bpl
copy "%ORIGEM%\vclx100.bpl" "%DESTINO%\" >nul 2>&1 && echo OK vclx100.bpl || echo ERRO vclx100.bpl
copy "%ORIGEM%\dbrtl100.bpl" "%DESTINO%\" >nul 2>&1 && echo OK dbrtl100.bpl || echo ERRO dbrtl100.bpl
copy "%ORIGEM%\vcldb100.bpl" "%DESTINO%\" >nul 2>&1 && echo OK vcldb100.bpl || echo ERRO vcldb100.bpl

echo.
echo 3. BIBLIOTECAS XML (ja copiadas anteriormente):
copy "%ORIGEM%\msxml5.dll" "%DESTINO%\" >nul 2>&1 && echo OK msxml5.dll || echo ERRO msxml5.dll
copy "%ORIGEM%\msxml5r.dll" "%DESTINO%\" >nul 2>&1 && echo OK msxml5r.dll || echo ERRO msxml5r.dll
copy "%ORIGEM%\libxml2-2.dll" "%DESTINO%\" >nul 2>&1 && echo OK libxml2-2.dll || echo ERRO libxml2-2.dll
copy "%ORIGEM%\libxslt-1.dll" "%DESTINO%\" >nul 2>&1 && echo OK libxslt-1.dll || echo ERRO libxslt-1.dll

echo.
echo ================================================================
echo   CONCLUIDO!
echo ================================================================
echo.
echo Bibliotecas copiadas para: %DESTINO%
echo.
echo PROXIMOS PASSOS PARA O CLIENTE:
echo.
echo 1. Copie TODAS as bibliotecas para: C:\digisat\suiteg5\pedidos\
echo 2. Execute como Administrador:
echo    regsvr32 ACBrNFe.dll
echo    regsvr32 ACBrDFe.dll
echo    regsvr32 ACBrBase.dll
echo    regsvr32 ACBrUtil.dll
echo    regsvr32 ACBrValidador.dll
echo 3. Reinicie o computador
echo 4. Teste a emissao de NFCe
echo.
echo Abrindo pasta...
start "" "%DESTINO%"
echo.
pause
