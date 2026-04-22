@echo off
echo ================================================================
echo   VERIFICAR DEPENDENCIAS NA MAQUINA DO CLIENTE
echo ================================================================
echo.
echo Verificando dependencias do ACBr na pasta: C:\digisat\suiteg5\pedidos\
echo.

echo ================================================================
echo   VERIFICANDO BIBLIOTECAS XML
echo ================================================================
echo.
echo 1. MSXML5:
if exist "C:\digisat\suiteg5\pedidos\msxml5.dll" (
    echo OK - msxml5.dll encontrada
) else (
    echo ERRO - msxml5.dll NAO encontrada
)

if exist "C:\digisat\suiteg5\pedidos\msxml5r.dll" (
    echo OK - msxml5r.dll encontrada
) else (
    echo ERRO - msxml5r.dll NAO encontrada
)

echo.
echo 2. MSXML6:
if exist "C:\digisat\suiteg5\pedidos\msxml6.dll" (
    echo OK - msxml6.dll encontrada
) else (
    echo ERRO - msxml6.dll NAO encontrada
)

echo.
echo 3. LIBXML2:
if exist "C:\digisat\suiteg5\pedidos\libxml2-2.dll" (
    echo OK - libxml2-2.dll encontrada
) else (
    echo ERRO - libxml2-2.dll NAO encontrada
)

if exist "C:\digisat\suiteg5\pedidos\libxslt-1.dll" (
    echo OK - libxslt-1.dll encontrada
) else (
    echo ERRO - libxslt-1.dll NAO encontrada
)

echo.
echo ================================================================
echo   VERIFICANDO BIBLIOTECAS SSL/CRYPTO
echo ================================================================
echo.
echo 1. OpenSSL antigo:
if exist "C:\digisat\suiteg5\pedidos\libeay32.dll" (
    echo OK - libeay32.dll encontrada
) else (
    echo ERRO - libeay32.dll NAO encontrada
)

if exist "C:\digisat\suiteg5\pedidos\ssleay32.dll" (
    echo OK - ssleay32.dll encontrada
) else (
    echo ERRO - ssleay32.dll NAO encontrada
)

echo.
echo 2. OpenSSL novo:
if exist "C:\digisat\suiteg5\pedidos\libcrypto-1_1.dll" (
    echo OK - libcrypto-1_1.dll encontrada
) else (
    echo ERRO - libcrypto-1_1.dll NAO encontrada
)

if exist "C:\digisat\suiteg5\pedidos\libssl-1_1.dll" (
    echo OK - libssl-1_1.dll encontrada
) else (
    echo ERRO - libssl-1_1.dll NAO encontrada
)

echo.
echo ================================================================
echo   VERIFICANDO BIBLIOTECAS DELPHI
echo ================================================================
echo.
echo 1. Delphi 7:
if exist "C:\digisat\suiteg5\pedidos\rtl70.bpl" (
    echo OK - rtl70.bpl encontrada
) else (
    echo ERRO - rtl70.bpl NAO encontrada
)

if exist "C:\digisat\suiteg5\pedidos\vcl70.bpl" (
    echo OK - vcl70.bpl encontrada
) else (
    echo ERRO - vcl70.bpl NAO encontrada
)

if exist "C:\digisat\suiteg5\pedidos\vcldb70.bpl" (
    echo OK - vcldb70.bpl encontrada
) else (
    echo ERRO - vcldb70.bpl NAO encontrada
)

if exist "C:\digisat\suiteg5\pedidos\dbrtl70.bpl" (
    echo OK - dbrtl70.bpl encontrada
) else (
    echo ERRO - dbrtl70.bpl NAO encontrada
)

echo.
echo ================================================================
echo   VERIFICANDO REGISTRO DO SISTEMA
echo ================================================================
echo.
echo 1. Verificando registro do MSXML5:
reg query "HKEY_CLASSES_ROOT\MSXML2.XMLHTTP.5.0" >nul 2>&1
if %errorlevel%==0 (
    echo OK - MSXML5 registrado no sistema
) else (
    echo ERRO - MSXML5 NAO registrado no sistema
)

echo.
echo 2. Verificando registro do MSXML6:
reg query "HKEY_CLASSES_ROOT\MSXML2.XMLHTTP.6.0" >nul 2>&1
if %errorlevel%==0 (
    echo OK - MSXML6 registrado no sistema
) else (
    echo ERRO - MSXML6 NAO registrado no sistema
)

echo.
echo ================================================================
echo   VERIFICANDO VISUAL C++ REDISTRIBUTABLE
echo ================================================================
echo.
echo 1. Verificando vcredist x64:
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\VisualStudio\14.0\VC\Runtimes\x64" >nul 2>&1
if %errorlevel%==0 (
    echo OK - Visual C++ 2015-2022 x64 instalado
) else (
    echo ERRO - Visual C++ 2015-2022 x64 NAO instalado
)

echo.
echo 2. Verificando vcredist x86:
reg query "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\VisualStudio\14.0\VC\Runtimes\x86" >nul 2>&1
if %errorlevel%==0 (
    echo OK - Visual C++ 2015-2022 x86 instalado
) else (
    echo ERRO - Visual C++ 2015-2022 x86 NAO instalado
)

echo.
echo ================================================================
echo   RESUMO
echo ================================================================
echo.
echo Se houver ERROs acima, essas sao as dependencias faltantes.
echo.
echo SOLUCOES:
echo 1. Copiar bibliotecas faltantes para C:\digisat\suiteg5\pedidos\
echo 2. Registrar bibliotecas: regsvr32 msxml5.dll
echo 3. Instalar Visual C++ Redistributable
echo 4. Reiniciar o computador
echo.
pause

