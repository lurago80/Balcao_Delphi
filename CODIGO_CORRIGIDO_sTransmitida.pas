procedure TFBalcao.sTransmitida;
begin
  // VERIFICAR SE NFCe FOI GERADA
  if DM1.ACBrNFe1.NotasFiscais.Count = 0 then
  begin
    ShowMessage('Erro: NFCe não foi gerada');
    Exit;
  end;

  // VERIFICAR SE INFNFE EXISTE
  if not Assigned(DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.infNFe) then
  begin
    ShowMessage('Erro: infNFe não foi criada');
    Exit;
  end;

  try
    // ATUALIZAR STATUS DA NFCe
    if DM1.ACBrNFe1.WebServices.Enviar.cStat = 100 then
    begin
      // GRAVAR XML COMPLETO
      DM1.ACBrNFe1.NotasFiscais.Items[0].GravarXML('');
      
      if not(DM1.qryNFCE_M.State in dsEditModes) then
        DM1.qryNFCE_M.Edit;
        
      // ATUALIZAR CHAVE (só se existir)
      if DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.infNFe.ID <> '' then
        DM1.qryNFCE_MCHAVE.Value := copy(DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.infNFe.ID, 4, 100);
        
      // ATUALIZAR PROTOCOLO (só se existir)
      if Assigned(DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.procNFe) then
        DM1.qryNFCE_MPROTOCOLO.Value := DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.procNFe.nProt;
        
      // ATUALIZAR XML
      DM1.qryNFCE_MXML.Value := DM1.ACBrNFe1.NotasFiscais.Items[0].XML;
      
      // ATUALIZAR CAMPOS
      DM1.qryNFCE_MFLAG.Value := 'N';
      DM1.qryNFCE_MABERTO.Value := 'N';
      DM1.qryNFCE_MSITUACAO.Value := 'T';
      DM1.qryNFCE_MDATA_EMISSAO.Value := DATE;
      DM1.qryNFCE_MDATA_SAIDA.Value := DATE;
      DM1.qryNFCE_MFK_VENDA.Value := StrToIntDef(StaticText2.Caption, 0);
      DM1.qryNFCE_M.Post;
    end;
    
  except
    on E: Exception do
    begin
      ShowMessage('Erro ao salvar NFCe: ' + E.Message);
      // Log do erro para debug
      if DM1.ACBrNFe1.NotasFiscais.Count > 0 then
        DM1.ACBrNFe1.NotasFiscais.Items[0].GravarXML('erro_nfce.xml');
    end;
  end;
end;
