@echo off
echo ================================================================
echo   COPIAR BIBLIOTECAS CORRETAS PARA O CLIENTE
echo ================================================================
echo.

echo Criando pasta no Desktop...
if not exist "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente" mkdir "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente"

echo.
echo ================================================================
echo   COPIANDO BIBLIOTECAS DELPHI NECESSARIAS
echo ================================================================

echo 1. BIBLIOTECAS DELPHI 7 (Sistema atual):
copy "C:\Delphi\Instaldor Delphi7\System32\rtl70.bpl" "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente\" 2>nul
if %errorlevel%==0 (echo OK - rtl70.bpl) else (echo ERRO - rtl70.bpl)

copy "C:\Delphi\Instaldor Delphi7\System32\vcl70.bpl" "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente\" 2>nul
if %errorlevel%==0 (echo OK - vcl70.bpl) else (echo ERRO - vcl70.bpl)

copy "C:\Delphi\Instaldor Delphi7\System32\vcldb70.bpl" "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente\" 2>nul
if %errorlevel%==0 (echo OK - vcldb70.bpl) else (echo ERRO - vcldb70.bpl)

copy "C:\Delphi\Instaldor Delphi7\System32\dbrtl70.bpl" "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente\" 2>nul
if %errorlevel%==0 (echo OK - dbrtl70.bpl) else (echo ERRO - dbrtl70.bpl)

copy "C:\Delphi\Instaldor Delphi7\System32\vclx70.bpl" "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente\" 2>nul
if %errorlevel%==0 (echo OK - vclx70.bpl) else (echo ERRO - vclx70.bpl)

echo.
echo 2. BIBLIOTECAS DELPHI 11 (Alternativa):
copy "C:\Program Files (x86)\Embarcadero\Studio\22.0\Redist\win32\rtl280.bpl" "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente\" 2>nul
if %errorlevel%==0 (echo OK - rtl280.bpl) else (echo ERRO - rtl280.bpl)

copy "C:\Program Files (x86)\Embarcadero\Studio\22.0\Redist\win32\vcl280.bpl" "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente\" 2>nul
if %errorlevel%==0 (echo OK - vcl280.bpl) else (echo ERRO - vcl280.bpl)

copy "C:\Program Files (x86)\Embarcadero\Studio\22.0\Redist\win32\vcldb280.bpl" "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente\" 2>nul
if %errorlevel%==0 (echo OK - vcldb280.bpl) else (echo ERRO - vcldb280.bpl)

copy "C:\Program Files (x86)\Embarcadero\Studio\22.0\Redist\win32\dbrtl280.bpl" "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente\" 2>nul
if %errorlevel%==0 (echo OK - dbrtl280.bpl) else (echo ERRO - dbrtl280.bpl)

copy "C:\Program Files (x86)\Embarcadero\Studio\22.0\Redist\win32\vclx280.bpl" "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente\" 2>nul
if %errorlevel%==0 (echo OK - vclx280.bpl) else (echo ERRO - vclx280.bpl)

echo.
echo ================================================================
echo   COPIANDO BIBLIOTECAS XML (ja copiadas anteriormente)
echo ================================================================

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\msxml5.dll" "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente\" 2>nul
if %errorlevel%==0 (echo OK - msxml5.dll) else (echo ERRO - msxml5.dll)

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\msxml5r.dll" "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente\" 2>nul
if %errorlevel%==0 (echo OK - msxml5r.dll) else (echo ERRO - msxml5r.dll)

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\libxml2-2.dll" "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente\" 2>nul
if %errorlevel%==0 (echo OK - libxml2-2.dll) else (echo ERRO - libxml2-2.dll)

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\libxslt-1.dll" "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente\" 2>nul
if %errorlevel%==0 (echo OK - libxslt-1.dll) else (echo ERRO - libxslt-1.dll)

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\libxmlsec1.dll" "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente\" 2>nul
if %errorlevel%==0 (echo OK - libxmlsec1.dll) else (echo ERRO - libxmlsec1.dll)

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\libxmlsec1-openssl.dll" "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente\" 2>nul
if %errorlevel%==0 (echo OK - libxmlsec1-openssl.dll) else (echo ERRO - libxmlsec1-openssl.dll)

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\libeay32.dll" "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente\" 2>nul
if %errorlevel%==0 (echo OK - libeay32.dll) else (echo ERRO - libeay32.dll)

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\ssleay32.dll" "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente\" 2>nul
if %errorlevel%==0 (echo OK - ssleay32.dll) else (echo ERRO - ssleay32.dll)

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\libcrypto-1_1.dll" "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente\" 2>nul
if %errorlevel%==0 (echo OK - libcrypto-1_1.dll) else (echo ERRO - libcrypto-1_1.dll)

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\libssl-1_1.dll" "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente\" 2>nul
if %errorlevel%==0 (echo OK - libssl-1_1.dll) else (echo ERRO - libssl-1_1.dll)

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\iconv.dll" "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente\" 2>nul
if %errorlevel%==0 (echo OK - iconv.dll) else (echo ERRO - iconv.dll)

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\zlib1.dll" "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente\" 2>nul
if %errorlevel%==0 (echo OK - zlib1.dll) else (echo ERRO - zlib1.dll)

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\libcharset-1.dll" "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente\" 2>nul
if %errorlevel%==0 (echo OK - libcharset-1.dll) else (echo ERRO - libcharset-1.dll)

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\libiconv-2.dll" "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente\" 2>nul
if %errorlevel%==0 (echo OK - libiconv-2.dll) else (echo ERRO - libiconv-2.dll)

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\libintl-8.dll" "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente\" 2>nul
if %errorlevel%==0 (echo OK - libintl-8.dll) else (echo ERRO - libintl-8.dll)

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\libgcc_s_seh-1.dll" "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente\" 2>nul
if %errorlevel%==0 (echo OK - libgcc_s_seh-1.dll) else (echo ERRO - libgcc_s_seh-1.dll)

copy "C:\Users\usuario\Desktop\DLLs_Para_Cliente\libwinpthread-1.dll" "%USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente\" 2>nul
if %errorlevel%==0 (echo OK - libwinpthread-1.dll) else (echo ERRO - libwinpthread-1.dll)

echo.
echo ================================================================
echo   CONCLUIDO!
echo ================================================================
echo.
echo Bibliotecas copiadas para: %USERPROFILE%\Desktop\Bibliotecas_Completas_Para_Cliente
echo.
echo PROXIMOS PASSOS PARA O CLIENTE:
echo.
echo 1. Copie TODAS as bibliotecas para: C:\digisat\suiteg5\pedidos\
echo 2. Execute como Administrador:
echo    regsvr32 msxml5.dll
echo 3. Reinicie o computador
echo 4. Teste a emissao de NFCe
echo.
echo IMPORTANTE: Se ainda der erro, o problema e na versao do ACBr
echo.
pause
