@echo off
echo ================================================================
echo   INVESTIGAR DEPENDENCIAS FALTANDO - ERRO XMLNODE
echo ================================================================
echo.
echo PROBLEMA: Erro "XmlNode não pode ser nulo" persiste
echo CAUSA: Dependências do ACBr faltando na máquina do cliente
echo.
echo ================================================================
echo   DEPENDENCIAS CRITICAS DO ACBr
echo ================================================================
echo.
echo 1. BIBLIOTECAS XML:
echo    - msxml5.dll
echo    - msxml6.dll
echo    - libxml2-2.dll
echo    - libxmlsec1.dll
echo.
echo 2. BIBLIOTECAS SSL/CRYPTO:
echo    - libeay32.dll
echo    - ssleay32.dll
echo    - libcrypto-1_1.dll
echo    - libssl-1_1.dll
echo.
echo 3. BIBLIOTECAS DELPHI:
echo    - rtl70.bpl
echo    - vcl70.bpl
echo    - vcldb70.bpl
echo    - dbrtl70.bpl
echo.
echo 4. VISUAL C++ REDISTRIBUTABLE:
echo    - vcredist_x64.exe
echo    - vcredist_x86.exe
echo.
echo ================================================================
echo   VERIFICAR DEPENDENCIAS NA MAQUINA DO CLIENTE
echo ================================================================
echo.
echo 1. VERIFICAR BIBLIOTECAS XML:
echo    dir C:\digisat\suiteg5\pedidos\msxml*.dll
echo    dir C:\digisat\suiteg5\pedidos\libxml*.dll
echo.
echo 2. VERIFICAR BIBLIOTECAS SSL:
echo    dir C:\digisat\suiteg5\pedidos\libeay32.dll
echo    dir C:\digisat\suiteg5\pedidos\ssleay32.dll
echo.
echo 3. VERIFICAR BIBLIOTECAS DELPHI:
echo    dir C:\digisat\suiteg5\pedidos\*.bpl
echo.
echo 4. VERIFICAR REGISTRO DO SISTEMA:
echo    regsvr32 /s C:\digisat\suiteg5\pedidos\msxml5.dll
echo.
echo ================================================================
echo   SOLUCOES ESPECIFICAS
echo ================================================================
echo.
echo SOLUCAO 1 - COPIAR DEPENDENCIAS COMPLETAS:
echo 1. Copiar TODAS as bibliotecas de: C:\Users\usuario\Desktop\Bibliotecas_Completas_Para_Cliente\
echo    Para: C:\digisat\suiteg5\pedidos\
echo.
echo 2. Registrar bibliotecas:
echo    regsvr32 msxml5.dll
echo    regsvr32 msxml6.dll
echo.
echo 3. Instalar Visual C++ Redistributable:
echo    - vcredist_x64.exe
echo    - vcredist_x86.exe
echo.
echo SOLUCAO 2 - VERIFICAR CONFIGURACAO DO ACBr:
echo 1. Verificar XMLSIGN no banco:
echo    - XMLSIGN = 0 (msxml5)
echo    - XMLSIGN = 1 (msxml6)
echo    - XMLSIGN = 2 (libxml2)
echo.
echo 2. Testar diferentes valores de XMLSIGN
echo.
echo SOLUCAO 3 - VERIFICAR LOGS DETALHADOS:
echo 1. Ativar logs do ACBr:
echo    - LogPath definido
echo    - LogNivel = logCompleto
echo.
echo 2. Verificar logs gerados
echo.
echo ================================================================
echo   PROXIMOS PASSOS
echo ================================================================
echo.
echo 1. VERIFICAR se todas as dependências estão na máquina do cliente
echo 2. COPIAR bibliotecas faltantes
echo 3. REGISTRAR bibliotecas no sistema
echo 4. INSTALAR Visual C++ Redistributable
echo 5. TESTAR diferentes valores de XMLSIGN
echo 6. VERIFICAR logs detalhados
echo.
pause

