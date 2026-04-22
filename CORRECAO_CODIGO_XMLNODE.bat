@echo off
echo ================================================================
echo   CORREÇÃO DO CÓDIGO - ERRO XMLNODE
echo ================================================================
echo.
echo PROBLEMA IDENTIFICADO:
echo O código acessa nós XML sem verificar se existem
echo.
echo LINHAS PROBLEMÁTICAS (9330-9333):
echo - DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.infNFe.ID
echo - DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.procNFe.nProt
echo - DM1.ACBrNFe1.NotasFiscais.Items[0].XML
echo.
echo ================================================================
echo   CORREÇÕES NECESSÁRIAS
echo ================================================================
echo.
echo 1. VERIFICAR SE XML FOI GERADO:
echo    if DM1.ACBrNFe1.NotasFiscais.Count > 0 then
echo.
echo 2. VERIFICAR SE NÓS EXISTEM:
echo    if Assigned(DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.infNFe) then
echo.
echo 3. VERIFICAR SE PROTOCOLO EXISTE:
echo    if Assigned(DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.procNFe) then
echo.
echo 4. ADICIONAR TRY/EXCEPT:
echo    try
echo      // código que acessa XML
echo    except
echo      on E: Exception do
echo        ShowMessage('Erro XML: ' + E.Message);
echo    end;
echo.
echo ================================================================
echo   CÓDIGO CORRIGIDO SUGERIDO
echo ================================================================
echo.
echo procedure TFBalcao.sTransmitida;
echo begin
echo   // VERIFICAR SE NFCe FOI GERADA
echo   if DM1.ACBrNFe1.NotasFiscais.Count = 0 then
echo   begin
echo     ShowMessage('Erro: NFCe não foi gerada');
echo     Exit;
echo   end;
echo.
echo   // VERIFICAR SE INFNFE EXISTE
echo   if not Assigned(DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.infNFe) then
echo   begin
echo     ShowMessage('Erro: infNFe não foi criada');
echo     Exit;
echo   end;
echo.
echo   try
echo     // ATUALIZAR CHAVE
echo     if DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.infNFe.ID <> '' then
echo       DM1.qryNFCE_MCHAVE.Value := copy(DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.infNFe.ID, 4, 100);
echo.
echo     // ATUALIZAR PROTOCOLO (só se existir)
echo     if Assigned(DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.procNFe) then
echo       DM1.qryNFCE_MPROTOCOLO.Value := DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.procNFe.nProt;
echo.
echo     // ATUALIZAR XML
echo     DM1.qryNFCE_MXML.Value := DM1.ACBrNFe1.NotasFiscais.Items[0].XML;
echo.
echo   except
echo     on E: Exception do
echo     begin
echo       ShowMessage('Erro ao salvar NFCe: ' + E.Message);
echo       // Log do erro
echo       if DM1.ACBrNFe1.NotasFiscais.Count > 0 then
echo         DM1.ACBrNFe1.NotasFiscais.Items[0].GravarXML('erro_nfce.xml');
echo     end;
echo   end;
echo end;
echo.
echo ================================================================
echo   PRÓXIMOS PASSOS
echo ================================================================
echo.
echo 1. ABRIR F_balcao.pas
echo 2. LOCALIZAR procedure sTransmitida (linha ~9346)
echo 3. SUBSTITUIR o código problemático pelo código corrigido
echo 4. COMPILAR e testar
echo.
echo IMPORTANTE: O problema NÃO é de DLLs, é de lógica de programação!
echo.
pause
