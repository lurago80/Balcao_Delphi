@echo off
echo ================================================================
echo   COPIAR DLLs XML PARA O CLIENTE - CAMINHO CORRETO
echo ================================================================
echo.

set ORIGEM=C:\Delphi\I9 Informatica\Balcao - G5\BalcaoNovoPedido
set DESTINO=%USERPROFILE%\Desktop\DLLs_Para_Cliente_Digisat

echo Criando pasta no Desktop...
if not exist "%DESTINO%" mkdir "%DESTINO%"

echo.
echo Copiando DLLs necessarias para o cliente Digisat...
echo.

copy "%ORIGEM%\msxml5.dll" "%DESTINO%\" >nul 2>&1 && echo OK msxml5.dll || echo ERRO msxml5.dll
copy "%ORIGEM%\msxml5r.dll" "%DESTINO%\" >nul 2>&1 && echo OK msxml5r.dll || echo ERRO msxml5r.dll
copy "%ORIGEM%\libxml2-2.dll" "%DESTINO%\" >nul 2>&1 && echo OK libxml2-2.dll || echo ERRO libxml2-2.dll
copy "%ORIGEM%\libxslt-1.dll" "%DESTINO%\" >nul 2>&1 && echo OK libxslt-1.dll || echo ERRO libxslt-1.dll
copy "%ORIGEM%\libxmlsec1.dll" "%DESTINO%\" >nul 2>&1 && echo OK libxmlsec1.dll || echo ERRO libxmlsec1.dll
copy "%ORIGEM%\libxmlsec1-openssl.dll" "%DESTINO%\" >nul 2>&1 && echo OK libxmlsec1-openssl.dll || echo ERRO libxmlsec1-openssl.dll
copy "%ORIGEM%\libeay32.dll" "%DESTINO%\" >nul 2>&1 && echo OK libeay32.dll || echo ERRO libeay32.dll
copy "%ORIGEM%\ssleay32.dll" "%DESTINO%\" >nul 2>&1 && echo OK ssleay32.dll || echo ERRO ssleay32.dll
copy "%ORIGEM%\libcrypto-1_1.dll" "%DESTINO%\" >nul 2>&1 && echo OK libcrypto-1_1.dll || echo ERRO libcrypto-1_1.dll
copy "%ORIGEM%\libssl-1_1.dll" "%DESTINO%\" >nul 2>&1 && echo OK libssl-1_1.dll || echo ERRO libssl-1_1.dll
copy "%ORIGEM%\iconv.dll" "%DESTINO%\" >nul 2>&1 && echo OK iconv.dll || echo ERRO iconv.dll
copy "%ORIGEM%\zlib1.dll" "%DESTINO%\" >nul 2>&1 && echo OK zlib1.dll || echo ERRO zlib1.dll
copy "%ORIGEM%\libcharset-1.dll" "%DESTINO%\" >nul 2>&1 && echo OK libcharset-1.dll || echo ERRO libcharset-1.dll
copy "%ORIGEM%\libiconv-2.dll" "%DESTINO%\" >nul 2>&1 && echo OK libiconv-2.dll || echo ERRO libiconv-2.dll
copy "%ORIGEM%\libintl-8.dll" "%DESTINO%\" >nul 2>&1 && echo OK libintl-8.dll || echo ERRO libintl-8.dll
copy "%ORIGEM%\libgcc_s_seh-1.dll" "%DESTINO%\" >nul 2>&1 && echo OK libgcc_s_seh-1.dll || echo ERRO libgcc_s_seh-1.dll
copy "%ORIGEM%\libwinpthread-1.dll" "%DESTINO%\" >nul 2>&1 && echo OK libwinpthread-1.dll || echo ERRO libwinpthread-1.dll

echo.
echo ================================================================
echo   CONCLUIDO!
echo ================================================================
echo.
echo DLLs copiadas para: %DESTINO%
echo.
echo PROXIMOS PASSOS PARA O CLIENTE DIGISAT:
echo.
echo 1. Copie a pasta DLLs_Para_Cliente_Digisat para um pendrive
echo 2. Na maquina do CLIENTE, copie as DLLs para:
echo    C:\digisat\suiteg5\pedidos\
echo 3. Instale o Visual C++ Redistributable 2015-2022 x64
echo    Download: https://aka.ms/vs/17/release/vc_redist.x64.exe
echo.
echo Abrindo pasta...
start "" "%DESTINO%"
echo.
pause
