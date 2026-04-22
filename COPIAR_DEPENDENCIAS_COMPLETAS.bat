@echo off
echo ================================================================
echo   COPIAR DEPENDENCIAS COMPLETAS PARA O CLIENTE
echo ================================================================
echo.
echo Criando pasta com todas as dependências necessárias...
echo.

if not exist "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr" mkdir "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr"

echo ================================================================
echo   COPIANDO BIBLIOTECAS XML
echo ================================================================

echo 1. MSXML5:
copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\msxml5.dll" "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\" 2>nul
if %errorlevel%==0 (echo OK - msxml5.dll) else (echo ERRO - msxml5.dll)

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\msxml5r.dll" "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\" 2>nul
if %errorlevel%==0 (echo OK - msxml5r.dll) else (echo ERRO - msxml5r.dll)

echo.
echo 2. LIBXML2:
copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\libxml2-2.dll" "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\" 2>nul
if %errorlevel%==0 (echo OK - libxml2-2.dll) else (echo ERRO - libxml2-2.dll)

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\libxslt-1.dll" "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\" 2>nul
if %errorlevel%==0 (echo OK - libxslt-1.dll) else (echo ERRO - libxslt-1.dll)

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\libxmlsec1.dll" "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\" 2>nul
if %errorlevel%==0 (echo OK - libxmlsec1.dll) else (echo ERRO - libxmlsec1.dll)

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\libxmlsec1-openssl.dll" "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\" 2>nul
if %errorlevel%==0 (echo OK - libxmlsec1-openssl.dll) else (echo ERRO - libxmlsec1-openssl.dll)

echo.
echo ================================================================
echo   COPIANDO BIBLIOTECAS SSL/CRYPTO
echo ================================================================

echo 1. OpenSSL antigo:
copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\libeay32.dll" "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\" 2>nul
if %errorlevel%==0 (echo OK - libeay32.dll) else (echo ERRO - libeay32.dll)

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\ssleay32.dll" "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\" 2>nul
if %errorlevel%==0 (echo OK - ssleay32.dll) else (echo ERRO - ssleay32.dll)

echo.
echo 2. OpenSSL novo:
copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\libcrypto-1_1.dll" "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\" 2>nul
if %errorlevel%==0 (echo OK - libcrypto-1_1.dll) else (echo ERRO - libcrypto-1_1.dll)

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\libssl-1_1.dll" "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\" 2>nul
if %errorlevel%==0 (echo OK - libssl-1_1.dll) else (echo ERRO - libssl-1_1.dll)

echo.
echo ================================================================
echo   COPIANDO BIBLIOTECAS DELPHI
echo ================================================================

echo 1. Delphi 7:
copy "C:\Users\usuario\Desktop\Bibliotecas_Completas_Para_Cliente\rtl70.bpl" "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\" 2>nul
if %errorlevel%==0 (echo OK - rtl70.bpl) else (echo ERRO - rtl70.bpl)

copy "C:\Users\usuario\Desktop\Bibliotecas_Completas_Para_Cliente\vcl70.bpl" "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\" 2>nul
if %errorlevel%==0 (echo OK - vcl70.bpl) else (echo ERRO - vcl70.bpl)

copy "C:\Users\usuario\Desktop\Bibliotecas_Completas_Para_Cliente\vcldb70.bpl" "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\" 2>nul
if %errorlevel%==0 (echo OK - vcldb70.bpl) else (echo ERRO - vcldb70.bpl)

copy "C:\Users\usuario\Desktop\Bibliotecas_Completas_Para_Cliente\dbrtl70.bpl" "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\" 2>nul
if %errorlevel%==0 (echo OK - dbrtl70.bpl) else (echo ERRO - dbrtl70.bpl)

copy "C:\Users\usuario\Desktop\Bibliotecas_Completas_Para_Cliente\vclx70.bpl" "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\" 2>nul
if %errorlevel%==0 (echo OK - vclx70.bpl) else (echo ERRO - vclx70.bpl)

