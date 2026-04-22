@echo off
echo ================================================================
echo   VERIFICAR FLUXO COMPLETO DA NFCe
echo ================================================================
echo.
echo PROBLEMA: Erro "XmlNode não pode ser nulo"
echo CAUSA: Acesso a nós XML sem verificar se existem
echo.
echo ================================================================
echo   CHECKLIST PARA VERIFICAR NO CÓDIGO
echo ================================================================
echo.
echo 1. VERIFICAR SE GerarNFe FOI CHAMADO:
echo    - Localizar: dm1.ACBrNFe1.NotasFiscais.GerarNFe;
echo    - Deve estar ANTES de Assinar/Validar/Enviar
echo.
echo 2. VERIFICAR SE Assinar FOI CHAMADO:
echo    - Localizar: dm1.ACBrNFe1.NotasFiscais.Assinar;
echo    - Deve estar DEPOIS de GerarNFe
echo.
echo 3. VERIFICAR SE Enviar FOI CHAMADO:
echo    - Localizar: DM1.ACBrNFe1.Enviar('1', False, True)
echo    - Deve estar DEPOIS de Assinar
echo.
echo 4. VERIFICAR SE ACESSO A NÓS XML ESTÁ PROTEGIDO:
echo    - Localizar: DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.infNFe.ID
echo    - Localizar: DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.procNFe.nProt
echo    - Devem ter verificação se existem
echo.
echo ================================================================
echo   FLUXO CORRETO DA NFCe
echo ================================================================
echo.
echo 1. Clear - Limpar notas fiscais
echo    DM1.ACBrNFe1.NotasFiscais.Clear;
echo.
echo 2. Add - Adicionar nova nota
echo    with DM1.ACBrNFe1.NotasFiscais.Add.NFe do
echo    begin
echo      // preencher todos os campos obrigatórios
echo    end;
echo.
echo 3. GerarNFe - Gerar XML em memória
echo    DM1.ACBrNFe1.NotasFiscais.GerarNFe;
echo.
echo 4. Assinar - Assinar XML
echo    DM1.ACBrNFe1.NotasFiscais.Assinar;
echo.
echo 5. Enviar - Enviar para SEFAZ
echo    if DM1.ACBrNFe1.Enviar('1', False, True) then
echo.
echo 6. Acessar nós (só depois de enviar com sucesso)
echo    if Assigned(DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.procNFe) then
echo      // acessar protocolo
echo.
echo ================================================================
echo   PRÓXIMOS PASSOS
echo ================================================================
echo.
echo 1. ABRIR F_balcao.pas
echo 2. LOCALIZAR procedure sTransmitida (linha ~9346)
echo 3. SUBSTITUIR pelo código corrigido
echo 4. VERIFICAR se GerarNFe está sendo chamado
echo 5. COMPILAR e testar
echo.
echo IMPORTANTE: O problema é de lógica, não de DLLs!
echo.
pause
