@echo off
echo ================================================================
echo   INSTALAR ACBr NA MAQUINA DO CLIENTE - SOLUCAO DEFINITIVA
echo ================================================================
echo.

echo PROBLEMA IDENTIFICADO:
echo - Sistema funciona nas maquinas COM Delphi + ACBr
echo - Sistema NAO funciona na maquina SEM Delphi + ACBr
echo - Erro "XmlNode nao pode ser nulo" apenas na maquina sem ACBr
echo.

echo ================================================================
echo   SOLUCAO DEFINITIVA
echo ================================================================
echo.

echo SOLUCAO 1 - INSTALAR ACBr RUNTIME:
echo 1. Baixe o ACBr Runtime do site oficial
echo 2. Instale na maquina do cliente
echo 3. Reinicie o computador
echo 4. Teste a emissao de NFCe
echo.

echo SOLUCAO 2 - COPIAR BIBLIOTECAS ACBr:
echo 1. Copie as bibliotecas ACBr da maquina COM Delphi
echo 2. Cole na maquina do cliente
echo 3. Registre as bibliotecas necessarias
echo 4. Teste a emissao de NFCe
echo.

echo SOLUCAO 3 - INSTALAR DELPHI RUNTIME:
echo 1. Instale Visual C++ Redistributable
echo 2. Instale .NET Framework
echo 3. Instale bibliotecas do Delphi
echo 4. Teste a emissao de NFCe
echo.

echo ================================================================
echo   BIBLIOTECAS NECESSARIAS
echo ================================================================
echo.

echo Da maquina COM Delphi, copie para a maquina do cliente:
echo.

echo 1. BIBLIOTECAS ACBr:
echo    - ACBrNFe.dll
echo    - ACBrDFe.dll
echo    - ACBrBase.dll
echo    - ACBrUtil.dll
echo    - ACBrValidador.dll
echo.

echo 2. BIBLIOTECAS DELPHI:
echo    - rtl100.bpl
echo    - vcl100.bpl
echo    - vclx100.bpl
echo    - dbrtl100.bpl
echo    - vcldb100.bpl
echo.

echo 3. BIBLIOTECAS XML:
echo    - msxml5.dll (ja copiada)
echo    - msxml5r.dll (ja copiada)
echo    - libxml2-2.dll (ja copiada)
echo    - libxslt-1.dll (ja copiada)
echo.

echo ================================================================
echo   COMO COPIAR
echo ================================================================
echo.

echo 1. NA MAQUINA COM DELPHI:
echo    - Abra o Delphi
echo    - Vá em Tools > Options > Environment Variables
echo    - Anote o caminho do ACBr
echo    - Copie todas as bibliotecas ACBr
echo.

echo 2. NA MAQUINA DO CLIENTE:
echo    - Cole as bibliotecas na pasta do sistema
echo    - Registre as bibliotecas necessarias
echo    - Reinicie o computador
echo.

echo ================================================================
echo   REGISTRAR BIBLIOTECAS
echo ================================================================
echo.

echo Execute os seguintes comandos como Administrador:
echo.
echo regsvr32 ACBrNFe.dll
echo regsvr32 ACBrDFe.dll
echo regsvr32 ACBrBase.dll
echo regsvr32 ACBrUtil.dll
echo regsvr32 ACBrValidador.dll
echo.

echo ================================================================
echo   TESTE FINAL
echo ================================================================
echo.

echo 1. Copie todas as bibliotecas ACBr
echo 2. Registre as bibliotecas
echo 3. Reinicie o computador
echo 4. Teste a emissao de NFCe
echo 5. O erro "XmlNode nao pode ser nulo" deve estar resolvido!
echo.

pause