echo.
echo ================================================================
echo   COPIANDO BIBLIOTECAS AUXILIARES
echo ================================================================

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\iconv.dll" "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\" 2>nul
if %errorlevel%==0 (echo OK - iconv.dll) else (echo ERRO - iconv.dll)

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\zlib1.dll" "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\" 2>nul
if %errorlevel%==0 (echo OK - zlib1.dll) else (echo ERRO - zlib1.dll)

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\libcharset-1.dll" "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\" 2>nul
if %errorlevel%==0 (echo OK - libcharset-1.dll) else (echo ERRO - libcharset-1.dll)

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\libiconv-2.dll" "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\" 2>nul
if %errorlevel%==0 (echo OK - libiconv-2.dll) else (echo ERRO - libiconv-2.dll)

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\libintl-8.dll" "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\" 2>nul
if %errorlevel%==0 (echo OK - libintl-8.dll) else (echo ERRO - libintl-8.dll)

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\libgcc_s_seh-1.dll" "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\" 2>nul
if %errorlevel%==0 (echo OK - libgcc_s_seh-1.dll) else (echo ERRO - libgcc_s_seh-1.dll)

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\libwinpthread-1.dll" "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\" 2>nul
if %errorlevel%==0 (echo OK - libwinpthread-1.dll) else (echo ERRO - libwinpthread-1.dll)

echo.
echo ================================================================
echo   CRIANDO SCRIPT DE INSTALACAO
echo ================================================================

echo @echo off > "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\INSTALAR_DEPENDENCIAS.bat"
echo echo ================================================================ >> "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\INSTALAR_DEPENDENCIAS.bat"
echo echo   INSTALAR DEPENDENCIAS DO ACBr >> "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\INSTALAR_DEPENDENCIAS.bat"
echo echo ================================================================ >> "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\INSTALAR_DEPENDENCIAS.bat"
echo echo. >> "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\INSTALAR_DEPENDENCIAS.bat"
echo echo 1. COPIANDO bibliotecas para C:\digisat\suiteg5\pedidos\... >> "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\INSTALAR_DEPENDENCIAS.bat"
echo copy "*.dll" "C:\digisat\suiteg5\pedidos\" >> "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\INSTALAR_DEPENDENCIAS.bat"
echo copy "*.bpl" "C:\digisat\suiteg5\pedidos\" >> "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\INSTALAR_DEPENDENCIAS.bat"
echo echo. >> "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\INSTALAR_DEPENDENCIAS.bat"
echo echo 2. REGISTRANDO bibliotecas XML... >> "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\INSTALAR_DEPENDENCIAS.bat"
echo regsvr32 "C:\digisat\suiteg5\pedidos\msxml5.dll" >> "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\INSTALAR_DEPENDENCIAS.bat"
echo regsvr32 "C:\digisat\suiteg5\pedidos\msxml6.dll" >> "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\INSTALAR_DEPENDENCIAS.bat"
echo echo. >> "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\INSTALAR_DEPENDENCIAS.bat"
echo echo 3. REINICIANDO computador... >> "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\INSTALAR_DEPENDENCIAS.bat"
echo echo Reinicie o computador e teste a emissao de NFCe >> "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\INSTALAR_DEPENDENCIAS.bat"
echo pause >> "%USERPROFILE%\Desktop\Dependencias_Completas_ACBr\INSTALAR_DEPENDENCIAS.bat"

echo.
echo ================================================================
echo   CONCLUIDO!
echo ================================================================
echo.
echo Dependencias copiadas para: %USERPROFILE%\Desktop\Dependencias_Completas_ACBr
echo.
echo PROXIMOS PASSOS PARA O CLIENTE:
echo.
echo 1. Copiar TODAS as dependencias para: C:\digisat\suiteg5\pedidos\
echo 2. Executar: INSTALAR_DEPENDENCIAS.bat
echo 3. Instalar Visual C++ Redistributable
echo 4. Reiniciar o computador
echo 5. Testar a emissao de NFCe
echo.
echo IMPORTANTE: Se ainda der erro, o problema e na configuracao XMLSIGN
echo.
pause

