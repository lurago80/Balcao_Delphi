procedure TFbalcao.GerarNFCe(const ASerie, ANumero: Integer);

  // ------- Helpers -------
  function SomenteNumeros(const S: string): string;
  var
    i: Integer;
  begin
    Result := '';
    for i := 1 to Length(S) do
      if CharInSet(S[i], ['0'..'9']) then
        Result := Result + S[i];
  end;

  function StripAccentsUpper(const S: string): string;
  var
    i: Integer;
    C: Char;
    Tmp: string;
  begin
    Tmp := UpperCase(S);
    Tmp := StringReplace(Tmp,'�','A',[rfReplaceAll]);
    Tmp := StringReplace(Tmp,'�','A',[rfReplaceAll]);
    Tmp := StringReplace(Tmp,'�','A',[rfReplaceAll]);
    Tmp := StringReplace(Tmp,'�','A',[rfReplaceAll]);
    Tmp := StringReplace(Tmp,'�','A',[rfReplaceAll]);
    Tmp := StringReplace(Tmp,'�','E',[rfReplaceAll]);
    Tmp := StringReplace(Tmp,'�','E',[rfReplaceAll]);
    Tmp := StringReplace(Tmp,'�','E',[rfReplaceAll]);
    Tmp := StringReplace(Tmp,'�','E',[rfReplaceAll]);
    Tmp := StringReplace(Tmp,'�','I',[rfReplaceAll]);
    Tmp := StringReplace(Tmp,'�','I',[rfReplaceAll]);
    Tmp := StringReplace(Tmp,'�','I',[rfReplaceAll]);
    Tmp := StringReplace(Tmp,'�','I',[rfReplaceAll]);
    Tmp := StringReplace(Tmp,'�','O',[rfReplaceAll]);
    Tmp := StringReplace(Tmp,'�','O',[rfReplaceAll]);
    Tmp := StringReplace(Tmp,'�','O',[rfReplaceAll]);
    Tmp := StringReplace(Tmp,'�','O',[rfReplaceAll]);
    Tmp := StringReplace(Tmp,'�','O',[rfReplaceAll]);
    Tmp := StringReplace(Tmp,'�','U',[rfReplaceAll]);
    Tmp := StringReplace(Tmp,'�','U',[rfReplaceAll]);
    Tmp := StringReplace(Tmp,'�','U',[rfReplaceAll]);
    Tmp := StringReplace(Tmp,'�','U',[rfReplaceAll]);
    Tmp := StringReplace(Tmp,'�','C',[rfReplaceAll]);

    Result := '';
    for i := 1 to Length(Tmp) do
    begin
      C := Tmp[i];
      if C in ['A'..'Z','0'..'9','&','-','.',' '] then
        Result := Result + C
      else
        Result := Result + ' ';
    end;
    Result := Trim(Result);
  end;

  function SanitizeNomeParaPattern(const S: string): string;
  var
    T: string;
  begin
    T := StripAccentsUpper(S);
    T := StringReplace(T, ' ', '-', [rfReplaceAll]);
    Result := Copy(T, 1, 60);
    if Result = '' then
      Result := 'CONSUMIDOR-NAO-IDENTIFICADO';
  end;

  function NomeConsumidorPadrao: string;
  begin
    Result := 'CONSUMIDOR-NAO-IDENTIFICADO';
  end;

  function DocValidoCPFouCNPJ(const Doc: string): Boolean;
  begin
    Result := (Length(Doc) = 11) or (Length(Doc) = 14);
  end;

  function IsSimplesNacional: Boolean;
  begin
    Result := SameText(Trim(GEmitente.Regime), 'SIMPLES NACIONAL');
  end;

  function Round2(const V: Double): Double;
  begin
    Result := RoundABNT(V, -2);
  end;

  function NonNegative(const V: Double): Double;
  begin
    if V < 0 then Result := 0 else Result := V;
  end;

var
  NumItem: Integer;
  vOK: Boolean;
  CodigoGTIN: String;
  xobs: string;
  ChTipo: Char;
  NomeCli: string;
  DocCli: string;
  DeveGerarDest: Boolean;
  vTotalPagos: Double;
  vTrocoCalculado: Double;
  vSomaProd: Double;
  vSomaDesc: Double;
  vSomaOutro: Double;
  vCalcProd: Double;
  DocEmit: string;
  TemPagamentoDinheiro: Boolean;

  // IBS/CBS/IS (somat�rios)
  vTotBC_CBS, vTotBC_IBS: Double;
  vTotIBSUF, vTotIBSMun, vTotIBS, vTotCBS: Double;

  // por item
  vBCItem_CBS, vBCItem_IBS: Double;
  vIBSUFItem, vIBSMunItem, vCBSItem: Double;

  // do PRODUTOESERVICO
  sDescProd: string;
  sCST_CBS, sCST_IBS: string;
  pCBS, pIBS: Double;
  pIBSUF, pIBSMun: Double;
  redCBS, redIBS: Double;
  sClassTrib: string;
  aplicaIS: Integer;
  pIS: Double;

  // base padr�o do item (antes de redu��es)
  vBaseItem: Double;
begin
  DM1.qryNFCE_M.Close;
  DM1.qryNFCE_M.Params[0].Value := StrToIntDef(StaticText2.Caption, 0);
  DM1.qryNFCE_M.Open;

  DM1.qryNFCE_D.Close;
  DM1.qryNFCE_D.Params[0].Value := DM1.qryNFCE_MCODIGO.Value;
  DM1.qryNFCE_D.Open;

  if DM1.qryNFCE_D.IsEmpty then
  begin
    ShowMessage('N�o Existe Produto Cadastrado Para Venda!' + sLineBreak +
                'V� na tela cadastro de produtos' + sLineBreak +
                'e marque a op��o Permitir Venda');
    Exit;
  end;

  try
    DM1.ACBrNFe1.NotasFiscais.Clear;

    with DM1.ACBrNFe1.NotasFiscais.Add.NFe do
    begin
      // -------- ide --------
      if DM1.qryConfigAMBIENTE.AsInteger = 0 then
        ide.tpAmb := taProducao
      else
        ide.tpAmb := taHomologacao;

      ide.cMunFG   := GEmitente.codigo_cidade;
      ide.modelo   := 65;
      ide.dEmi     := Now; // ACBr costuma preencher dhEmi conforme schema
      ide.serie    := ASerie;
      ide.nNF      := ANumero;
      ide.cNF      := DM1.qryNFCE_MCNF.AsInteger;
      ide.natOp    := 'Venda de Mercadoria';
      ide.indFinal := cfConsumidorFinal;
      ide.indPres  := pcPresencial;
      ide.procEmi  := peAplicativoContribuinte;
      ide.cUF      := GEmitente.codigo_uf;
      ide.tpImp    := tiNFCe;

      // ----- Emitente -----
      if (PARAMETRO.RAZAOSOCIAL <> '0') and (Trim(PARAMETRO.RAZAOSOCIAL) <> '') then
        Emit.xNome := StripAccentsUpper(Parametro.RAZAOSOCIAL)
      else if Trim(GEmitente.RazaoSocial) <> '' then
        Emit.xNome := StripAccentsUpper(GEmitente.RazaoSocial)
      else
        Emit.xNome := 'EMITENTE NAO IDENTIFICADO';

      if Trim(Emit.xNome) = '' then
        Emit.xNome := 'EMITENTE NAO IDENTIFICADO';

      Emit.CNPJCPF := SomenteNumeros(GEmitente.CPFCNPJ);
      Emit.IE      := SomenteNumeros(GEmitente.InscRG);
      Emit.xFant   := StripAccentsUpper(GEmitente.Fantasia);

      if GEmitente.Telefone <> ''    then Emit.EnderEmit.fone := SomenteNumeros(GEmitente.Telefone);
      if GEmitente.CEP <> ''         then Emit.EnderEmit.CEP  := StrToIntDef(SomenteNumeros(GEmitente.CEP),0);
      if GEmitente.Endereco <> ''    then Emit.EnderEmit.xLgr := StripAccentsUpper(GEmitente.Endereco);
      if GEmitente.Numero <> ''      then Emit.EnderEmit.nro  := StripAccentsUpper(GEmitente.Numero);
      if GEmitente.Complemento <> '' then Emit.EnderEmit.xCpl := StripAccentsUpper(GEmitente.Complemento);
      if GEmitente.Bairro <> ''      then Emit.EnderEmit.xBairro := StripAccentsUpper(GEmitente.Bairro);
      Emit.EnderEmit.cMun  := GEmitente.codigo_cidade;
      Emit.EnderEmit.xMun  := StripAccentsUpper(GEmitente.Cidade);
      Emit.EnderEmit.UF    := GEmitente.UF;
      Emit.EnderEmit.cPais := 1058;
      Emit.EnderEmit.xPais := 'BRASIL';

      Emit.IEST := '';
      Emit.IM   := SomenteNumeros(GEmitente.InscMunicipal);
      Emit.CNAE := SomenteNumeros(GEmitente.CNAE);

      if IsSimplesNacional then
        Emit.CRT := crtSimplesNacional
      else
        Emit.CRT := crtRegimeNormal;

      DocEmit := SomenteNumeros(GEmitente.CPFCNPJ);

      // ----- Destinat�rio -----
      DocCli  := SomenteNumeros(DM1.qryNFCE_MCPF_NOTA.AsString);
      if DocCli = '' then
        DocCli := SomenteNumeros(qryVendasCPF_NOTA.AsString);

      NomeCli := Trim(lblConsumidor.Caption);
      if (NomeCli = '') and (not DM1.qryNFCE_MID_CLIENTE.IsNull) then
      begin
        DM1.qryConsulta.Close;
        DM1.qryConsulta.SQL.Text := 'SELECT NOME FROM PESSOA WHERE ID=:ID';
        DM1.qryConsulta.Params[0].Value := DM1.qryNFCE_MID_CLIENTE.Value;
        DM1.qryConsulta.Open;
        if not DM1.qryConsulta.IsEmpty then
          NomeCli := DM1.qryConsulta.FieldByName('NOME').AsString;
        DM1.qryConsulta.Close;
      end;

      if (DocCli <> '') and (DocCli = DocEmit) then
        DocCli := '';

      DeveGerarDest := DocValidoCPFouCNPJ(DocCli);

      if DeveGerarDest then
      begin
        if Trim(NomeCli) = '' then
          NomeCli := NomeConsumidorPadrao;

        with Dest do
        begin
          CNPJCPF   := DocCli;
          xNome     := SanitizeNomeParaPattern(NomeCli);
          indIEDest := inNaoContribuinte;
          IE        := '';
        end;
      end;

      // -------- Itens --------
      NumItem := 0;
      vSomaProd  := 0;
      vSomaDesc  := 0;
      vSomaOutro := 0;

      // Totais IBS/CBS
      vTotBC_CBS := 0;
      vTotBC_IBS := 0;
      vTotIBSUF  := 0;
      vTotIBSMun := 0;
      vTotIBS    := 0;
      vTotCBS    := 0;

      DM1.qryNFCE_D.First;
      while not DM1.qryNFCE_D.Eof do
      begin
        Inc(NumItem);

        // Consulta produto + campos novos
        DM1.qryConsulta.Close;
        DM1.qryConsulta.SQL.Text :=
          'SELECT DESCRICAO, '+
          '       CLASS_TRIBUTARIA_NOVA, CST_CBS, ALIQ_CBS, RED_BASE_CBS, '+
          '       CST_IBS, ALIQ_IBS, RED_BASE_IBS, '+
          '       IS_APLICA, ALIQ_IMPOSTO_SELETIVO '+
          'FROM PRODUTOESERVICO WHERE ID = :ID';
        DM1.qryConsulta.ParamByName('ID').AsInteger := DM1.qryNFCE_DID_PRODUTO.AsInteger;
        DM1.qryConsulta.Open;

        if not DM1.qryConsulta.IsEmpty then
        begin
          sDescProd  := DM1.qryConsulta.FieldByName('DESCRICAO').AsString;
          sClassTrib := Trim(DM1.qryConsulta.FieldByName('CLASS_TRIBUTARIA_NOVA').AsString);

          sCST_CBS   := Trim(DM1.qryConsulta.FieldByName('CST_CBS').AsString);
          pCBS       := DM1.qryConsulta.FieldByName('ALIQ_CBS').AsFloat;
          redCBS     := DM1.qryConsulta.FieldByName('RED_BASE_CBS').AsFloat;

          sCST_IBS   := Trim(DM1.qryConsulta.FieldByName('CST_IBS').AsString);
          pIBS       := DM1.qryConsulta.FieldByName('ALIQ_IBS').AsFloat;
          redIBS     := DM1.qryConsulta.FieldByName('RED_BASE_IBS').AsFloat;

          aplicaIS   := DM1.qryConsulta.FieldByName('IS_APLICA').AsInteger;
          pIS        := DM1.qryConsulta.FieldByName('ALIQ_IMPOSTO_SELETIVO').AsFloat;
        end
        else
        begin
          sDescProd := 'PRODUTO NAO ENCONTRADO';
          sClassTrib := '';
          sCST_CBS := ''; pCBS := 0; redCBS := 0;
          sCST_IBS := ''; pIBS := 0; redIBS := 0;
          aplicaIS := 0; pIS := 0;
        end;

        DM1.qryConsulta.Close;

        with Det.Add do
        begin
          CodigoGTIN := ''; // se tiver GTIN, preencha aqui

          Prod.nItem := NumItem;
          Prod.cProd := DM1.qryNFCE_DID_PRODUTO.AsString;
          Prod.cEAN  := CodigoGTIN;

          Prod.xProd := StripAccentsUpper(sDescProd);

          Prod.NCM   := DM1.qryNFCE_DNCM.AsString;
          Prod.CFOP  := DM1.qryNFCE_DCFOP.AsString;
          Prod.uCom  := DM1.QRYNFCE_DUNIDADE.AsString;
          Prod.uTrib := DM1.QRYNFCE_DUNIDADE.AsString;

          Prod.qCom  := RoundABNT(DM1.QRYNFCE_DQTD.AsFloat, -4);
          Prod.qTrib := Prod.qCom;

          Prod.vUnCom  := RoundABNT(DM1.QRYNFCE_DPRECO.AsFloat, -2);
          Prod.vUnTrib := Prod.vUnCom;

          vCalcProd  := RoundABNT(Prod.qCom * Prod.vUnCom, -2);
          Prod.vProd := vCalcProd;

          Prod.vDesc  := RoundABNT(DM1.QRYNFCE_DVDESCONTO.AsFloat, -2);
          Prod.vOutro := RoundABNT(DM1.qryNFCE_DOUTROS.AsFloat, -2);

          if Prod.vDesc > Prod.vProd then
            Prod.vDesc := Prod.vProd;

          vSomaProd  := vSomaProd  + Prod.vProd;
          vSomaDesc  := vSomaDesc  + Prod.vDesc;
          vSomaOutro := vSomaOutro + Prod.vOutro;

          // -------- ICMS / PIS / COFINS --------
          Imposto.ICMS.orig := StrToOrig(vOK, Copy(DM1.QRYNFCE_DCST.Value, 1, 1));
          if not vOK then
            raise Exception.CreateFmt('C�digo origem "%s" inv�lida para o item "%s"',
              [Copy(DM1.QRYNFCE_DCST.Value, 1, 1), DM1.qryNFCE_DID_PRODUTO.AsString]);

          if IsSimplesNacional then
          begin
            Imposto.ICMS.CSOSN := StrToCSOSNIcms(vOK, DM1.QRYNFCE_DCSOSN.AsString);
            if not vOK then
              raise Exception.CreateFmt('CSOSN "%s" inv�lido para o item "%s"',
                [DM1.QRYNFCE_DCSOSN.AsString, DM1.qryNFCE_DID_PRODUTO.AsString]);
          end
          else
          begin
            Imposto.ICMS.CST := StrToCSTICMS(vOK, Copy(DM1.QRYNFCE_DCST.AsString, 2, 2));
            if not vOK then
              raise Exception.CreateFmt('CST "%s" inv�lido para o item "%s"',
                [Copy(DM1.QRYNFCE_DCST.AsString, 2, 2), DM1.qryNFCE_DID_PRODUTO.AsString]);

            Imposto.ICMS.pICMS := DM1.QRYNFCE_DALIQ_ICMS.AsFloat;
          end;

          // PIS
          Imposto.PIS.CST := StrToCSTPIS(vOK, DM1.QRYNFCE_DCST_PIS.AsString);
          if not vOK then
            raise Exception.CreateFmt('CST PIS "%s" inv�lido para o item "%s"',
              [DM1.QRYNFCE_DCST_PIS.AsString, DM1.qryNFCE_DID_PRODUTO.AsString]);

          Imposto.PIS.vBC  := Round2(DM1.QRYNFCE_DBASE_PIS_ICMS.AsFloat);

          // >>> Corre��o: pPIS normalmente � percentual (ex.: 1,65), N�O dividir por 100
          Imposto.PIS.pPIS := DM1.QRYNFCE_DALIQ_PIS_ICMS.AsFloat;

          // COFINS
          Imposto.COFINS.CST := StrToCSTCOFINS(vOK, DM1.QRYNFCE_DCST_COFINS.AsString);
          if not vOK then
            raise Exception.CreateFmt('CST COFINS "%s" inv�lido para o item "%s"',
              [DM1.QRYNFCE_DCST_COFINS.AsString, DM1.qryNFCE_DID_PRODUTO.AsString]);

          Imposto.COFINS.vBC := Round2(DM1.QRYNFCE_DBASE_COFINS_ICMS.AsFloat);

          // >>> Corre��o: pCOFINS normalmente � percentual (ex.: 7,60), N�O dividir por 100
          Imposto.COFINS.pCOFINS := DM1.QRYNFCE_DALIQ_COFINS_ICMS.AsFloat;

          // -------- IBS/CBS/IS (se seu ACBr suportar) --------
          // Base �comum� antes de redu��es
          vBaseItem := Round2(Prod.vProd - Prod.vDesc + Prod.vOutro);
          vBaseItem := NonNegative(vBaseItem);

          // Calcula BC separada por imposto (evita �dupla redu��o�)
          vBCItem_CBS := vBaseItem;
          if redCBS > 0 then
            vBCItem_CBS := Round2(vBCItem_CBS * (1 - (redCBS/100)));
          vBCItem_CBS := NonNegative(vBCItem_CBS);

          vBCItem_IBS := vBaseItem;
          if redIBS > 0 then
            vBCItem_IBS := Round2(vBCItem_IBS * (1 - (redIBS/100)));
          vBCItem_IBS := NonNegative(vBCItem_IBS);

          // Voc� tem ALIQ_IBS ��nica�: vou alocar em UF e zerar Munic�pio (como voc� j� fazia)
          pIBSUF  := pIBS;
          pIBSMun := 0;

          vIBSUFItem  := Round2(vBCItem_IBS * (pIBSUF/100));
          vIBSMunItem := 0;
          vCBSItem    := Round2(vBCItem_CBS * (pCBS/100));

          {$IF Declared(TIBSCBS)}
          begin
            with Imposto.IBSCBS do
            begin
              // Ajuste CST/cClassTrib conforme sua regra fiscal real
              // Se voc� tiver fun��es StrTo... no seu ACBr, use-as; se n�o, defina um default coerente.
              // Abaixo fica �safe default� para n�o quebrar:
              {$IF Declared(StrToCSTIBSCBS)}
                if sCST_CBS <> '' then
                  CST := StrToCSTIBSCBS(sCST_CBS)
                else if sCST_IBS <> '' then
                  CST := StrToCSTIBSCBS(sCST_IBS)
                else
                  CST := cst000;
              {$ELSE}
                CST := cst000;
              {$IFEND}

              {$IF Declared(StrTocClassTrib)}
                if sClassTrib <> '' then
                  cClassTrib := StrTocClassTrib(sClassTrib)
                else
                  cClassTrib := ct000001;
              {$ELSE}
                // fallback
              {$IFEND}

              // Se o seu objeto suportar bases separadas, use-as; se n�o, use a mesma (vBaseItem)
              gIBSCBS.vBC := Round2(vBaseItem);

              // IBS UF/Mun
              gIBSCBS.gIBSUF.pIBSUF := pIBSUF;
              gIBSCBS.gIBSUF.vIBSUF := vIBSUFItem;

              gIBSCBS.gIBSMun.pIBSMun := pIBSMun;
              gIBSCBS.gIBSMun.vIBSMun := vIBSMunItem;

              // CBS
              gIBSCBS.gCBS.pCBS := pCBS;
              gIBSCBS.gCBS.vCBS := vCBSItem;
            end;

            vTotBC_CBS := vTotBC_CBS + vBCItem_CBS;
            vTotBC_IBS := vTotBC_IBS + vBCItem_IBS;

            vTotIBSUF  := vTotIBSUF  + vIBSUFItem;
            vTotIBSMun := vTotIBSMun + vIBSMunItem;
            vTotIBS    := vTotIBS    + vIBSUFItem + vIBSMunItem;
            vTotCBS    := vTotCBS    + vCBSItem;
          end;
          {$IFEND}

          {$IF Declared(TIS)}
          if aplicaIS = 1 then
          begin
            // Ajuste conforme a estrutura do seu ACBr (nomes podem variar)
            Imposto.IS.vBC := vBaseItem;
            Imposto.IS.pIS := pIS;
            Imposto.IS.vIS := Round2(Imposto.IS.vBC * (pIS/100));
          end;
          {$IFEND}
        end;

        DM1.qryNFCE_D.Next;
      end;

      // -------- Totais --------
      Total.ICMSTot.vBC     := Round2(DM1.qryNFCE_MBASEICMS.AsFloat);
      Total.ICMSTot.vICMS   := Round2(DM1.qryNFCE_MTOTALICMS.AsFloat);
      Total.ICMSTot.vProd   := Round2(vSomaProd);
      Total.ICMSTot.vDesc   := Round2(vSomaDesc);
      Total.ICMSTot.vPIS    := Round2(DM1.qryNFCE_MTOTALICMSPIS.AsFloat);
      Total.ICMSTot.vCOFINS := Round2(DM1.qryNFCE_MTOTALICMSCOFINS.AsFloat);
      Total.ICMSTot.vOutro  := Round2(vSomaOutro);
      Total.ICMSTot.vNF     := Round2(Total.ICMSTot.vProd - Total.ICMSTot.vDesc + Total.ICMSTot.vOutro);

      if Parametro.VALOR_APROX_NFE then
        Total.ICMSTot.vTotTrib := Round2(Total.ICMSTot.vICMS + Total.ICMSTot.vPIS + Total.ICMSTot.vCOFINS)
      else
        Total.ICMSTot.vTotTrib := 0;

      Transp.modFrete := mfSemFrete;

      // Totais IBS/CBS (se existir no seu ACBr)
      {$IF Declared(TIBSCBSTot)}
      begin
        // Aten��o: os nomes reais podem variar conforme seu ACBr.
        // Ajuste aqui depois de compilar e ver o autocomplete.
        Total.IBSCBSTot.vBCIBSCBS := Round2(vTotBC_CBS + vTotBC_IBS);

        Total.IBSCBSTot.gIBS.vIBS := Round2(vTotIBS);
        Total.IBSCBSTot.gIBS.gIBSUFTot.vIBSUF   := Round2(vTotIBSUF);
        Total.IBSCBSTot.gIBS.gIBSMunTot.vIBSMun := Round2(vTotIBSMun);

        Total.IBSCBSTot.gCBS.vCBS := Round2(vTotCBS);

        // Total �novo�
        Total.vNFTot := Round2(Total.ICMSTot.vNF);
      end;
      {$IFEND}

      // -------- Pagamentos --------
      xobs := '';
      vTotalPagos := 0;
      TemPagamentoDinheiro := False;

      pag.Clear;

      if ComboBox1.ItemIndex = 0 then
      begin
        if not DM1.cdsPagto.Active then
        begin
          try
            DM1.cdsPagto.Open;
          except
            DM1.cdsPagto.CreateDataSet;
          end;
        end;

        DM1.cdsPagto.First;
        while not DM1.cdsPagto.Eof do
        begin
          if DM1.cdsPagtoVALOR.AsFloat > 0 then
          begin
            vTotalPagos := vTotalPagos + DM1.cdsPagtoVALOR.AsFloat;

            with pag.Add do
            begin
              indPag := ipVista;

              if DM1.cdsPagtoTIPO.AsString <> '' then
                ChTipo := UpCase(DM1.cdsPagtoTIPO.AsString[1])
              else
                ChTipo := #0;

              if SameText(StripAccentsUpper(DM1.cdsPagtoDESCRICAO.AsString), 'PIX') then
              begin
                {$IF Declared(fpPIX)}
                  tPag := fpPIX;
                {$ELSE}
                  tPag := fpDinheiro;
                {$IFEND}
                xobs := xobs + ' PAGAMENTO EM PIX: ' + FormatFloat('0.00', DM1.cdsPagtoVALOR.AsFloat);
              end
              else
              begin
                case ChTipo of
                  'D': tPag := fpDinheiro;
                  'Q': tPag := fpCheque;
                  'C': tPag := fpCartaoCredito;
                  'E': tPag := fpCartaoDebito;
                  'L': tPag := fpCreditoLoja;
                  'O': tPag := fpDinheiro;
                else
                  tPag := fpDinheiro;
                end;

                xobs := xobs + ' PAGAMENTO: ' +
                        StripAccentsUpper(DM1.cdsPagtoDESCRICAO.AsString) + ' = ' +
                        FormatFloat('0.00', DM1.cdsPagtoVALOR.AsFloat);
              end;

              vPag := Round2(DM1.cdsPagtoVALOR.AsFloat);
              xPag := '';

              if (tPag = fpDinheiro) then
                TemPagamentoDinheiro := True;

              if (tPag = fpCartaoCredito) or (tPag = fpCartaoDebito) then
                begin
                  // --- Integra��o do pagamento (ENUM) ---
                  {$IF Declared(tiNaoIntegrado)}
                    tpIntegra := tiNaoIntegrado;
                  {$ELSEIF Declared(tiNaoIntegradoPagamento)}
                    tpIntegra := tiNaoIntegradoPagamento;
                  {$ELSE}
                    // fallback: 2 = n�o integrado (cast pro tipo ENUM que seu ACBr usa)
                    tpIntegra := TtpIntegra(2);
                  {$IFEND}

                  // --- Bandeira (ENUM) ---
                  {$IF Declared(cbOutras)}
                    tBand := cbOutras;
                  {$ELSEIF Declared(bcOutras)}
                    tBand := bcOutras;
                  {$ELSE}
                    // fallback: 99 = outras (cast pro tipo ENUM que seu ACBr usa)
                    tBand := TpcnBandeiraCartao(99);
                  {$IFEND}

                  cAut := '000000';
               // end;
              end;
            end;
          end;

          DM1.cdsPagto.Next;
        end;
      end
      else
      begin
        vTotalPagos := Total.ICMSTot.vNF;

        with pag.Add do
        begin
          {$IF Declared(ipPrazo)}
            indPag := ipPrazo;
          {$ELSE}
            indPag := ipVista;
          {$IFEND}

          tPag := fpCreditoLoja;
          vPag := Round2(Total.ICMSTot.vNF);
          xPag := '';
        end;

        xobs := xobs + ' PAGAMENTO A PRAZO (CREDITO LOJA): ' + FormatFloat('0.00', Total.ICMSTot.vNF);
      end;

      if pag.Count = 0 then
      begin
        with pag.Add do
        begin
          indPag := ipVista;
          tPag   := fpDinheiro;
          vPag   := Round2(Total.ICMSTot.vNF);
          xPag   := '';
        end;

        vTotalPagos := Total.ICMSTot.vNF;
        TemPagamentoDinheiro := True;
        xobs := xobs + ' (AUTO) PAGAMENTO DINHEIRO: ' + FormatFloat('0.00', Total.ICMSTot.vNF);
      end;

      // Troco
      vTrocoCalculado := Round2(vTotalPagos - Total.ICMSTot.vNF);
      if (TemPagamentoDinheiro) and (vTrocoCalculado > 0) then
        pag.vTroco := vTrocoCalculado
      else
        pag.vTroco := 0;

      xobs := xobs + ' | CLIENTE: ' + StripAccentsUpper(lblConsumidor.Caption) +
                     ' CPF/CNPJ: ' + StripAccentsUpper(lb_CpfCnpj.Caption);

      infAdic.infCpl := xobs + sLineBreak + ' * OBRIGADO PELA PREFERENCIA! * ';

      // -------- Gera��o/Envio --------
      try
        DM1.ACBrNFe1.NotasFiscais.GerarNFe;
        DM1.ACBrNFe1.NotasFiscais.Assinar;
        if DM1.ACBrNFe1.Enviar(1, False, True) then
          sTransmitida;
      except
        on e: Exception do
        begin
          ShowMessage(e.Message);
          Exit;
        end;
      end;
    end;

  except
    on e: Exception do
      raise Exception.Create(e.Message);
  end;
end;



procedure TFbalcao.EnviarCFe(const ASerie, ANumero: Integer);
begin
  try
    DM1.AcbrSAT1.EnviarDadosVenda;
  except
    on e: Exception do
    begin
      raise Exception.CreateFmt('Ocorreu o seguinte erro ao tentar enviar o CF-e:' + sLineBreak + e.Message + sLineBreak + sLineBreak + '%d - %s', [DM1.AcbrSAT1.Resposta.codigoDeErro, DM1.AcbrSAT1.Resposta.mensagemRetorno]);
    end;
  end;
  if DM1.AcbrSAT1.Resposta.codigoDeRetorno = 6000 then
  begin
    try
      DM1.ACBrSATExtratoFortes1.LarguraBobina := Parametro.LarguraBobina;
      DM1.ACBrSATExtratoFortes1.MARGEMDIREITA := Parametro.MARGEMDIREITA;
      DM1.ACBrSATExtratoFortes1.MARGEMESQUERDA := Parametro.MARGEMESQUERDA;
      if Parametro.IMPRIMIR_CUPOM then
        DM1.AcbrSAT1.ImprimirExtrato
      else
        iF MessageDlg('DESEJA IMPRIMIR O CUPOM?', mtconfirmation, [mbYes, mbNo], 0) = mrYes then
          DM1.AcbrSAT1.ImprimirExtrato;
    except
      on e: Exception do
        raise Exception.Create(e.Message);
    end;
    GravarCFe(ASerie, ANumero, DM1.AcbrSAT1.CFe.ide.nserieSAT, DM1.AcbrSAT1.CFe.ide.nCFe, OnlyNumber(DM1.AcbrSAT1.CFe.infCFe.id), '', DM1.AcbrSAT1.CFe.ide.dEmi + DM1.AcbrSAT1.CFe.ide.hEmi, DM1.AcbrSAT1.CFe.AsXMLString);
    if Parametro.VALE_PRESENTE_BALCAO then
       valepresente;
  end
  else
    raise Exception.CreateFmt('%d - %s', [DM1.AcbrSAT1.Resposta.codigoDeErro, DM1.AcbrSAT1.Resposta.mensagemRetorno]);
end;
function TFbalcao.GravarCFe(const ASerie, ANumero, ASerieSat, ANumeroSat: Integer; const AChave, ANumeroProtocolo: String; const ADataHoraRecto: TDateTime; const AXML: String): Boolean;
begin
  if not(DM1.qryNFCE_M.State in dsEditModes) then
    DM1.qryNFCE_M.Edit;
  DM1.qryNFCE_MPROTOCOLO.Value := ANumeroProtocolo;
  DM1.qryNFCE_MXML.Value := AXML;
  DM1.qryNFCE_MCHAVE.Value := AChave;
  DM1.qryNFCE_MSAT_NUMERO_CFE.Value := ANumeroSat;
  DM1.qryNFCE_MSAT_NUMERO_SERIE.AsInteger := ASerieSat;
  DM1.qryNFCE_MFLAG.Value := 'N';
  DM1.qryNFCE_MABERTO.Value := 'N';
  DM1.qryNFCE_MSITUACAO.Value := 'T';
  DM1.qryNFCE_MDATA_EMISSAO.Value := ADataHoraRecto;
  DM1.qryNFCE_MDATA_SAIDA.Value := ADataHoraRecto;
  DM1.qryNFCE_MHORA_EMISSAO.Value := ADataHoraRecto;
  DM1.qryNFCE_MHORA_SAIDA.Value := ADataHoraRecto;
  DM1.qryNFCE_MFK_VENDA.Value := StrToIntDef(StaticText2.Caption, 0);
  DM1.qryNFCE_M.Post;
  if DM1.qryNFCE_M.Transaction.Active then
    DM1.qryNFCE_M.Transaction.Commit;
end;
procedure TFbalcao.imgImpClick(Sender: TObject);
var
  InputString: string;
begin
  PostMessage(Handle, InputBoxMessage, 0, 0);
  InputString := InputBox('Senha', 'Digite a senha', '');
  if InputString = '159753' then
  begin
    if fimp = nil then
      fimp := Tfimp.Create(Application);
    RLPrinter.PrinterName := Parametro.impressora;
    fimp.RLReport10.PrintDialog := false;
    fimp.RLReport10.Print;
    fimp.Release;
    fimp := nil;
    Fbalcao.SetFocus;
  end
  else
  begin
    ShowMessage('Senha inv�lida');
  end;
end;

procedure TFbalcao.ImportaPedido;
var
  I: Integer;
begin
  try
    // # Solicita se o cliente quer algum documento no cupom
    SolicitaCPF_CNPJ_CUPOM;
//    SolicitaNOME_RAZAO_CUPOM;
    qryItem.DisableControls;
    // Garante que a query de itens esteja aberta
    if qryItem.Active then
      qryItem.Close;
    qryItem.Params[0].AsString := StaticText2.Caption;
    qryItem.Open;

    // # Importa cabecalho do pedido
    DM1.qryNFCE_M.Close;
    DM1.qryNFCE_M.Params[0].Value := StrToIntDef(StaticText2.Caption, 0);
    DM1.qryNFCE_M.Open;

    if DM1.qryNFCE_M.IsEmpty then
    begin
      DM1.qryNFCE_M.Insert;
      DM1.qryNFCE_MSERIE.Value  := DM1.qryTerminalSERIE.Value;
      DM1.qryNFCE_MCODIGO.Value := DM1.Numerador('NFCE_MASTER', 'CODIGO', 'N', '', '');

      // *** N�O GERAR N�MERO/CNF AQUI ***
      DM1.qryNFCE_MNUMERO.Clear;
      DM1.qryNFCE_MCNF.Clear;

      DM1.qryNFCE_MMODELO.Value := '65';
      if TipoDocAtual=tdCFe then
        DM1.qryNFCE_MMODELO.Value := '59';
      DM1.qryNFCE_MSITUACAO.Value := 'G';
      DM1.qryNFCE_MFK_VENDA.Value := StrToIntDef(qryVendasNOTA.AsString, 0);
    end
    else
      DM1.qryNFCE_M.Edit;

    DM1.qryNFCE_MFKEMPRESA.Value := GEmitente.IDEmitente;
    DM1.qryNFCE_MDATA_EMISSAO.Value := Date;
    DM1.qryNFCE_MDATA_SAIDA.Value   := Date;
    DM1.qryNFCE_MDINHEIRO.AsFloat   :=
      RoundTo(qryVendasDINHEIRO.AsFloat - qryVendasDESCONTO.AsFloat, -2);
    DM1.qryNFCE_MOBSERVACOES.Value  := qryVendasOBS.Value;

    if DM1.qryNFCE_MID_CLIENTE.IsNull then
      DM1.qryNFCE_MID_CLIENTE.Value := qryVendasCLIENTE.Value;

    DM1.qryNFCE_MFK_USUARIO.Value   := qryVendasOPERADOR.Value;
    DM1.qryNFCE_MFK_CAIXA.Value     := StrToIntDef(DM1.TERMINAL, 1);
    DM1.qryNFCE_MSERIE.Value        := DM1.qryTerminalSERIE.Value;
    DM1.qryNFCE_MFK_VENDEDOR.Value  := qryVendasVENDEDOR.Value;
    DM1.qryNFCE_MCPF_NOTA.Value     := FCPF_CNPJ;
//  DM1.qryNFCE_MNOME_NOTA.Value   := FNOME_RAZAO;

    DM1.qryNFCE_MSUBTOTAL.AsFloat :=
      qryVendasTOTAL.AsFloat + qryVendasDESCONTO.AsFloat - qryVendasACRESCIMO.AsFloat;
    DM1.qryNFCE_MOUTROS.AsFloat    := qryVendasACRESCIMO.AsFloat;
    DM1.qryNFCE_MDESCONTO.AsFloat  := qryVendasDESCONTO.AsFloat;
    DM1.qryNFCE_MTOTAL.AsFloat     := qryVendasTOTAL.AsFloat;
    DM1.qryNFCE_MTROCO.AsFloat     := qryVendasTROCO.AsFloat;

    DM1.qryNFCE_M.Post;
    if DM1.qryNFCE_M.Transaction.Active then
      DM1.qryNFCE_M.Transaction.Commit;

    // Reabre o MASTER j� gravado
    DM1.qryNFCE_M.Close;
    DM1.qryNFCE_M.Params[0].Value := StrToIntDef(StaticText2.Caption, 0);
    DM1.qryNFCE_M.Open;

    // # Apaga itens NFC-e antigos desta venda
    DM1.qryExecute.Close;
    DM1.qryExecute.SQL.Text :=
      'delete from nfce_detalhe where fkvenda = :fk';
    DM1.qryExecute.Params[0].Value := DM1.qryNFCE_MCODIGO.Value;
    DM1.qryExecute.ExecSQL;

    // # Itens
    DM1.qryNFCE_D.Close;
    DM1.qryNFCE_D.Params[0].Value := DM1.qryNFCE_MCODIGO.Value;
    DM1.qryNFCE_D.Open;

    I := 1;

    // garante (de novo) que a qryItem est� ativa antes de usar
    if not qryItem.Active then
    begin
      qryItem.Params[0].AsString := StaticText2.Caption;
      qryItem.Open;
    end;

    qryItem.First;
    while not qryItem.Eof do
    begin
      qryProd.Close;
      qryProd.ParamByName('CODIGO_PRODUTO').AsString := qryItemCODIGO.AsString;
      qryProd.Open;

      // Gera c�digo do detalhe
      qryConsulta.Close;
      qryConsulta.SQL.Text :=
        'SELECT GEN_ID(NFCE_DETALHE_GEN, 1) AS CODIGO FROM RDB$DATABASE';
      qryConsulta.Open;

      DM1.qryNFCE_D.Insert;
      DM1.QRYNFCE_DCODIGO.Value     := qryConsulta.FieldByName('CODIGO').AsInteger;
      DM1.QRYNFCE_DFKVENDA.Value    := DM1.qryNFCE_MCODIGO.Value;
      DM1.qryNFCE_DID_PRODUTO.Value := qryItemCODIGO.Value;
      DM1.qryNFCE_DITEM.Value       := I;
      DM1.QRYNFCE_DCOD_BARRA.Value  := qryProdCODIGOBARRA.Value;
      DM1.qryNFCE_DNCM.Value        := qryProdNCM.Value;
      DM1.qryNFCE_DCFOP.Value       := qryProdCFOP.Value;
      DM1.QRYNFCE_DCST.Value        := qryProdCST_ORIGEM.Value + qryProdCST.Value;
      DM1.QRYNFCE_DCST_PIS.Value    := qryProdCST_PIS.Value;
      DM1.QRYNFCE_DCST_COFINS.Value := qryProdCST_COFINS.Value;
      DM1.QRYNFCE_DCSOSN.Value      := qryProdCSOSN.Value;
      DM1.QRYNFCE_DCEST.Value       := qryProdCEST.Value;

      DM1.QRYNFCE_DQTD.Value          := qryItemQTD.AsFloat;
      DM1.QRYNFCE_DPRECO.AsFloat      := qryItemPRECO.AsFloat;
      DM1.QRYNFCE_DVALOR_ITEM.AsFloat := qryItemTOTAL.AsFloat;
      DM1.QRYNFCE_DTOTAL.AsFloat      := qryItemTOTAL.AsFloat;
      DM1.QRYNFCE_DUNIDADE.Value      := qryItemUND.Value;

      DM1.QRYNFCE_DVDESCONTO.AsFloat :=
        qryItemDESCONTO.AsFloat + qryItemDESCONTO1.AsFloat;
      DM1.qryNFCE_DOUTROS.AsFloat    := qryItemACRESCIMO.AsFloat;

      // ICMS
      DM1.QRYNFCE_DALIQ_ICMS.AsFloat := qryProdICMS.Value;
      DM1.qryNFCE_DBASE_ICMS.AsFloat := 0;
      if DM1.QRYNFCE_DALIQ_ICMS.AsFloat > 0 then
        DM1.qryNFCE_DBASE_ICMS.AsFloat := qryItemTOTAL.AsFloat;

      DM1.qryNFCE_DVALOR_ICMS.AsFloat :=
        SimpleRoundTo((qryProdICMS.AsFloat * qryItemTOTAL.AsFloat) / 100, -2);

      // COFINS
      DM1.QRYNFCE_DALIQ_COFINS_ICMS.AsFloat := qryProdALIQ_COFINS.Value;
      DM1.QRYNFCE_DBASE_COFINS_ICMS.AsFloat := 0;
      if DM1.QRYNFCE_DALIQ_COFINS_ICMS.AsFloat > 0 then
        DM1.QRYNFCE_DBASE_COFINS_ICMS.AsFloat := qryItemTOTAL.AsFloat;

      DM1.qryNFCE_DVALOR_COFINS_ICMS.AsFloat :=
        SimpleRoundTo((qryProdALIQ_COFINS.AsFloat * qryItemTOTAL.AsFloat / 100), -2);

      // PIS
      DM1.QRYNFCE_DALIQ_PIS_ICMS.Value := qryProdALIQ_PIS.Value;
      DM1.QRYNFCE_DBASE_PIS_ICMS.Value := 0;
      if DM1.QRYNFCE_DALIQ_PIS_ICMS.Value > 0 then
        DM1.QRYNFCE_DBASE_PIS_ICMS.Value := qryItemTOTAL.AsFloat;

      DM1.qryNFCE_DVALOR_PIS_ICMS.Value :=
        SimpleRoundTo((qryProdALIQ_PIS.Value * qryItemTOTAL.AsFloat / 100), -2);

      // ISS (zera)
      DM1.QRYNFCE_DBASE_ISS.Value  := 0;
      DM1.QRYNFCE_DALIQ_ISS.Value  := 0;
      DM1.QRYNFCE_DVALOR_ISS.Value := 0;

      // IBPT � tributos aproximados
      qryIBPT.Close;
      qryIBPT.Params[0].Value := qryProdNCM.Value;
      qryIBPT.Open;

      if qryIBPT.IsEmpty then
      begin
        DM1.QRYNFCE_DTRIB_MUN.AsFloat := 0;
        DM1.QRYNFCE_DTRIB_EST.AsFloat := 0;
        DM1.QRYNFCE_DTRIB_FED.AsFloat := 0;
        DM1.QRYNFCE_DTRIB_IMP.AsFloat := 0;
      end
      else
      begin
        DM1.QRYNFCE_DTRIB_MUN.AsFloat :=
          SimpleRoundTo(qryIBPTMUNICIPAL.Value * qryItemTOTAL.AsFloat / 100, -2);
        DM1.QRYNFCE_DTRIB_EST.AsFloat :=
          SimpleRoundTo(qryIBPTESTADUAL.Value * qryItemTOTAL.AsFloat / 100, -2);
        DM1.QRYNFCE_DTRIB_FED.AsFloat :=
          SimpleRoundTo(qryIBPTNACIONALFEDERAL.Value * qryItemTOTAL.AsFloat / 100, -2);
        DM1.QRYNFCE_DTRIB_IMP.AsFloat :=
          SimpleRoundTo(qryIBPTIMPORTADOSFEDERAL.Value * qryItemTOTAL.AsFloat / 100, -2);
      end;

      DM1.qryNFCE_D.Post;
      Inc(I);
      qryItem.Next;
    end;

    // Commit dos itens salvos
    if DM1.qryNFCE_D.Transaction.Active then
      DM1.qryNFCE_D.Transaction.Commit;

    // Atualiza os totais do cabe�alho da nota
    qrySomaNFCe.Close;
    qrySomaNFCe.Params[0].Value := DM1.qryNFCE_MCODIGO.Value;
    qrySomaNFCe.Open;

    DM1.qryNFCE_M.Edit;
    DM1.qryNFCE_MBASEICMS.Value        := SimpleRoundTo(qrySomaNFCeBASE_ICMS.AsFloat, -2);
    DM1.qryNFCE_MTOTALICMS.Value       := SimpleRoundTo(qrySomaNFCeVALOR_ICMS.AsFloat, -2);
    DM1.qryNFCE_MBASEISS.Value         := SimpleRoundTo(qrySomaNFCeBASE_ISS.AsFloat, -2);
    DM1.qryNFCE_MTOTALISS.Value        := SimpleRoundTo(qrySomaNFCeVALOR_ISS.AsFloat, -2);
    DM1.qryNFCE_MBASEICMSPIS.Value     := SimpleRoundTo(qrySomaNFCeBASE_PIS_ICMS.AsFloat, -2);
    DM1.qryNFCE_MTOTALICMSPIS.Value    := SimpleRoundTo(qrySomaNFCeVALOR_PIS_ICMS.AsFloat, -2);
    DM1.qryNFCE_MBASEICMSCOF.Value     := SimpleRoundTo(qrySomaNFCeBASE_COF_ICMS.AsFloat, -2);
    DM1.qryNFCE_MTOTALICMSCOFINS.Value := SimpleRoundTo(qrySomaNFCeVALOR_COF_ICMS.AsFloat, -2);
    DM1.qryNFCE_MTRIB_MUN.Value        := SimpleRoundTo(qrySomaNFCeTOTALMUN.AsFloat, -2);
    DM1.qryNFCE_MTRIB_IMP.Value        := SimpleRoundTo(qrySomaNFCeTOTALIMP.AsFloat, -2);
    DM1.qryNFCE_MTRIB_EST.Value        := SimpleRoundTo(qrySomaNFCeTOTALEST.AsFloat, -2);
    DM1.qryNFCE_MTRIB_FED.Value        := SimpleRoundTo(qrySomaNFCeTOTALFED.AsFloat, -2);

    DM1.qryNFCE_MSUBTOTAL.Value :=
      SimpleRoundTo(
        qrySomaNFCeTOTAL.AsFloat +
        qrySomaNFCeDESCONTOS.AsFloat -
        qrySomaNFCeOUTROS.AsFloat,
        -2
      );

    DM1.qryNFCE_MDESCONTO.Value := SimpleRoundTo(qrySomaNFCeDESCONTOS.AsFloat, -2);
    DM1.qryNFCE_MOUTROS.Value   := SimpleRoundTo(qrySomaNFCeOUTROS.AsFloat, -2);
    DM1.qryNFCE_MTOTAL.Value    := qrySomaNFCeTOTAL.AsFloat;
    DM1.qryNFCE_MTROCO.Value    := rTROCO;

    DM1.qryNFCE_M.Post;
    if DM1.qryNFCE_M.Transaction.Active then
      DM1.qryNFCE_M.Transaction.Commit;
    // DM1.TRANS2.Commit;
  finally
    qryItem.EnableControls;
  end;
end;


procedure TFbalcao.GravarRecebimento(ACodFormaPagto, AMoeda: Integer; AValor: Double);
var
  lCodFormPagto: Integer;
begin
  try
    lCodFormPagto := ACodFormaPagto;
    if (ACodFormaPagto = 0) then
    begin
      qryConsulta.Close;
      qryConsulta.SQL.Clear;
      qryConsulta.SQL.Text := 'SELECT ID FROM FORMA_PAGAMENTO WHERE MOEDA = :MOEDA';
      qryConsulta.ParamByName('MOEDA').AsInteger := AMoeda;
      qryConsulta.open;
      lCodFormPagto := qryConsulta.FieldByName('ID').AsInteger;
    end;
    qryTMPReceb.ParamByName('ID_FORMA_PAGAMENTO').AsInteger := lCodFormPagto;
    qryTMPReceb.ParamByName('NOTA').AsString := StaticText2.Caption;
    qryTMPReceb.ParamByName('N_CAIXA').AsInteger := StrToIntDef(DM1.TERMINAL, 0);
    qryTMPReceb.ParamByName('VALOR').AsFloat := AValor;
    qryTMPReceb.ParamByName('TROCO').AsFloat := 0;
    qryTMPReceb.ExecSQL;
  Except
    on e: Exception do
    begin
      if qryTMPReceb.Transaction.Active then
        qryTMPReceb.Transaction.Rollback;
      MessageDlgPT('Erro ao Gravar Recebimento' + #1013 + 'Erro:' + e.Message, mtError, [mbOK], 0);
    end;
  end;
end;

procedure TFbalcao.SelecionaMetodoPagto;
var
  Msg: string;
  lLimpaVenda: Boolean;
begin
  Especie := 'DINHEIRO';
  if listMetodoPagto.ItemIndex <> 0 then
    Especie := 'CARTEIRA';
  FMetodoPagto := listMetodoPagto.Items.Strings[listMetodoPagto.ItemIndex];

//   if Gravar_Venda(lLimpaVenda) then
//    begin
//    if cancela_desmembra = 1 then
//    begin
//    Atualiza_Valores_Tela;
//    Exit;
//    end
//    else
//    Msg := 'Pedido efetuado com Sucesso.';
//    end
//    else
//    if lLimpaVenda then
//    Msg := 'Venda n�o efetuada, favor contatar o suporte.';


  if lLimpaVenda then
  begin
    MessageDlgPT(Msg, mtInformation, [mbOK], 0);
    limpa;
    limpa;
    Fbalcao.SetFocus;
    // Ctrltela(False);
    ShowHidePanel(pnlFormaPgto, false);
  end;
end;

procedure TFbalcao.selecionar_item;
begin
  qryProdItem.Close;
  qryProdItem.SQL.Clear;
  qryProdItem.SQL.add('select id , prod_id , qtd , valor from proditens where prod_id = :codigo ');
  qryProdItem.ParamByName('codigo').AsInteger := qryProduto.FieldByName('id').AsInteger;
  qryProdItem.open;
  if not qryProdItem.IsEmpty then
  begin
    frmselecionarItem := TfrmselecionarItem.Create(Application);
    try
      frmselecionarItem.sit := '1';
      frmselecionarItem.cod_produto := qryProduto.FieldByName('id').AsInteger;
      frmselecionarItem.showmodal;
    except
      FreeAndNil(frmselecionarItem);
    end;
  end;
end;

procedure TFbalcao.ShowHidePanel(Sender: TPanel; Isvisible: Boolean);
begin
  Sender.Visible := false;
  if Isvisible then
  begin
    Sender.Top := (pnlDesktop.Height div 2) - (Sender.Height div 2);
    Sender.Left := (pnlDesktop.Width div 2) - (Sender.Width div 2);
    Sender.Visible := Isvisible;
  end;
end;
procedure TFbalcao.SolicitaCPF_CNPJ_CUPOM;
begin
  if lb_CpfCnpj.Caption = '' then
  FCPF_CNPJ := ''
  else
  FCPF_CNPJ := lb_CpfCnpj.Caption;
  while true do
  begin
    if not InputQuery('CPF/CNPJ na nota ?', 'CPF/CNPJ na nota ? (Somente n�meros)', FCPF_CNPJ) then
      break;
    if Trim(FCPF_CNPJ) <> '' then
    begin
      FCPF_CNPJ := OnlyCNPJorCPF(FCPF_CNPJ);
      if Trim(FCPF_CNPJ) <> '' then
        break
      else
        if not MsgInterrogacao('CPF/CNPJ inv�lido.', 'Gostaria de informar um documento v�lido?') then
          break;
    end
    else
      break;
  end;
end;

procedure TFbalcao.SolicitaNOME_RAZAO_CUPOM;
begin
  FNOME_RAZAO := '';
  while true do
  begin
    if not InputQuery('NOME/RAZ�O SOCIAL na nota ?', 'NOME/RAZ�O SOCIAL na nota ? (Sem Acentos e caracteres especiais)', FNOME_RAZAO) then
      break;
//    if Trim(FCPF_CNPJ) <> '' then
//    begin
//      FCPF_CNPJ := OnlyCNPJorCPF(FCPF_CNPJ);
//      if Trim(FCPF_CNPJ) <> '' then
//        break
//      else
//        if not MsgInterrogacao('CPF/CNPJ inv�lido.', 'Gostaria de informar um documento v�lido?') then
//          break;
//    end
//    else
//      break;
  end;
end;
procedure TFbalcao.AbreFormaPagamento;
begin
  ShowHidePanel(pnlFormaPgto, true);
  listMetodoPagto.ItemIndex := Parametro.formapagamento;
  if listMetodoPagto.CanFocus then
    listMetodoPagto.SetFocus;
end;
procedure TFbalcao.Limite;
var
  v1, v2, v3: real;
begin
  v1 := 0;
  v2 := 0;
  v3 := 0;
  if Label9.Caption <> '0' then
  begin
    qryLimite.Close;
    qryLimite.SQL.Text := 'select limite from clientes where id = :d0';
    qryLimite.ParamByName('d0').AsInteger := StrToIntDef(Label9.Caption, 0);
    qryLimite.open;
    v1 := qryLimite.FieldByName('limite').AsFloat;
    qryLimite.Close;
    qryLimite.SQL.Text := 'select sum(valor)as valor from receber where codigo = :d0 and valor_recebido = 0 ';
    qryLimite.ParamByName('d0').AsInteger := StrToIntDef(Label9.Caption, 0);
    qryLimite.open;
    v2 := qryLimite.FieldByName('valor').AsFloat;
    v3 := v2 - v1;
    if v3 > 0 then
    begin
      if Parametro.BLOQ_LIMITE then
      begin
        ChamaLimite;
        limite_ultrapassado := true;
      end;
    end;
  end
  else
  begin
    limite_ultrapassado := false;
  end;
end;
procedure TFbalcao.ChamaLimite;
begin
  FrmLimite := TFrmLimite.Create(Application);
  try
    FrmLimite.showmodal;
  finally
    FreeAndNil(FrmLimite);
  end;
end;

procedure TFbalcao.imprimir_np;
var
  valor: string[160];
  VALOR1: real;
  totalizador: Currency;
begin
  totalizador := 0;
  VALOR1 := 0;
  qryreceber.Close;
  qryreceber.SQL.Clear;
  qryreceber.SQL.Text := 'select * from receber where numero = :numero and emissao = :data ';
  qryreceber.ParamByName('numero').AsString := StaticText2.Caption;
  qryreceber.ParamByName('data').AsDate := StrToDate(Label11.Caption);
  qryreceber.open;
  // boleto - parte cima
  qryClientes.Close;
  qryClientes.SQL.Clear;
  qryClientes.SQL.add('select * from clientes where id = :codigo');
  qryClientes.ParamByName('codigo').AsString := AjustaStr_zero_esq(Label9.Caption, 5);
  qryClientes.open;
  if PARAMETRO.RAZAOSOCIAL <> '0' then
  ppLabel80.Caption := parametro.RAZAOSOCIAL else
  ppLabel80.Caption := GEmitente.RazaoSocial; // qryClientes.FieldByName('nome').AsString;
  // boleto - dados cliente
  ppLabel4.Caption := qryClientes.FieldByName('nome').AsString;
  ppLabel5.Caption := qryClientes.FieldByName('cpfcnpj').AsString;
  ppLabel6.Caption := qryClientes.FieldByName('rgie').AsString;
  ppLabel7.Caption := qryClientes.FieldByName('end1').AsString + ' ' + qryClientes.FieldByName('num1').AsString;
  ppLabel95.Caption := qryClientes.FieldByName('bairro1').AsString;
  ppLabel94.Caption := qryClientes.FieldByName('compl1').AsString;
  ppLabel98.Caption := qryClientes.FieldByName('cidade1').AsString;
  ppLabel99.Caption := qryClientes.FieldByName('uf1').AsString;
  ppLabel100.Caption := qryClientes.FieldByName('cep1').AsString;
  Boleto.ShowPrintDialog := false;
  Boleto.Print;
  // final boleto

  // inicio np
  ppLabel183.Caption := GEmitente.cidade + ' - ' + GEmitente.UF;
  ppLabel102.Caption := qryClientes.FieldByName('cidade1').AsString + ' - ' + qryClientes.FieldByName('uf1').AsString + ', ' + formatDateTime('dddddd', now);
  if PARAMETRO.RAZAOSOCIAL <> '0' then
  ppLabel103.Caption := Parametro.RAZAOSOCIAL else
  ppLabel103.Caption := GEmitente.RazaoSocial; // qryClientes.FieldByName('nome').AsString;
  ppLabel104.Caption := GEmitente.CPFCNPJ;
  ppLabel184.Caption := qryClientes.FieldByName('nome').AsString;
  ppLabel187.Caption := qryClientes.FieldByName('end1').AsString + ', ' + qryClientes.FieldByName('num1').AsString;
  ppLabel188.Caption := qryClientes.FieldByName('cpfcnpj').AsString + '          RG N�: ' + qryClientes.FieldByName('rgie').AsString;
  totalizador := StrToCurr(Label16.Caption);
  valor := extenso(totalizador);
  ppLabel178.Caption := Copy(valor, 1, 79) + '-';
  if Copy(valor, 80, 84) = '     ' then
    ppLabel177.Caption := ('********************************************************************************')
  else
    ppLabel177.Caption := Copy(valor, 80, 160);
  Promissoria.ShowPrintDialog := false;
  Promissoria.Print;
end;
procedure TFbalcao.altera_atacado;
begin
  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.add(' select f.cupom, f.item, f.codigo , f.qtd, p.atacado, (f.qtd*p.atacado)as total from frente_tmpitvendas f,produtoeservicoempresa p where f.codigo = p.id and f.cupom = :nota and f.tipo = 1 and p.atacado <> 0');
  qryConsulta.ParamByName('nota').AsString := StaticText2.Caption;
  qryConsulta.open;
  qryConsulta.First;
  while not qryConsulta.Eof do
  begin
    qryExecutar.Close;
    qryExecutar.SQL.Clear;
    qryExecutar.SQL.add('update frente_tmpitvendas set preco = :preco , total = :total where cupom = :nota and item = :item and tipo = 1 ');
    qryExecutar.ParamByName('preco').AsFloat := qryConsulta.FieldByName('atacado').AsFloat;
    qryExecutar.ParamByName('total').AsFloat := qryConsulta.FieldByName('total').AsFloat;
    qryExecutar.ParamByName('nota').AsString := StaticText2.Caption;
    qryExecutar.ParamByName('item').AsInteger := qryConsulta.FieldByName('item').AsInteger;
    qryExecutar.ExecSQL;
    qryConsulta.Next;
  end;
  atualiza;
  MessageDlgPT('Valores dos produtos atualizados com valor de ATACADO.', mtInformation, [mbOK], 0);
end;
procedure TFbalcao.altera_varejo;
begin
  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.add(' select f.cupom, f.item, f.codigo , f.qtd, p.precovenda, (f.qtd*p.precovenda)as total from frente_tmpitvendas f,produtoeservicoempresa p where f.codigo = p.id and f.cupom = :nota and f.tipo = 1 and p.atacado <> 0');
  qryConsulta.ParamByName('nota').AsString := StaticText2.Caption;
  qryConsulta.open;
  qryConsulta.First;
  while not qryConsulta.Eof do
  begin
    qryExecutar.Close;
    qryExecutar.SQL.Clear;
    qryExecutar.SQL.add('update frente_tmpitvendas set preco = :preco , total = :total where cupom = :nota and item = :item and tipo = 1');
    qryExecutar.ParamByName('preco').AsFloat := qryConsulta.FieldByName('precovenda').AsFloat;
    qryExecutar.ParamByName('total').AsFloat := qryConsulta.FieldByName('total').AsFloat;
    qryExecutar.ParamByName('nota').AsString := StaticText2.Caption;
    qryExecutar.ParamByName('item').AsInteger := qryConsulta.FieldByName('item').AsInteger;
    qryExecutar.ExecSQL;
    qryConsulta.Next;
  end;
  atualiza;
  MessageDlgPT('Valores dos produtos atualizados com valor de VAREJO.', mtInformation, [mbOK], 0);
end;
function TFbalcao.StrIsFloat(const S: string): Boolean;
begin
  try
    StrToFloat(S);
    result := true;
  except
    result := false;
  end;
end;

procedure TFbalcao.Imprimir_40_New_01;
var
  cidade, sigla: string[40];
  compl, cep: string;
  tel, ende, bairro, num, Fantasia: string;
  codemitente: Integer;
  PDF, PASTA: string;
  datapdf: string;
begin
  if not Parametro.PRODUTO then
  begin
    if Label9.Caption <> '0' then
    begin
      DM1.q2.Close;
      DM1.q2.SQL.Text := 'SELECT * FROM PESSOA WHERE ID = :D0';
      DM1.q2.ParamByName('d0').AsInteger := StrToIntDef(Label9.Caption, 0);
      DM1.q2.open;
      DM1.q3.Close;
      DM1.q3.SQL.Text := 'SELECT * FROM ENDERECO WHERE PESSOAID = :D0';
      DM1.q3.ParamByName('d0').AsInteger := DM1.q2.FieldByName('ID').AsInteger;
      DM1.q3.open;
      DM1.q4.Close;
      DM1.q4.SQL.Text := 'SELECT * FROM MUNICIPIO WHERE ID = :D0';
      DM1.q4.ParamByName('d0').AsInteger := DM1.q3.FieldByName('MUNICIPIOID').AsInteger;
      DM1.q4.open;
      DM1.Q5.Close;
      DM1.Q5.SQL.Text := 'SELECT * FROM UF WHERE ID = :D0';
      DM1.Q5.ParamByName('d0').AsInteger := DM1.q4.FieldByName('UFID').AsInteger;
      DM1.Q5.open;
      DM1.Q6.Close;
      DM1.Q6.SQL.Text := 'SELECT * FROM TELEFONE WHERE PESSOAID = :D0';
      DM1.Q6.ParamByName('d0').AsInteger := StrToIntDef(Label9.Caption, 0);
      DM1.Q6.open;
      tel := DM1.Q6.FieldByName('NUMERO').AsString;
      ende := DM1.q3.FieldByName('LOGRADOURO').AsString;
      num := DM1.q3.FieldByName('NUMERO').AsString;
      bairro := DM1.q3.FieldByName('bairro').AsString;
      cidade := DM1.q4.FieldByName('NOME').AsString;
      sigla := DM1.Q5.FieldByName('SIGLA').AsString;
    end;
  end
  else
  begin
    if Label9.Caption <> '0' then
    begin
      qryConsulta.Close;
      qryConsulta.SQL.Clear;
      qryConsulta.SQL.add('SELECT * FROM CLIENTES WHERE ID = :D0');
      qryConsulta.ParamByName('d0').AsInteger := StrToIntDef(Label9.Caption, 0);
      qryConsulta.open;
      tel := qryConsulta.FieldByName('telefone').AsString;
      if not Parametro.IMP_ENDERECO then
      begin
        ende := qryConsulta.FieldByName('end1').AsString;
        num := qryConsulta.FieldByName('num1').AsString;
        bairro := qryConsulta.FieldByName('bairro1').AsString;
        cidade := qryConsulta.FieldByName('cidade1').AsString;
        sigla := qryConsulta.FieldByName('uf1').AsString;
        compl := qryConsulta.FieldByName('compl1').AsString;
        cep := qryConsulta.FieldByName('cep1').AsString;
      end
      else
      begin
        ende := qryConsulta.FieldByName('end2').AsString;
        num := qryConsulta.FieldByName('num2').AsString;
        bairro := qryConsulta.FieldByName('bairro2').AsString;
        cidade := qryConsulta.FieldByName('cidade2').AsString;
        sigla := qryConsulta.FieldByName('uf2').AsString;
        compl := qryConsulta.FieldByName('compl2').AsString;
        cep := qryConsulta.FieldByName('cep2').AsString;
      end;
    end;
  end;
  if fimp = nil then
    fimp := Tfimp.Create(Application);
  fimp.RLReport3.DataSource := DSTmpItens;
  fimp.RLDBText22.DataSource := DSTmpItens;
  fimp.RLDBText23.DataSource := DSTmpItens;
  fimp.RLDBText24.DataSource := DSTmpItens;
  fimp.RLDBText25.DataSource := DSTmpItens;
  fimp.RLDBText26.DataSource := DSTmpItens;
  fimp.RLDBText27.DataSource := DSTmpItens;
  fimp.RLDBText28.DataSource := DSTmpItens;
  fimp.RLDBText63.DataSource := DSTmpItens;
  fimp.RLDBText63.DataSource := DSTmpItens;
  fimp.RLDBText64.DataSource := DSTmpItens;
  fimp.RLDBText65.DataSource := DSTmpItens;
  fimp.RLDBText66.DataSource := DSTmpItens;
  fimp.RLDBText67.DataSource := DSTmpItens;
  fimp.RLDBText68.DataSource := DSTmpItens;
  fimp.RLDBText69.DataSource := DSTmpItens;
  fimp.RLDBText70.DataSource := DSTmpItens;
  fimp.RLDBText71.DataSource := DSTmpItens;
  fimp.RLDBText72.DataSource := DSTmpItens;
  fimp.RLDBText73.DataSource := DSTmpItens;
  fimp.RLDBText75.DataSource := DSTmpItens;
  fimp.RLSubDetail3.DataSource := DSqryConsulta;
  fimp.RLDBText29.DataSource := DSqryConsulta;
  fimp.RLDBText30.DataSource := DSqryConsulta;
  fimp.RLDBText31.DataSource := DSqryConsulta;
  fimp.RLSubDetail6.DataSource := DSqryConsulta01;
  fimp.RLDBText80.DataSource := DSqryConsulta01;
  fimp.RLDBText81.DataSource := DSqryConsulta01;
  fimp.RLDBText82.DataSource := DSqryConsulta01;
  RLPrinter.Copies := 1;
  if not Parametro.PrintDialog then
  begin
    RLPrinter.PrinterName := '';
    fimp.RLReport3.PrintDialog := true;
  end
  else
  begin
    fimp.RLReport3.PrintDialog := false;
    RLPrinter.PrinterName := Parametro.impressora;
  end;
  fimp.RLLabel83.Caption := GEmitente.Fantasia;
  fimp.RLLabel84.Caption := Label11.Caption + '                ' + Label12.Caption + '                ' + 'No.: ' + StaticText2.Caption;
  fimp.RLLabel85.Caption := 'Tipo: ' + Copy(FMetodoPagto, 3, 5) + '  VENDEDOR: ' + StaticText5.Caption;
  if Label9.Caption = '1' then
  begin
    fimp.RLLabel85.Caption := 'Cliente: ' + Copy(lblConsumidor.Caption, 1, 22);
  end
  else
  begin
    fimp.RLLabel86.Caption := 'Cliente: ' + Copy(lblConsumidor.Caption, 1, 22) + '  Tel.: ' + tel;
    fimp.RLLabel87.Caption := 'End.: ' + ende + ', No.: ' + num;
    fimp.RLLabel88.Caption := 'Bairro: ' + bairro + '     Cidade: ' + cidade + '   ' + sigla;
    if Parametro.OS then
    begin
      fimp.RLLabel116.Visible := true;
      // fimp.RLLabel116.Caption := 'PLACA: ' + edtPlaca.Text + '  CARRO: ' + edtCarro.Text + '  KM: ' + edtKM.Text;
    end
    else
    begin
      fimp.RLLabel116.Visible := false;
    end;
  end;
  chama_temp;
  { fimp.RLLabel313.Caption := lblConsumidor.Caption;
    //  if Parametro.QTDE_FRACIONADA then
    //    fimp.RLLabel313.Caption := FormatFloat(MaskFloat, FQtdeItensVenda);
    fimp.RLLabel315.Caption := Label18.Caption;
    // if desconto1 = 0 then
    // Fimp.RLLabel316.Caption := '0,00'
    // else
    //fimp.RLLabel316.Caption := FormatFloat('0.00', ValorValido(Label20.Caption, 0) + desconto1);
    fimp.RLLabel316.Caption := FormatFloat('0.00', desconto);
    fimp.RLLabel317.Caption := FormatFloat('0.00', ValorValido(Label16.Caption, 0) - desconto1); // desconto desmembra
    fimp.RLLabel318.Caption := FormatFloat('0.00', StrToFloat(troco));
    if valor_recebido = 0 then
    fimp.RLLabel323.Caption := Label14.Caption
    else
    fimp.RLLabel323.Caption := FormatFloat('0.00', valor_recebido); }
  fimp.RLLabel313.Caption := Label14.Caption;
  fimp.RLLabel315.Caption := transform(rSUBT);
  fimp.RLLabel316.Caption := transform(rDESCO);
  if ComboBox1.ItemIndex = 2 then
    fimp.RLLabel317.Caption := Label16.Caption
  else
    fimp.RLLabel317.Caption := transform(rSUBT - rDESCO); // transform(rAPAGAR);
  fimp.RLLabel323.Caption := transform(rValorPago);
  fimp.RLLabel318.Caption := transform(rTROCO);
  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Text := 'select numero, ordem, vencimento, valor, ESPECIE from receber where numero = :d0';
  qryConsulta.ParamByName('d0').AsString := StaticText2.Caption;
  qryConsulta.open;
  if qryConsulta.IsEmpty then
  begin
    fimp.RLSubDetail3.Visible := false;
    fimp.RLBand19.Visible := true;
  end
  else
  begin
    fimp.RLSubDetail3.Visible := true;
    fimp.RLBand19.Visible := false;
  end;
  if Parametro.especie_pgto then
  begin
    qryConsulta01.Close;
    qryConsulta01.SQL.Clear;
    qryConsulta01.SQL.Text := 'SELECT R.id_forma_pagamento, F.DESCRICAO, R.VALOR FROM recebimento_vendas R, forma_pagamento F WHERE R.id_forma_pagamento = F.id AND R.NOTA = :NOTA  ORDER BY R.id_forma_pagamento';
    qryConsulta01.ParamByName('NOTA').AsString := StaticText2.Caption;
    qryConsulta01.open;
    if qryConsulta01.IsEmpty then
    begin
      fimp.RLSubDetail6.Visible := false;
    end
    else
    begin
      fimp.RLSubDetail6.Visible := true;
    end;
  end;
  if not Parametro.PARCELA then
  begin
    fimp.RLBand15.Visible := false;
    fimp.RLBand17.Visible := false;
    fimp.RLBand18.Visible := false;
  end
  else
  begin
    fimp.RLBand15.Visible := true;
    fimp.RLBand17.Visible := true;
    fimp.RLBand18.Visible := true;
  end;
  if not Parametro.VEICULO then
  begin
    fimp.RLMemo2.Visible := false;
  end
  else
  begin
    fimp.RLMemo2.Visible := true;
    fimp.RLBand23.Visible := true;
  end;
  fimp.RLReport3.Margins.RightMargin := ValorValido(DM1.MARGEMDIREITA, 0);
  fimp.RLReport3.Margins.LeftMargin := ValorValido(DM1.MARGEMESQUERDA, 0);
  // fimp.RLReport3.PageSetup.Orientation := poPortrait(0);
  fimp.RLLabel117.Caption := GEmitente.Telefone;
  fimp.rllabel118.Caption := GEmitente.Endereco + ' ' + GEmitente.numero + ' ' + GEmitente.cidade + ' ' + GEmitente.UF;
  if parametro.IMPRIMIR_QRCODE_PIX then
     begin
       fimp.RLPIX.Picture.LoadFromFile('C:\DIGISAT\SUITEG5\PEDIDOS\LOGO\PIX.JPG');
       Fimp.RLBand56.Visible :=True;
       fimp.RLCNPJPix.Caption := gemitente.CPFCNPJ;
     end
     else
     begin
       Fimp.RLBand56.Visible := false;
     end;
  fimp.RLReport3.Print;
//  fimp.RLReport3.PreviewModal;
  FreeAndNil(fimp);
end;
function TFbalcao.Prazo: Boolean;
begin
  finaliza := '0';
  FNFiscal := '0';
  result := AbreParcelamento(FNota, FNFiscal, StrToIntDef(Label9.Caption, 0), StrToIntDef('0', 0), ValorValido(Label16.Caption, 0), 0);
  if Fbalcao.CanFocus then
    Fbalcao.SetFocus;
end;
Procedure TFbalcao.SetDefaultPrinter(PrinterName: String);
var
  I: Integer;
  Device: PChar;
  Driver: PChar;
  Port: PChar;
  HdeviceMode: Thandle;
  aPrinter: TPrinter;
begin
  Printer.PrinterIndex := -1;
  getmem(Device, 255);
  getmem(Driver, 255);
  getmem(Port, 255);
  aPrinter := TPrinter.Create;
  for I := 0 to Printer.Printers.Count - 1 do
  begin
    if Printer.Printers[I] = PrinterName then
    begin
      aPrinter.PrinterIndex := I;
      aPrinter.getprinter(Device, Driver, Port, HdeviceMode);
      StrCat(Device, ',');
      StrCat(Device, Driver);
      StrCat(Device, Port);
      WriteProfileString('windows', 'device', Device);
      StrCopy(Device, 'windows');
      SendMessage(HWND_BROADCAST, WM_WININICHANGE, 0, Longint(@Device));
    end;
  end;
  Freemem(Device, 255);
  Freemem(Driver, 255);
  Freemem(Port, 255);
  aPrinter.Free;
end;
function TFbalcao.trocaImpressoraPadrao(pNomeNovaImpressora: string): Boolean;
var
  W2KSDP: function(pszPrinter: PChar): Boolean; stdcall;
  H: Thandle;
  Size, Dummy: Cardinal;
  PI: PPrinterInfo2;
begin
  result := false;
  try
    if pNomeNovaImpressora <> '' then
    begin
      if (Win32Platform = VER_PLATFORM_WIN32_NT) and (Win32MajorVersion >= 5) then
      begin
        @W2KSDP := GetProcAddress(GetModuleHandle(winspl), 'SetDefaultPrinterA');
        if (@W2KSDP <> nil) and (W2KSDP(PChar(pNomeNovaImpressora))) then
          result := true
        else
          RaiseLastOSError;
      end
      else
      begin
        if OpenPrinter(PChar(pNomeNovaImpressora), H, nil) then
          try
            WinSpool.getprinter(H, 2, nil, 0, @Size);
            if GetLastError <> ERROR_INSUFFICIENT_BUFFER then
              RaiseLastOSError;
            getmem(PI, Size);
            try
              if WinSpool.getprinter(H, 2, PI, Size, @Dummy) then
              begin
                PI^.Attributes := PI^.Attributes or PRINTER_ATTRIBUTE_DEFAULT;
                if WinSpool.SetPrinter(H, 2, PI, PRINTER_CONTROL_SET_STATUS) then
                  result := true
                else
                  RaiseLastOSError;
              end
              else
                RaiseLastOSError;
            finally
              Freemem(PI);
            end;
          finally
            ClosePrinter(H);
          end
        else
          RaiseLastOSError;
      end;
    end;
  except
    raise;
  end;
end;
procedure TFbalcao.trocaimpressora;
var
  impressoraPadraoAntiga: string;
begin
  impressoraPadraoAntiga := Printer.Printers[Printer.PrinterIndex];
  trocaImpressoraPadrao(Parametro.impressora);
  try
    // process...
  finally
    trocaImpressoraPadrao(impressoraPadraoAntiga);
  end;
end;
function TFbalcao.GetDefaultPrinterName: string;
//
// Retorna o nome da impressora padr�o do Windows
//
begin
  if (Printer.PrinterIndex >= 0) then
  begin
    result := Printer.Printers[Printer.PrinterIndex];
  end
  else
  begin
    result := 'Nenhuma impressora Padr�o foi detectada';
  end;
end;
procedure TFbalcao.itens_zerado;
begin
  qryItensTeste.Close;
  qryItensTeste.SQL.Clear;
  qryItensTeste.SQL.add('select CUPOM, item , descricao from frente_tmpitvendas where cupom = :nota and tipo = 1 ');
  qryItensTeste.ParamByName('nota').AsString := StaticText2.Caption;
  qryItensTeste.open;
  if qryItensTeste.IsEmpty then
  begin
    MessageDlgPT('VENDA N�O SER� FECHADA, ITEM COM VALOR ZERADO! ITEM: ' + qryItensTeste.FieldByName('ITEM').AsString + '  ' + qryItensTeste.FieldByName('DESCRICAO').AsString, mtWarning, [mbOK], 0);
    exit;
  end;
end;
procedure TFbalcao.ConfiguraSAT_01;
var
  ModeloSAT: TSatModelo;
begin
  dm1.qryconsulta.Close;
  dm1.qryconsulta.sql.Text := 'select CONTINGENCIA,PORTA,MODELO,NVIAS,' + 'IMPRIME,USAGAVETA,VELOCIDADE from VENDAS_TERMINAIS ' + 'where NOME=' + QuotedStr(dm1.Getcomputer);
  dm1.qryconsulta.Open;
  DiretoriosDeArquivos;
  dm1.qryConfig.Close;
  dm1.qryConfig.Params[0].AsInteger := GEmitente.IDEmitente;
  dm1.qryConfig.Open;
  if dm1.qryConfig.IsEmpty then
    raise Exception.Create('M�dulo DF-e ainda n�o foi configurado, imposs�vel continuar!');
  ACBrSAT1.DesInicializar;
  if not dm1.qryConfig.IsEmpty then
  begin
    ModeloSAT := dm1.GetModeloSAT(dm1.qryConfigMODELO_DLL.AsString);
    { if ModeloSAT.Tipo = mfe_Integrador_XML then
      ACBrSAT1.Integrador := ACBrIntegrador1; }
    ACBrSAT1.OnGetsignAC := GetsignAC;
    ACBrSAT1.OnGetcodigoDeAtivacao := GetcodigoDeAtivacao;
    ACBrSAT1.Modelo := ModeloSAT.tipo;
    ACBrSAT1.NomeDLL := ModeloSAT.PathDll;
    ACBrSAT1.Config.ide_CNPJ := TiraPontos(dm1.qryConfigSAT_CNPJ.AsString);
    ACBrSAT1.Config.ide_numeroCaixa := StrToInt(dm1.Terminal);
    ACBrSAT1.Config.emit_CNPJ := TiraPontos(GEmitente.CPFCNPJ);
    ACBrSAT1.Config.emit_IE := TiraPontos(GEmitente.InscRG);
    ACBrSAT1.Config.emit_IM := TiraPontos(GEmitente.InscMunicipal);
    ACBrSAT1.Config.emit_cRegTribISSQN := RTISSMicroempresaMunicipal;
    ACBrSAT1.Config.emit_indRatISSQN := irSim;
    ACBrSAT1.Config.PaginaDeCodigo := ModeloSAT.PaginaCodigo;
    ACBrSAT1.Config.EhUTF8 := ModeloSAT.UTF8;
    ACBrSAT1.Config.infCFe_versaoDadosEnt := StrToFloatDef(dm1.qryConfigCFE_VERSAO.AsString, 0.07);
    if Trim(GEmitente.Regime) = 'SIMPLES NACIONAL' then
      ACBrSAT1.Config.emit_cRegTrib := RTSimplesNacional
    else
      ACBrSAT1.Config.emit_cRegTrib := RTRegimeNormal;
    ACBrSAT1.ConfigArquivos.SalvarCFe := true;
    ACBrSAT1.ConfigArquivos.SalvarCFeCanc := true;
    ACBrSAT1.ConfigArquivos.SalvarEnvio := False;
    ACBrSAT1.ConfigArquivos.SepararPorCNPJ := true;
    ACBrSAT1.ConfigArquivos.SepararPorMes := true;
    // diretorios onde salvar os arquivos
    ACBrSAT1.ConfigArquivos.PastaCFeVenda := PathArquivos;
    ACBrSAT1.ConfigArquivos.PastaCFeCancelamento := PathArquivos;
    ACBrSAT1.ConfigArquivos.PastaEnvio := PathTmp;
    ACBrSAT1.CFe.IdentarXML := False;
    ACBrSAT1.CFe.TamanhoIdentacao := 1;
    // Rede
    if (Trim(dm1.qryConfigSAT_USUARIO.AsString) <> '') or (Trim(dm1.qryConfigSAT_LANIP.AsString) <> '') then
    begin
      ACBrSAT1.Rede.tipoInter := TTipoInterface(dm1.qryConfigSAT_TIPO_INTER.AsInteger);
      ACBrSAT1.Rede.SSID := dm1.qryConfigSAT_SSID.AsString;
      ACBrSAT1.Rede.seg := TSegSemFio(dm1.qryConfigSAT_SEG.AsInteger);
      ACBrSAT1.Rede.codigo := dm1.qryConfigSAT_CODIGO.AsString;
      ACBrSAT1.Rede.tipoLan := TTipoLan(dm1.qryConfigSAT_TIPOLAN.AsInteger);
      ACBrSAT1.Rede.lanIP := dm1.qryConfigSAT_LANIP.AsString;
      ACBrSAT1.Rede.lanMask := dm1.qryConfigSAT_LANMASK.AsString;
      ACBrSAT1.Rede.lanGW := dm1.qryConfigSAT_LANGW.AsString;
      ACBrSAT1.Rede.lanDNS1 := dm1.qryConfigSAT_LANDNS1.AsString;
      ACBrSAT1.Rede.lanDNS2 := dm1.qryConfigSAT_LANDNS2.AsString;
      ACBrSAT1.Rede.usuario := dm1.qryConfigSAT_USUARIO.AsString;
      ACBrSAT1.Rede.senha := dm1.qryConfigSAT_SENHA.AsString;
      ACBrSAT1.Rede.proxy := dm1.qryConfigSAT_PROXY.AsInteger;
      ACBrSAT1.Rede.proxy_ip := dm1.qryConfigSAT_PROXY_IP.AsString;
      ACBrSAT1.Rede.proxy_porta := dm1.qryConfigSAT_PROXY_PORTA.AsInteger;
      ACBrSAT1.Rede.proxy_user := dm1.qryConfigSAT_PROXY_USER.AsString;
      ACBrSAT1.Rede.proxy_senha := dm1.qryConfigSAT_PROXY_SENHA.AsString;
    end;
    ACBrSAT1.Inicializar;
  end;
  // configura��es impress�o escpos
  if dm1.qryTerminalTIPOIMPRESSORA.AsString = '1' then
  begin
    ACBrSAT1.Extrato := ACBrSATExtratoFortes1;
    ACBrSATExtratoFortes1.Impressora := dm1.qryTerminalPORTA.Value;
  end
  else
  begin
    ACBrSAT1.Extrato := ACBrSATExtratoESCPOS1;
    ACBrPosPrinter1.EspacoEntreLinhas := dm1.qryTerminalESPACO_ENTRE_LINHAS.AsInteger;
    ACBrPosPrinter1.LinhasEntreCupons := dm1.qryTerminalLINHAS_ENTRE_CUPOM.AsInteger;
    ACBrSATExtratoESCPOS1.MargemDireita := dm1.qryTerminalMARGEM_DIREITA.AsFloat;
    ACBrSATExtratoESCPOS1.MargemEsquerda := dm1.qryTerminalMARGEM_ESQUERDA.AsFloat;
    ACBrSATExtratoESCPOS1.MargemInferior := dm1.qryTerminalMARGEM_INFERIOR.AsFloat;
    ACBrSATExtratoESCPOS1.MargemSuperior := dm1.qryTerminalMARGEM_SUPERIOR.AsFloat;
    ACBrPosPrinter1.Porta := LowerCase(dm1.qryTerminal.FieldByName('PORTA').AsString);
    ACBrPosPrinter1.Device.Baud := dm1.qryTerminalVELOCIDADE.Value;
    ACBrPosPrinter1.PaginaDeCodigo := StrToPaginaCodigo(dm1.qryTerminalPAGINA_CODIGO.AsString);
    if dm1.qryTerminal.FieldByName('MODELO').Value = 'DARUMA' then
      ACBrPosPrinter1.Modelo := ppEscDaruma
    else
      if dm1.qryTerminal.FieldByName('MODELO').Value = 'BEMATECH' then
        ACBrPosPrinter1.Modelo := ppEscBematech
      else
        if dm1.qryTerminal.FieldByName('MODELO').Value = 'ELGIN' then
          ACBrPosPrinter1.Modelo := ppEscPosEpson
        else
          if dm1.qryTerminal.FieldByName('MODELO').Value = 'DIEBOLD' then
            ACBrPosPrinter1.Modelo := ppEscDiebold
          else
            if dm1.qryTerminal.FieldByName('MODELO').Value = 'EPSON' then
              ACBrPosPrinter1.Modelo := ppEscPosEpson
            else
              if dm1.qryTerminal.FieldByName('MODELO').Value = 'VOX' then
                ACBrPosPrinter1.Modelo := ppEscVox
              else
                if dm1.qryTerminal.FieldByName('MODELO').Value = 'POSSTAR' then
                  ACBrPosPrinter1.Modelo := ppEscPosStar
                else
                  if dm1.qryTerminal.FieldByName('MODELO').Value = 'JIANG' then
                    ACBrPosPrinter1.Modelo := ppEscZJiang
                  else
                    if dm1.qryTerminal.FieldByName('MODELO').Value = 'GPRINTER' then
                      ACBrPosPrinter1.Modelo := ppEscGPrinter
                    else
                      if dm1.qryTerminal.FieldByName('MODELO').Value = 'EPSONP2' then
                        ACBrPosPrinter1.Modelo := ppEscEpsonP2
                      else
                        ACBrPosPrinter1.Modelo := ppTexto;
    ACBrPosPrinter1.Ativar;
  end;
  ACBrSAT1.Extrato.Sistema := 'IN9VE SISTEMAS';
  ACBrSAT1.Extrato.ImprimeEmUmaLinha := False;
  if dm1.qryTerminalIMPRIME_DUAS_LINHAS.Value = 'S' then
    ACBrSAT1.Extrato.ImprimeEmUmaLinha := true;
  ACBrSAT1.Extrato.PathPDF := PathPDF;
  ACBrSAT1.Extrato.ImprimeDescAcrescItem := False;
  ACBrSAT1.Extrato.ImprimeCodigoEan := true;
  if FilesExists(dm1.qryConfigLOGOMARCA.AsString) then
    ACBrSAT1.Extrato.Logo := dm1.qryConfigLOGOMARCA.AsString;
  ACBrSAT1.Extrato.Site := ''; // #VERIFICAR
  ACBrSAT1.Extrato.Email := '';
  ACBrSAT1.Extrato.MostraPreview := ACBrSATExtratoFortes1.Impressora.IsEmpty;
end;
procedure TFbalcao.valepresente;
var
  valorcheio : Real;
  nImpressao : Integer;
  ncontador : Integer;
begin
  valorcheio := 0;
  ncontador := 1;
  nImpressao := 0;
  valorcheio := StrToFloat(label51.Caption);
  if valorcheio <= 0 then
  begin
    ShowMessage('O valor deve ser maior que zero.');
    Exit;
  end;
  if valorcheio > 99.99 then
    begin
      frmPreencheValePresente := TfrmPreencheValePresente.create(application);
      try
        frmPreencheValePresente.showmodal;
      except
        FreeAndNil(frmPreencheValePresente);
      end;
      //nImpressao := Round(valorcheio / 100);
      nImpressao := Floor(valorcheio / 100);
      for ncontador := 1 to nImpressao do
      begin
        Fimp := TFimp.Create(Application);
        try
          RLPrinter.PrinterName := Parametro.impressora;
          fimp.RLReport12.PrintDialog := False;
          fimp.pplabelNome.Caption := vpnome;
          fimp.pplabelTelefone.Caption := vptelefone ;
          fimp.pplabelVendedor.Caption := edit3.Text + '  ' + StaticText5.Caption;
          fimp.RLReport12.Print;
          //fimp.RLReport12.PreviewModal;
        except
          FreeAndNil(fimp);
        end;
      end;
  end;
end;
procedure TFbalcao.AjustaACBrSAT;
var
  ModeloSAT: TSatModelo;
begin
  with dm1.ACBrSAT1 do
  begin
    ModeloSAT := DM1.GetModeloSAT(DM1.qryConfigMODELO_DLL.AsString);
    DM1.AcbrSAT1.OnGetsignAC := GetsignAC;
    DM1.AcbrSAT1.OnGetcodigoDeAtivacao := GetcodigoDeAtivacao;
    DM1.AcbrSAT1.Modelo := ModeloSAT.Tipo;
    DM1.AcbrSAT1.NomeDLL := ModeloSAT.PathDll;
    DM1.AcbrSAT1.Config.ide_numeroCaixa := StrToIntDef(DM1.TERMINAL, 1);
    DM1.AcbrSAT1.Config.ide_CNPJ := TiraPontos(DM1.qryConfigSAT_CNPJ.AsString);
    DM1.AcbrSAT1.Config.emit_CNPJ := TiraPontos(GEmitente.CPFCNPJ);
    DM1.AcbrSAT1.Config.emit_IE := TiraPontos(GEmitente.InscRG);
    DM1.AcbrSAT1.Config.emit_IM := TiraPontos(GEmitente.InscMunicipal);
    DM1.AcbrSAT1.Config.emit_cRegTribISSQN := RTISSMicroempresaMunicipal;
    DM1.AcbrSAT1.Config.emit_indRatISSQN := irSim;
    DM1.AcbrSAT1.Config.PaginaDeCodigo := ModeloSAT.PaginaCodigo;
    DM1.AcbrSAT1.Config.EhUTF8 := ModeloSAT.UTF8;
    DM1.AcbrSAT1.Config.infCFe_versaoDadosEnt := StrToFloatDef(DM1.qryConfigCFE_VERSAO.AsString, 0.07);
    DM1.AcbrSAT1.ConfigArquivos.SalvarCFe := true;
    DM1.AcbrSAT1.ConfigArquivos.SalvarCFeCanc := true;
    DM1.AcbrSAT1.ConfigArquivos.SalvarEnvio := false;
    DM1.AcbrSAT1.ConfigArquivos.SepararPorCNPJ := true;
    DM1.AcbrSAT1.ConfigArquivos.SepararPorModelo := false;
    DM1.AcbrSAT1.ConfigArquivos.SepararPorDia := false;
    DM1.AcbrSAT1.ConfigArquivos.SepararPorMes := true;
    DM1.AcbrSAT1.ConfigArquivos.SepararPorAno := false;
    dm1.ACBrSAT1.Inicializar;
//    if DM1.ACBrSAT1.Inicializado := not DM1.ACBrSAT1.Inicializado;
  end
end;
function TFbalcao.LimparDescricao(const descricao: string): string;
var
  i: Integer;
  c: Char;
begin
  Result := '';
  for i := 1 to Length(descricao) do
  begin
    c := descricao[i];
    // Verifica se o caractere � uma letra, n�mero ou espa�o em branco
    if CharInSet(c, ['A'..'Z', 'a'..'z', '0'..'9', ' ']) then
      Result := Result + c
    else
      Result := Result + ' '; // Substitui o caractere especial por espa�o
  end;
end;
function TFBalcao.NomeComputadorApi: String;
var
  lSize : Cardinal;
  lComputerName: Array [0 .. Max_Path] of Char;
begin
  lSize := max_path;
  GetComputerName(lComputerName, lSize);
  Result := lComputerName;
end;

procedure TFBalcao.sDuplicidade;
begin
  if not(DM1.qryNFCE_M.State in dsEditModes) then
    DM1.qryNFCE_M.Edit;
  DM1.qryNFCE_MFLAG.Value := 'N';
  DM1.qryNFCE_MABERTO.Value := 'N';
  DM1.qryNFCE_MSITUACAO.Value := 'D';
  DM1.qryNFCE_MDATA_EMISSAO.Value := DATE;
  DM1.qryNFCE_MDATA_SAIDA.Value := DATE;
  DM1.qryNFCE_MHORA_EMISSAO.Value := now;
  DM1.qryNFCE_MHORA_SAIDA.Value := now;
  DM1.qryNFCE_MFK_VENDA.Value :=StrToIntDef(StaticText2.Caption, 0);
  DM1.qryNFCE_M.Post;
  // REMOVIDO: Commit aqui - ser� controlado por TransmitirCupom para garantir atomicidade
  // if DM1.qryNFCE_M.Transaction.Active then
  //   DM1.qryNFCE_M.Transaction.Commit;

  ShowMessage('Retorno:' + DM1.ACBrNFe1.WebServices.Enviar.cStat.ToString + ' - ' +
    DM1.ACBrNFe1.WebServices.Enviar.xMotivo);
end;

procedure TFBalcao.sDenegada;
begin
  if not(DM1.qryNFCE_M.State in dsEditModes) then
    DM1.qryNFCE_M.Edit;
  DM1.qryNFCE_MFLAG.Value := 'N';
  DM1.qryNFCE_MABERTO.Value := 'N';
  DM1.qryNFCE_MSITUACAO.Value := 'X';
  DM1.qryNFCE_MDATA_EMISSAO.Value := DATE;
  DM1.qryNFCE_MDATA_SAIDA.Value := DATE;
  DM1.qryNFCE_MHORA_EMISSAO.Value := now;
  DM1.qryNFCE_MHORA_SAIDA.Value := now;
  DM1.qryNFCE_MFK_VENDA.Value := StrToIntDef(StaticText2.Caption, 0);
  DM1.qryNFCE_M.Post;
  // REMOVIDO: Commit aqui - ser� controlado por TransmitirCupom para garantir atomicidade
  // if DM1.qryNFCE_M.Transaction.Active then
  //   DM1.qryNFCE_M.Transaction.Commit;
  ShowMessage('Retorno:' + DM1.ACBrNFe1.WebServices.Enviar.cStat.ToString + ' - ' +
    DM1.ACBrNFe1.WebServices.Enviar.xMotivo);
end;

//procedure TFBalcao.sCancelada;
//begin
//  // VERIFICAR SE NFCe FOI GERADA
//  if DM1.ACBrNFe1.NotasFiscais.Count = 0 then
//  begin
//    ShowMessage('Erro: NFCe n�o foi gerada');
//    Exit;
//  end;
//  // VERIFICAR SE INFNFE EXISTE
//  if not Assigned(DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.infNFe) then
//  begin
//    ShowMessage('Erro: infNFe n�o foi criada');
//    Exit;
//  end;
//  try
//    if not(DM1.qryNFCE_M.State in dsEditModes) then
//      DM1.qryNFCE_M.Edit;
//
//    // ATUALIZAR CHAVE (s� se existir)
//    if DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.infNFe.ID <> '' then
//      DM1.qryNFCE_MCHAVE.Value := copy(DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.infNFe.ID, 4, 100);
//
//    // ATUALIZAR PROTOCOLO (s� se existir)
//    if Assigned(DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.procNFe) then
//      DM1.qryNFCE_MPROTOCOLO.Value := DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.procNFe.nProt;
//
//    // ATUALIZAR XML
//    DM1.qryNFCE_MXML.Value := DM1.ACBrNFe1.NotasFiscais.Items[0].XML;
//
//    DM1.qryNFCE_MFLAG.Value := 'N';
//    DM1.qryNFCE_MABERTO.Value := 'N';
//    DM1.qryNFCE_MSITUACAO.Value := 'C';
//    DM1.qryNFCE_MFK_VENDA.Value := StrToIntDef(StaticText2.Caption, 0);
//    DM1.qryNFCE_M.Post;
//
//    // REMOVIDO: Commit aqui - ser� controlado por TransmitirCupom para garantir atomicidade
//    // O commit ser� feito apenas ap�s valida��o completa em TransmitirCupom
//    // if DM1.qryNFCE_M.Transaction.Active then
//    //   DM1.qryNFCE_M.Transaction.Commit;
//
//  except
//    on E: Exception do
//    begin
//      ShowMessage('Erro ao salvar NFCe cancelada: ' + E.Message);
//      // Log do erro para debug
//      if DM1.ACBrNFe1.NotasFiscais.Count > 0 then
//        DM1.ACBrNFe1.NotasFiscais.Items[0].GravarXML('erro_nfce_cancelada.xml');
//    end;
//  end;
//  ShowMessage('Retorno:' + DM1.ACBrNFe1.WebServices.Enviar.cStat.ToString + ' - ' +
//    DM1.ACBrNFe1.WebServices.Enviar.xMotivo);
//end;

procedure TFBalcao.sCancelada;
begin
  // VERIFICAR SE NFCe FOI GERADA
  if DM1.ACBrNFe1.NotasFiscais.Count = 0 then
  begin
    ShowMessage('Erro: NFCe n�o foi gerada');
    Exit;
  end;

  // VERIFICAR SE INFNFE EXISTE
  if not Assigned(DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.infNFe) then
  begin
    ShowMessage('Erro: infNFe n�o foi criada');
    Exit;
  end;

  try
    if not (DM1.qryNFCE_M.State in dsEditModes) then
      DM1.qryNFCE_M.Edit;

    // ATUALIZAR CHAVE (s� se existir)
    if DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.infNFe.ID <> '' then
      DM1.qryNFCE_MCHAVE.Value :=
        Copy(DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.infNFe.ID, 4, 100);

    // ATUALIZAR PROTOCOLO (s� se existir)
    // >>> AQUI ENTRA A NORMALIZA��O PARA 15 D�GITOS <<<
    if Assigned(DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.procNFe) then
      DM1.qryNFCE_MPROTOCOLO.Value :=
          DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.procNFe.nProt;


    // ATUALIZAR XML
    DM1.qryNFCE_MXML.Value := DM1.ACBrNFe1.NotasFiscais.Items[0].XML;

    DM1.qryNFCE_MFLAG.Value      := 'N';
    DM1.qryNFCE_MABERTO.Value    := 'N';
    DM1.qryNFCE_MSITUACAO.Value  := 'C'; // cancelada
    DM1.qryNFCE_MFK_VENDA.Value  := StrToIntDef(StaticText2.Caption, 0);
    DM1.qryNFCE_M.Post;

    // Commit/controlado por fora (TransmitirCupom), ent�o n�o commita aqui.

  except
    on E: Exception do
    begin
      ShowMessage('Erro ao salvar NFCe cancelada: ' + E.Message);
      // Log do erro para debug
      if DM1.ACBrNFe1.NotasFiscais.Count > 0 then
        DM1.ACBrNFe1.NotasFiscais.Items[0].GravarXML('erro_nfce_cancelada.xml');
    end;
  end;

  ShowMessage('Retorno:' +
    DM1.ACBrNFe1.WebServices.Enviar.cStat.ToString + ' - ' +
    DM1.ACBrNFe1.WebServices.Enviar.xMotivo);
end;


procedure TFBalcao.sTransmitida;
begin
  // VERIFICAR SE NFCe FOI GERADA
  if DM1.ACBrNFe1.NotasFiscais.Count = 0 then
  begin
    ShowMessage('Erro: NFC-e n�o foi gerada.');
    Exit;
  end;

  // VERIFICAR SE INFNFE EXISTE
  if not Assigned(DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.infNFe) then
  begin
    ShowMessage('Erro: infNFe n�o foi criada.');
    Exit;
  end;

  // VERIFICAR SE TEM PROTOCOLO (procNFe) � S� ATUALIZA SE J� ESTIVER AUTORIZADA
  if not Assigned(DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.procNFe) then
  begin
    ShowMessage(
      'NFC-e ainda n�o est� autorizada (sem protocolo).' + sLineBreak +
      'cStat Enviar: '  + IntToStr(DM1.ACBrNFe1.WebServices.Enviar.cStat)  + sLineBreak +
      'cStat Consulta: ' + IntToStr(DM1.ACBrNFe1.WebServices.Consulta.cStat)
    );
    Exit;
  end;

  try
    // POSICIONA NA NFC-E DA VENDA ATUAL
    DM1.qryNFCE_M.Close;
    DM1.qryNFCE_M.Params[0].Value := StrToIntDef(StaticText2.Caption, 0); // nota / fk_venda
    DM1.qryNFCE_M.Open;

    if DM1.qryNFCE_M.IsEmpty then
    begin
      ShowMessage('Registro da NFC-e n�o encontrado para a venda ' + StaticText2.Caption);
      Exit;
    end;

    // SALVA XML EM ARQUIVO (CASO QUEIRA AUDITAR)
    DM1.ACBrNFe1.NotasFiscais.Items[0].GravarXML('');

    // ATUALIZA CAMPOS NO BANCO
    if not (DM1.qryNFCE_M.State in dsEditModes) then
      DM1.qryNFCE_M.Edit;

    // CHAVE DE ACESSO (se existir)
    if DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.infNFe.ID <> '' then
      DM1.qryNFCE_MCHAVE.Value :=
        Copy(DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.infNFe.ID, 4, 100);

    // PROTOCOLO (procNFe sempre existe aqui)
    DM1.qryNFCE_MPROTOCOLO.Value :=
      DM1.ACBrNFe1.NotasFiscais.Items[0].NFe.procNFe.nProt;

    // XML COMPLETO
    DM1.qryNFCE_MXML.Value := DM1.ACBrNFe1.NotasFiscais.Items[0].XML;

    // STATUS / CONTROLES
    DM1.qryNFCE_MFLAG.Value         := 'N';
    DM1.qryNFCE_MABERTO.Value       := 'N';
    DM1.qryNFCE_MSITUACAO.Value     := 'T';        // TRANSMITIDA
    DM1.qryNFCE_MDATA_EMISSAO.Value := Date;
    DM1.qryNFCE_MDATA_SAIDA.Value   := Date;
    DM1.qryNFCE_MHORA_EMISSAO.Value := Time;
    DM1.qryNFCE_MHORA_SAIDA.Value   := Time;
    DM1.qryNFCE_MFK_VENDA.Value     := StrToIntDef(StaticText2.Caption, 0);

    DM1.qryNFCE_M.Post;
    if DM1.qryNFCE_M.Transaction.Active then
      DM1.qryNFCE_M.Transaction.Commit;

    // IMPRESS�O DA NFC-E
    if DM1.qryTerminalIMPRIME.AsString = 'S' then
      DM1.ACBrNFe1.NotasFiscais.Imprimir
    else
    begin
      if Application.MessageBox(
           PWideChar('Deseja Imprimir NFC-e?'),
           'Confirma��o',
           MB_YesNo) = IDYES then
        DM1.ACBrNFe1.NotasFiscais.Imprimir;
    end;

    if Parametro.NP then
    begin
      iF MessageDlgPT('IMPRIMIR NOTA PROMISS�RIA?', mtconfirmation, [mbYes, mbNo], 0) = mrYes then
        imprimir_np;
    end;

  except
    on E: Exception do
    begin
      ShowMessage('Erro ao salvar NFC-e no banco: ' + E.Message);
      // se der algum erro, grava o XML em arquivo para an�lise
      if DM1.ACBrNFe1.NotasFiscais.Count > 0 then
        DM1.ACBrNFe1.NotasFiscais.Items[0].GravarXML('erro_nfce.xml');
    end;
  end;
end;

procedure TFBalcao.ConfiguraNFCe;
var
  Ok: boolean;
begin
  DM1.qryTerminal.Close;
  DM1.qryTerminal.open;
  DM1.qryTerminal.Locate('nome', DM1.NomeTerminal, []);
  ConfiguraImpressora(DM1.qryTerminalTIPOIMPRESSORA.AsString);
  dm1.qryConfig.Close;
  dm1.qryConfig.Params[0].Value := GEmitente.IDEmitente;
  dm1.qryConfig.Open;
//  dm1.qryConfig.Edit;
  dm1.qryConsulta.Close;
  dm1.qryConsulta.SQL.Text := 'select CONTINGENCIA,PORTA,MODELO,NVIAS,IMPRIME,USAGAVETA from VENDAS_TERMINAIS where NOME=' + QuotedStr(dm1.Getcomputer);
  dm1.qryConsulta.Open;
  DiretoriosDeArquivos;
  if (dm1.qryConfig.IsEmpty) then
  begin
    ShowMessage('Configure os parametros para emiss�o do NFCe!');
    exit;
  end;
  with DM1.ACBrNFe1.Configuracoes.Geral do // configura��es gerais
  begin
    ExibirErroSchema := false;
    IdCSC := dm1.qryConfigIDTOKEN.AsString;
    CSC := dm1.qryConfigTOKEN.AsString;
    if dm1.qryConfigVISUALIZAERROSCHEMA.Value = 'S' then
      ExibirErroSchema := true;
    FormatoAlerta := '[ %TAGNIVEL%%TAG% ]   %DESCRICAO% - %MSG%'; //dm1.qryConfigFORMATOALERTA.Value;
    FormaEmissao := TpcnTipoEmissao(teNormal);
    ModeloDF := TpcnModeloDF(moNFCe);
    VersaoDF := TpcnVersaoDF(dm1.qryConfigVERSAODF.Value);
    CamposFatObrigatorios := false;
    if dm1.qryConfigAMBIENTE.Value = 1 then // homolloga��o
      CamposFatObrigatorios := true;
    Salvar := false;
    SSLLib := TSSLLib(dm1.qryConfigTIPO_EMISSAO.Value);
    SSLCryptLib := TSSLCryptLib(dm1.qryConfigCRYPTLIB.AsInteger);
    SSLHttpLib := TSSLHttpLib(dm1.qryConfigHTTPLIB.AsInteger);
    SSLXmlSignLib := TSSLXmlSignLib(dm1.qryConfigXMLSIGN.AsInteger);
    Salvar := true;
  end;
  // certificado
  DM1.ACBrNFe1.Configuracoes.Certificados.Senha := dm1.qryConfigSENHACERTIFICADO.Value;
  DM1.ACBrNFe1.Configuracoes.Certificados.ArquivoPFX := dm1.qryConfigCAMINHO_CERTIFICADO.Value;
  DM1.ACBrNFe1.Configuracoes.Certificados.NumeroSerie := dm1.qryConfigNUMEROSERIECERTFICADO.Value;
  // DM1.ACBrNFe1.SSL.CarregarCertificado;

   DM1.ACBrNFe1.Configuracoes.WebServices.UF := dm1.qryConfigUF.AsString;
    DM1.ACBrNFe1.Configuracoes.WebServices.Ambiente := StrToTpAmb(Ok, IntToStr(dm1.qryConfigAMBIENTE.Value + 1));
    DM1.ACBrNFe1.Configuracoes.WebServices.Visualizar := false;
    if dm1.qryConfigVISUALIZAR.Value = 'S' then
      DM1.ACBrNFe1.Configuracoes.WebServices.Visualizar := true;
    DM1.ACBrNFe1.Configuracoes.WebServices.Salvar := false;
    if dm1.qryConfigSALVARSOAP.Value = 'S' then
      DM1.ACBrNFe1.Configuracoes.WebServices.Salvar := true;
    DM1.ACBrNFe1.Configuracoes.WebServices.AjustaAguardaConsultaRet := false;
    if dm1.qryConfigAJUSTARAUTO.Value = 'S' then
      DM1.ACBrNFe1.Configuracoes.WebServices.AjustaAguardaConsultaRet := true;
    if NaoEstaVazio(dm1.qryConfigAGUARDAR.AsString) then
      DM1.ACBrNFe1.Configuracoes.WebServices.AguardarConsultaRet := ifThen(StrToInt(dm1.qryConfigAGUARDAR.AsString) < 1000, StrToInt(dm1.qryConfigAGUARDAR.AsString) * 1000, StrToInt(dm1.qryConfigAGUARDAR.AsString))
    else
    begin
      dm1.qryConfig.Edit;
      dm1.qryConfigAGUARDAR.AsString := IntToStr(DM1.ACBrNFe1.Configuracoes.WebServices.AguardarConsultaRet);
    end;
    if NaoEstaVazio(dm1.qryConfigTENTATIVAS.AsString) then
      DM1.ACBrNFe1.Configuracoes.WebServices.Tentativas := StrToInt(dm1.qryConfigTENTATIVAS.AsString)
    else
      dm1.qryConfigTENTATIVAS.AsString := IntToStr(DM1.ACBrNFe1.Configuracoes.WebServices.Tentativas);
    if NaoEstaVazio(dm1.qryConfigINTERVALO.AsString) then
      DM1.ACBrNFe1.Configuracoes.WebServices.IntervaloTentativas := ifThen(StrToInt(dm1.qryConfigINTERVALO.AsString) < 1000, StrToInt(dm1.qryConfigINTERVALO.AsString) * 1000, StrToInt(dm1.qryConfigINTERVALO.AsString))
    else
      dm1.qryConfigINTERVALO.AsString := IntToStr(DM1.ACBrNFe1.Configuracoes.WebServices.IntervaloTentativas);
    DM1.ACBrNFe1.Configuracoes.WebServices.ProxyHost := '';
    DM1.ACBrNFe1.Configuracoes.WebServices.ProxyPort := '';
    DM1.ACBrNFe1.Configuracoes.WebServices.ProxyUser := '';
    DM1.ACBrNFe1.Configuracoes.WebServices.ProxyPass := '';
    DM1.ACBrNFe1.SSL.SSLType := TSSLType(dm1.qryconfigSSL_TIPO.AsInteger);

  with DM1.ACBrNFe1.Configuracoes.Arquivos do
  // configura caminho dos arqivos
  begin
    Salvar := true;
    SepararPorMes := true;
    AdicionarLiteral := false;
    if dm1.qryConfigLITERAL.Value = 'S' then
      AdicionarLiteral := true;
    EmissaoPathNFe := true;
    SalvarEvento := true;
    SepararPorCNPJ := true;
    SepararPorModelo := false;
    PathSalvar := dm1.qryConfigPATHSALVARNFE.Value;
    PathSchemas := dm1.qryConfigPATHSCHEMAS_NFE.AsString;
    PathNFe := dm1.qryConfigPATHENVIADA_NFE.Value;
    PathInu := dm1.qryConfigPATHINUTI_NFE.Value;
    PathEvento := dm1.qryConfigPATHEVENTO.Value;
  end;
  if DM1.ACBrNFe1.DANFE <> nil then
  begin
     //if not dm1.qryConfigLOGOMARCA.IsNull then
     if Parametro.LOGO_NFE then
      DM1.ACBrNFe1.DANFE.logo := parametro.LOCAL_LOGO_NFE
      // 'C:\DIGISAT\SUITEG5\PEDIDOS\LOGO\LOGO.JPG' // dm1.qryConfigLOGOMARCA.Value;
      else DM1.ACBrNFe1.DANFE.Logo := '';
    DM1.ACBrNFe1.DANFE.PathPDF := dm1.qryConfigPATHPDF_NFE.Value;
    DM1.ACBrNFe1.DANFE.MargemEsquerda := 5;
    DM1.ACBrNFe1.DANFE.MargemDireita := 0.5;
  end;
  DM1.ACBrNFeDANFCEFR1.FastFile := ExtractFilePath(Application.ExeName) + '\Relatorios\DANFeNFCe.fr3';
  DM1.ACBrNFeDANFCEFR1.Sistema := 'IN9VE SISTEMAS';
  DM1.ACBrNFeDANFCEFR1.Site := ''; // #VERIFICAR
  if not dm1.qryConfigLOGOMARCA.IsNull then
    DM1.ACBrNFeDANFCEFR1.logo := dm1.qryConfigLOGOMARCA.Value;
  DM1.ACBrNFeDANFCEFR1.PathPDF := dm1.qryConfigPATHPDF_NFE.Value;
  DM1.ACBrNFeDANFCEFR1.MargemEsquerda := 5;
  DM1.ACBrNFeDANFCEFR1.MargemDireita := 0.5;
end;
procedure TFBalcao.VerificarArquivo(const CaminhoArquivo: string);
begin
  if FileExists(CaminhoArquivo) then
  begin
    LOGO_BALCAO_STATUS := true;
    //ShowMessage('O arquivo existe: ' + CaminhoArquivo);
  end
  else
  begin
    ShowMessage('Aviso: O arquivo n�o foi encontrado: ' + CaminhoArquivo);
    ShowMessage(' Favor criar o ARQUIVO, ou informar na Tabela Parametros que LOGO_BALCAO � falso.');
    LOGO_BALCAO_STATUS := false;
  end;
end;
//procedure TFBalcao.Imprimir_Cupom_Compacto;
//var
//  cidade, sigla: string[40];
//  compl, cep: string;
//  tel, ende, bairro, num, Fantasia: string;
//  codemitente: Integer;
//  PDF, PASTA: string;
//  ie, cnpj : string;
//begin
//  ende := '';
//  num := '';
//  bairro := '';
//  cidade := '';
//  sigla := '';
//  compl := '';
//  cep := '';
//
//  fimp1 := Tfimp1.Create(Application);
//
//  fimp1.ppDBText22.datapipiline := DSTmpItens;
//  fimp1.ppDBText23.datapapiline := DSTmpItens;
//  fimp1.ppDBText24.datapapiline := DSTmpItens;
//  fimp1.ppDBText25.datapapiline := DSTmpItens;
//  fimp1.ppDBText26.datapapiline := DSTmpItens;
//  fimp1.ppDBText27.datapapiline := DSTmpItens;
//  fimp1.ppDBText28.datapapiline := DSTmpItens;
//  fimp1.ppDBText29.datapapiline := DSTmpItens;
//
//  Fimp1.ppfantasia.Caption := GEmitente.Fantasia;
//  FIMP1.PPENDERECO.CAPTION := Gemitente.Endereco + ' , ' + GEmitente.Numero + ' - ' + GEmitente.Bairro;
//  fimp1.ppcnpj.caption := 'CNPJ: ' + GEmitente.CPFCNPJ + '      ' + 'IE: ' + GEmitente.InscRG ;
//  Fimp1.ppdata.Caption := lblData.Caption+ '                ' + lblHora.Caption + '                ' + 'No.: ' + StaticText2.Caption;
//  if lancado = '0' then
//  Fimp1.ppespecie.Caption := 'Tipo: PRE VENDA          VENDEDOR: ' + StaticText5.Caption else
//  Fimp1.ppespecie.Caption := 'Tipo: ' + copy(FMetodoPagto, 3, 5) + '  VENDEDOR: ' + StaticText5.Caption;
//
//  chama_temp;
//
//  fimp1.ppqtd.caption := formatfloat('0.00', StrToFloatDef(label14.Caption,0) );
//  fimp1.pptotal.caption := formatfloat('0.00', StrToFloatDef(label16.Caption,0) );
//  fimp1.pptotalpago.caption := formatfloat('0.00', StrToFloatDef(label14.Caption,0) );
//  fimp1.pptroco.caption := formatfloat('0.00', StrToFloatDef(label16.Caption,0) );
//
//  fimp1.ppcupom.print;
//end;
procedure TFBalcao.Imprimir_Cupom_Compacto;
var
  cidade, sigla: string[40];
  compl, cep: string;
  tel, ende, bairro, num, Fantasia: string;
  codemitente: Integer;
  PDF, PASTA: string;
  ie, cnpj : string;
begin
  ende := '';
  num := '';
  bairro := '';
  cidade := '';
  sigla := '';
  compl := '';
  cep := '';
  ppfantasia.Caption := GEmitente.Fantasia;
  PPENDERECO.CAPTION := Gemitente.Endereco + ' , ' + GEmitente.Numero + ' - ' + GEmitente.Bairro;
  ppcnpj.caption := 'CNPJ: ' + GEmitente.CPFCNPJ + '      ' + 'IE: ' + GEmitente.InscRG;
  // Ajuste de seguran�a para valores num�ricos
  ppqtd.caption := FormatFloat('0.00', StrToFloatDef(Label14.Caption, 0));
  pptotal.caption := FormatFloat('0.00', StrToFloatDef(Label16.Caption, 0));
  pptotalpago.caption := FormatFloat('0.00', StrToFloatDef(Label14.Caption, 0));
  pptroco.caption := FormatFloat('0.00', StrToFloatDef(Label16.Caption, 0));
  // Impress�o do relat�rio
  ppcupom.Print;
end;
function TFBalcao.Getcomputer: String;
var
  lpBuffer: PChar;
  nSize: DWord;
const
  Buff_Size = MAX_COMPUTERNAME_LENGTH + 1;
begin
  nSize := Buff_Size;
  lpBuffer := StrAlloc(Buff_Size);
  GetComputerName(lpBuffer, nSize);
  result := String(lpBuffer);
  StrDispose(lpBuffer);
end;
{-----------------------------------------}
{  GRAVAR  �  1 transa��o + retry         }
{-----------------------------------------}

//procedure TFbalcao.gravar;
//var
//  tent        : Integer;
//  deveImprimir: Boolean;
//  cupomAtual  : string;
//begin
//  // Pr�-consulta: total dos itens tempor�rios
//  qryConsulta.Transaction := DM1.TRANS2;
//  qryConsulta.Database    := DM1.Data2;
//  qryConsulta.Close;
//  qryConsulta.SQL.Text :=
//    'select sum(total) as tot '+
//    'from frente_tmpitvendas '+
//    'where cupom = :d0 and tipo = 1';
//  qryConsulta.ParamByName('d0').AsString := StaticText2.Caption;
//  qryConsulta.Open;
//
//  desconto := 0;
//
//  // Decidir antes se vai imprimir (pedido simples) ou transmitir fiscal
//  deveImprimir := not FTransmitirDocumento;
//
//  // =========================
//  // BLOCO TRANSACIONAL (retry)
//  // =========================
//  for tent := 1 to MAX_RETRY do
//  try
//    if not DM1.TRANS2.InTransaction then
//      DM1.TRANS2.StartTransaction;
//
//    // Gera a SEQU�NCIA dentro da transa��o (evita corrida)
//    qryConsulta.Transaction := DM1.TRANS2;
//    qryConsulta.Database    := DM1.Data2;
//    qryConsulta.Close;
//    qryConsulta.SQL.Text :=
//      'select coalesce(max(sequencia),0)+1 as nextseq from vendas';
//    qryConsulta.Open;
//    FSequencia := qryConsulta.FieldByName('nextseq').AsString;
//
//    if Parametro.SALVA_VENDA_FISCAL_BALCAO then
//    begin
//      // Persiste cabe�alho + itens
//      s_vendas;
//
//      if Parametro.SALVA_ITEVENDAS_BALCAO then
//      begin
//        // Verifica se h� itens em frente_tmpitvendas
//        qryConsulta.Close;
//        qryConsulta.SQL.Text :=
//          'select count(*) as qtd from frente_tmpitvendas '+
//          'where cupom = :d0 and tipo = 1';
//        qryConsulta.ParamByName('d0').AsString := StaticText2.Caption;
//        qryConsulta.Open;
//
//        if qryConsulta.FieldByName('qtd').AsInteger = 0 then
//          raise Exception.Create(
//            Format('Nenhum item encontrado em frente_tmpitvendas para salvar. Cupom: %s',
//              [StaticText2.Caption]));
//
//        // Copia itens para ITEVENDAS
//        s_itevendas;
//
//        // Confirma itens em ITEVENDAS
//        qryConsulta.Close;
//        qryConsulta.SQL.Text :=
//          'select count(*) as qtd from itevendas '+
//          'where nota = :nota and origem = ''BA''';
//        qryConsulta.ParamByName('nota').AsString := StaticText2.Caption;
//        qryConsulta.Open;
//
//        if qryConsulta.FieldByName('qtd').AsInteger = 0 then
//          raise Exception.Create(
//            Format('s_itevendas foi executado mas nenhum item foi salvo em itevendas. '+
//                   'Cupom: %s.', [StaticText2.Caption]));
//      end
//      else
//        raise Exception.Create('Parametro.SALVA_ITEVENDAS_BALCAO est� desabilitado.');
//    end
//    else
//      raise Exception.Create('Parametro.SALVA_VENDA_FISCAL_BALCAO est� desabilitado.');
//
//    DM1.TRANS2.Commit;
//    Break; // saiu do retry
//  except
//    on E: EIBInterBaseError do
//    begin
//      if DM1.TRANS2.InTransaction then
//        DM1.TRANS2.Rollback;
//
//      if IsRetryableIBError(E) and (tent < MAX_RETRY) then
//      begin
//        Sleep(120 + 80 * tent);
//        Continue;
//      end;
//
//      raise;
//    end;
//
//    on E: Exception do
//    begin
//      if DM1.TRANS2.InTransaction then
//        DM1.TRANS2.Rollback;
//
//      ShowMessage('Erro em gravar: ' + E.Message);
//      raise;
//    end;
//  end;
//
//  // =========================
//  // P�S-COMMIT
//  // =========================
//  if deveImprimir then
//  begin
//    // --- fluxo de PEDIDO apenas (sem NFC-e) ---
//    if (Parametro.laser = 1) or (Parametro.laser = 5) then
//    begin
//      if MessageDlgPT('Deseja IMPRIMIR esse PEDIDO?',
//                      mtConfirmation, [mbYes, mbNo], 0) = mrYes then
//        imprimir_pedido;
//
//      if MessageDlgPT('Deseja 2� Via do Pedido?',
//                      mtConfirmation, [mbYes, mbNo], 0) = mrYes then
//        imprimir_pedido;
//    end
//    else if Parametro.laser = 2 then
//    begin
//      if MessageDlgPT('Deseja IMPRIMIR esse PEDIDO?',
//                      mtConfirmation, [mbYes, mbNo], 0) = mrYes then
//        imprimir_40;
//
//      if MessageDlgPT('Deseja 2� Via do Pedido?',
//                      mtConfirmation, [mbYes, mbNo], 0) = mrYes then
//        imprimir_40;
//    end
//    else
//    begin
//      if Parametro.LASER = 3 then
//      begin
//        if Parametro.IMPRIMIR_CUPOM then
//          imprimir_40_new
//        else if MessageDlgPT('DESEJA IMPRIMIR 1� VIA DO CUPOM?',
//                             mtConfirmation, [mbYes, mbNo], 0) = mrYes then
//          imprimir_40_new;
//
//        if (Label9.Caption <> '0') and Parametro.NP then
//          if MessageDlgPT('IMPRIMIR NOTA PROMISS�RIA?',
//                          mtConfirmation, [mbYes, mbNo], 0) = mrYes then
//            imprimir_np;
//
//        if Parametro.VALE_PRESENTE_BALCAO then
//          valepresente;
//      end
//      else
//      begin
//        if fimp = nil then
//          fimp := Tfimp.Create(Application);
//        try
//          RLPrinter.PrinterName := Parametro.impressora;
//          fimp.RLReport10.PrintDialog := False;
//          fimp.RLReport10.Print;
//        finally
//          fimp.Release;
//          fimp := nil;
//        end;
//        Fbalcao.SetFocus;
//      end;
//
//      if Parametro.NVIAS then
//        if MessageDlgPT('DESEJA IMPRIMIR 2� VIA DO CUPOM?',
//                        mtConfirmation, [mbYes, mbNo], 0) = mrYes then
//          imprimir_40_new;
//    end;
//  end
//  else
//  begin
//    // --- fluxo fiscal (NFC-e / SAT) ---
//    try
//      if not PARAMETRO.NAO_GERA_PEDIDO then
//      begin
//        // s_vendas / s_itevendas j� foram salvos acima
//      end;
//
//      // Garante itens em ITEVENDAS antes da transmiss�o
//      qryConsulta.Transaction := DM1.TRANS2;
//      qryConsulta.Database    := DM1.Data2;
//
//      if not DM1.TRANS2.InTransaction then
//        DM1.TRANS2.StartTransaction;
//
//      qryConsulta.Close;
//      qryConsulta.SQL.Text :=
//        'select count(*) as qtd from itevendas '+
//        'where nota = :nota and origem = ''BA''';
//      qryConsulta.ParamByName('nota').AsString := StaticText2.Caption;
//      qryConsulta.Open;
//
//      if qryConsulta.FieldByName('qtd').AsInteger = 0 then
//        raise Exception.Create(
//          Format('ERRO CR�TICO: Nenhum item encontrado em itevendas antes de TransmitirCupom. '+
//                 'Cupom: %s.', [StaticText2.Caption]));
//
//      if DM1.TRANS2.InTransaction then
//        DM1.TRANS2.Commit;
//
//      // Emiss�o do documento fiscal
//      if not TransmitirCupom then
//      begin
//        // se falhou na transmiss�o, estorna tudo (venda + NFC-e local)
//        try
//          EstornaVenda;
//        except
//          on E: Exception do
//            ShowMessage('Falha ao estornar venda ap�s erro na emiss�o fiscal: ' +
//                        E.Message);
//        end;
//      end
//      else
//      begin
//        // NFC-e/CF-e transmitida com sucesso
//        Edit1.Text := '0001';
//      end;
//    except
//      on E: Exception do
//      begin
//        ShowMessage('Falha ao emitir documento fiscal.' + sLineBreak +
//                    'Erro: ' + E.Message);
//        raise;
//      end;
//    end;
//  end;
//
//  // Atualiza grid/estado da UI
//  cupomAtual := StaticText2.Caption;
//
//  if StaticText2.Caption <> cupomAtual then
//    StaticText2.Caption := cupomAtual;
//
//  try
//    qryTMPItens.Transaction := DM1.TRANS2;
//    qryTMPItens.Database    := DM1.Data2;
//    qryTMPItens.Close;
//    qryTMPItens.SQL.Text :=
//      'select * from frente_tmpitvendas '+
//      'where cupom = :d0 and tipo = 1 '+
//      'order by cupom, item';
//    qryTMPItens.ParamByName('d0').AsString := cupomAtual;
//    qryTMPItens.Open;
//
//    if qryTMPItens.IsEmpty then
//    begin
//      qryConsulta.Close;
//      qryConsulta.SQL.Text :=
//        'select count(*) as qtd from frente_tmpitvendas '+
//        'where cupom = :d0 and tipo = 1';
//      qryConsulta.ParamByName('d0').AsString := cupomAtual;
//      qryConsulta.Open;
//
//      if qryConsulta.FieldByName('qtd').AsInteger > 0 then
//      begin
//        qryTMPItens.Close;
//        qryTMPItens.Open;
//      end;
//    end;
//  except
//    on E: Exception do
//    begin
//      try
//        qryTMPItens.Close;
//        qryTMPItens.SQL.Text :=
//          'select * from frente_tmpitvendas '+
//          'where cupom = :d0 and tipo = 1 '+
//          'order by cupom, item';
//        qryTMPItens.ParamByName('d0').AsString := cupomAtual;
//        qryTMPItens.Open;
//      except
//        // ignora
//      end;
//    end;
//  end;
//
//  if StaticText2.Caption <> cupomAtual then
//    StaticText2.Caption := cupomAtual;
//
//  pnlCaixaFechado.Visible := True;
//  BitBtn1.Enabled         := True;
//  BitBtn2.Enabled         := False;
//  BitBtn6.Enabled         := False;
//  Edit2.Enabled           := False;
//  FModoNovo                     := '0';
//end;

procedure TFbalcao.gravar;
var
  tent            : Integer;
  deveImprimir    : Boolean;
  cupomAtual      : string;
  salvaVendaFiscal: Boolean;
begin
  // Pr�-consulta: total dos itens tempor�rios
  qryConsulta.Transaction := DM1.TRANS2;
  qryConsulta.Database    := DM1.Data2;
  qryConsulta.Close;
  qryConsulta.SQL.Text :=
    'select sum(total) as tot '+
    'from frente_tmpitvendas '+
    'where cupom = :d0 and tipo = 1';
  qryConsulta.ParamByName('d0').AsString := StaticText2.Caption;
  qryConsulta.Open;

  desconto := 0;

  // Se deve apenas imprimir pedido (sem transmiss�o fiscal)
  deveImprimir := not FTransmitirDocumento;

  // ============================
  // REGRA DE SALVAMENTO
  // ============================
  // - Para pedidos (sem transmiss�o fiscal): sempre salva (para manter hist�rico).
  // - Para venda fiscal:
  //     * imgDoc.Visible = False -> ignora par�metro e salva sempre
  //     * imgDoc.Visible = True  -> usa Parametro.SALVA_VENDA_FISCAL_BALCAO
  if deveImprimir then
    salvaVendaFiscal := True
  else
  begin
    if not imgDoc.Visible then
      salvaVendaFiscal := True
    else
      salvaVendaFiscal := Parametro.SALVA_VENDA_FISCAL_BALCAO;
  end;

  // ==========================
  // BLOCO TRANSACIONAL
  // ==========================
  for tent := 1 to MAX_RETRY do
  try
    if not DM1.TRANS2.InTransaction then
      DM1.TRANS2.StartTransaction;

    // Gera sequ�ncia
    qryConsulta.Transaction := DM1.TRANS2;
    qryConsulta.Database    := DM1.Data2;
    qryConsulta.Close;
    qryConsulta.SQL.Text :=
      'select coalesce(max(sequencia),0)+1 as nextseq from vendas';
    qryConsulta.Open;
    FSequencia := qryConsulta.FieldByName('nextseq').AsString;

    // Salva cabe�alho/itens APENAS se salvaVendaFiscal = True
    if salvaVendaFiscal then
    begin
      // Cabe�alho
      s_vendas;

      // Itens
      if Parametro.SALVA_ITEVENDAS_BALCAO then
      begin
        qryConsulta.Close;
        qryConsulta.SQL.Text :=
          'select count(*) as qtd from frente_tmpitvendas '+
          'where cupom = :d0 and tipo = 1';
        qryConsulta.ParamByName('d0').AsString := StaticText2.Caption;
        qryConsulta.Open;

        if qryConsulta.FieldByName('qtd').AsInteger = 0 then
          raise Exception.Create(
            Format('Nenhum item encontrado em frente_tmpitvendas para salvar. Cupom: %s',
              [StaticText2.Caption]));

        s_itevendas;

        qryConsulta.Close;
        qryConsulta.SQL.Text :=
          'select count(*) as qtd from itevendas '+
          'where nota = :nota and origem = ''BA''';
        qryConsulta.ParamByName('nota').AsString := StaticText2.Caption;
        qryConsulta.Open;

        if qryConsulta.FieldByName('qtd').AsInteger = 0 then
          raise Exception.Create(
            Format('Nenhum item foi salvo em itevendas. Cupom: %s.',
                   [StaticText2.Caption]));
      end
      else
        raise Exception.Create('Parametro.SALVA_ITEVENDAS_BALCAO est� desabilitado.');
    end
    else
    begin
      // N�o salva venda nem itens (par�metro desligado para venda fiscal),
      // mas tamb�m N�O bloqueia a opera��o.
      // Apenas segue adiante para impress�o/transmiss�o.
    end;

    DM1.TRANS2.Commit;
    Break;

  except
    on E: EIBInterBaseError do
    begin
      if DM1.TRANS2.InTransaction then
        DM1.TRANS2.Rollback;

      if IsRetryableIBError(E) and (tent < MAX_RETRY) then
      begin
        Sleep(120 + 80 * tent);
        Continue;
      end;

      raise;
    end;

    on E: Exception do
    begin
      if DM1.TRANS2.InTransaction then
        DM1.TRANS2.Rollback;

      ShowMessage('Erro em gravar: ' + E.Message);
      raise;
    end;
  end;

  // =====================================
  // P�S-COMMIT
  // =====================================

  if deveImprimir then
  begin
    // ---- Fluxo de PEDIDO (sem NFC-e / SAT) ----
    if (Parametro.laser = 1) or (Parametro.laser = 5) then
    begin
      if MessageDlgPT('Deseja IMPRIMIR esse PEDIDO?',
                      mtConfirmation, [mbYes, mbNo], 0) = mrYes then
        imprimir_pedido;

      if MessageDlgPT('Deseja 2a Via do Pedido?',
                      mtConfirmation, [mbYes, mbNo], 0) = mrYes then
        imprimir_pedido;
    end
    else if Parametro.laser = 2 then
    begin
      if MessageDlgPT('Deseja IMPRIMIR esse PEDIDO?',
                      mtConfirmation, [mbYes, mbNo], 0) = mrYes then
        imprimir_40;

      if MessageDlgPT('Deseja 2a Via do Pedido?',
                      mtConfirmation, [mbYes, mbNo], 0) = mrYes then
        imprimir_40;
    end
    else
    begin
      if Parametro.LASER = 3 then
      begin
        if Parametro.IMPRIMIR_CUPOM then
          imprimir_40_new
        else if MessageDlgPT('DESEJA IMPRIMIR 1� VIA DO CUPOM?',
                             mtConfirmation, [mbYes, mbNo], 0) = mrYes then
          imprimir_40_new;

        if (Label9.Caption <> '0') and Parametro.NP then
          if MessageDlgPT('IMPRIMIR NOTA PROMISS�RIA?',
                          mtConfirmation, [mbYes, mbNo], 0) = mrYes then
            imprimir_np;

        if Parametro.VALE_PRESENTE_BALCAO then
          valepresente;

        if Parametro.VALE_TROCA_BALCAO then
          vale_troca;
      end
      else
      begin
        if fimp = nil then
          fimp := Tfimp.Create(Application);
        try
          RLPrinter.PrinterName := Parametro.impressora;
          fimp.RLReport10.PrintDialog := False;
          fimp.RLReport10.Print;
        finally
          fimp.Release;
          fimp := nil;
        end;
        Fbalcao.SetFocus;
      end;

      if Parametro.NVIAS then
        if MessageDlgPT('DESEJA IMPRIMIR 2a VIA DO CUPOM?',
                        mtConfirmation, [mbYes, mbNo], 0) = mrYes then
          imprimir_40_new;
    end;
  end
  else
  begin
    // ---- Fluxo FISCAL (NFC-e / SAT) ----
    try
      if not PARAMETRO.NAO_GERA_PEDIDO then
      begin
        // s_vendas / s_itevendas j� foram salvos acima (se salvaVendaFiscal = True)
      end;

      // Garante itens em ITEVENDAS apenas se optou por salvar
      if salvaVendaFiscal then
      begin
        qryConsulta.Transaction := DM1.TRANS2;
        qryConsulta.Database    := DM1.Data2;

        if not DM1.TRANS2.InTransaction then
          DM1.TRANS2.StartTransaction;

        qryConsulta.Close;
        qryConsulta.SQL.Text :=
          'select count(*) as qtd from itevendas '+
          'where nota = :nota and origem = ''BA''';
        qryConsulta.ParamByName('nota').AsString := StaticText2.Caption;
        qryConsulta.Open;

        if qryConsulta.FieldByName('qtd').AsInteger = 0 then
          raise Exception.Create(
            Format('Nenhum item encontrado em itevendas antes de TransmitirCupom. Cupom: %s.',
                   [StaticText2.Caption]));

        if DM1.TRANS2.InTransaction then
          DM1.TRANS2.Commit;
      end;

      // Emiss�o do documento fiscal (sempre tenta, mesmo se n�o salvou venda)
      if not TransmitirCupom then
      begin
        try
          EstornaVenda;
        except
          on E: Exception do
            ShowMessage('Falha ao estornar venda ap�s erro fiscal: ' + E.Message);
        end;
      end
      else
        Edit1.Text := '0001';

    except
      on E: Exception do
      begin
        ShowMessage('Falha ao emitir documento fiscal.' + sLineBreak +
                    'Erro: ' + E.Message);
        raise;
      end;
    end;
  end;

  // Atualiza grid/estado da UI
  cupomAtual := StaticText2.Caption;

  try
    qryTMPItens.Transaction := DM1.TRANS2;
    qryTMPItens.Database    := DM1.Data2;
    qryTMPItens.Close;
    qryTMPItens.SQL.Text :=
      'select * from frente_tmpitvendas '+
      'where cupom = :d0 and tipo = 1 '+
      'order by cupom, item';
    qryTMPItens.ParamByName('d0').AsString := cupomAtual;
    qryTMPItens.Open;

    if qryTMPItens.IsEmpty then
    begin
      qryConsulta.Close;
      qryConsulta.SQL.Text :=
        'select count(*) as qtd from frente_tmpitvendas '+
        'where cupom = :d0 and tipo = 1';
      qryConsulta.ParamByName('d0').AsString := cupomAtual;
      qryConsulta.Open;

      if qryConsulta.FieldByName('qtd').AsInteger > 0 then
      begin
        qryTMPItens.Close;
        qryTMPItens.Open;
      end;
    end;

  except
    on E: Exception do
    begin
      try
        qryTMPItens.Close;
        qryTMPItens.SQL.Text :=
          'select * from frente_tmpitvendas '+
          'where cupom = :d0 and tipo = 1 '+
          'order by cupom, item';
        qryTMPItens.ParamByName('d0').AsString := cupomAtual;
        qryTMPItens.Open;
      except
        // ignora
      end;
    end;
  end;

  pnlCaixaFechado.Visible := True;
  BitBtn1.Enabled         := True;
  BitBtn2.Enabled         := False;
  BitBtn6.Enabled         := False;
  Edit2.Enabled           := False;
  FModoNovo                     := '0';
end;


{-----------------------------------------}
{  S_VENDAS  �  usa a MESMA transa��o     }
{-----------------------------------------}
procedure TFbalcao.s_vendas;
var
  nComanda, nMesa, NPessoas: Integer;
begin
  qryExecutar.Transaction := DM1.TRANS2;
  qryExecutar.Database    := DM1.Data2;
  qryExecutar.Close;
  qryExecutar.SQL.Clear;
  qryExecutar.SQL.Add(
    'update vendas set '+
    '  cliente     = :d0, '+
    '  data_saida  = :d1, '+
    '  hora_saida  = :d2, '+
    '  formas_pgto = :d3, '+
    '  tot_produtos= :d4, '+
    '  total       = :d5, '+
    '  operador    = :d6, '+
    '  sequencia   = :d7, '+
    '  avista      = :d8, '+
    '  modelo      = :d9, '+
    '  serie       = :d10, '+
    '  subserie    = :d11, '+
    '  desconto    = :d12, '+
    '  acrescimo   = :d13, '+
    '  especie     = :d14, '+
    '  loja        = :d15, '+
    '  vale        = :d16, '+
    '  dinheiro    = :d17, '+
    '  cheque      = :d18, '+
    '  cartao      = :d19, '+
    '  boleto      = :d20, '+
    '  troco       = :d21, '+
    '  quantidade  = :d22, '+
    '  lancado     = :d23, '+
    '  vendedor    = :d24, '+
    '  caixa       = :d25, '+
    '  comanda   = :comanda, '+
    '  mesa      = :mesa, '+
    '  numero_pessoas = :numero_pessoas '+
    'where nota    = :d26 '+
    '  and origem  = :d27');

  qryExecutar.ParamByName('d0').AsInteger := StrToIntDef(Label9.Caption, 0);
  qryExecutar.ParamByName('d1').AsDate    := StrToDate(Label11.Caption);
  qryExecutar.ParamByName('d2').AsTime    := StrToTime(Label12.Caption);
  qryExecutar.ParamByName('d3').AsString  := ComboBox1.Text;
  qryExecutar.ParamByName('d4').AsFloat   :=
    (StrToFloatDef(Label16.Caption, 0) + rDESCO - RACRESCIMO);
  qryExecutar.ParamByName('d5').AsFloat   := StrToFloatDef(Label16.Caption, 0);
  qryExecutar.ParamByName('d6').AsInteger := GUsuario.Operador;
  qryExecutar.ParamByName('d7').AsString  := FSequencia;
  qryExecutar.ParamByName('d8').AsString  := '1';

  qryExecutar.ParamByName('d9').AsString  := 'D2';
  qryExecutar.ParamByName('d10').AsString := '001';
  qryExecutar.ParamByName('d11').AsString := '01';

  qryExecutar.ParamByName('d12').AsFloat  := rDESCO;
  qryExecutar.ParamByName('d13').AsFloat  := RACRESCIMO;

  if ComboBox1.Text = '� VISTA' then
    qryExecutar.ParamByName('d14').AsString := Especie
  else
    qryExecutar.ParamByName('d14').AsString := 'CARTEIRA';

  qryExecutar.ParamByName('d15').AsString := atacado;
  qryExecutar.ParamByName('d16').AsFloat  := RVALE;

  if Especie = 'DINHEIRO' then
    qryExecutar.ParamByName('d17').AsFloat := StrToFloatDef(FloatToStr(rSUBT), 0)
  else if Especie = 'CHEQUE' then
    qryExecutar.ParamByName('d18').AsFloat := StrToFloatDef(FloatToStr(rSUBT), 0)
  else if (Especie = 'CARTAO') or (Especie = 'DEBITO') or (Especie = 'CREDITO') then
    qryExecutar.ParamByName('d19').AsFloat := StrToFloatDef(FloatToStr(rSUBT), 0)
  else if Especie = 'BOLETO' then
    qryExecutar.ParamByName('d20').AsFloat := StrToFloatDef(FloatToStr(rSUBT), 0);

  qryExecutar.ParamByName('d21').AsFloat  := rTROCO;
  qryExecutar.ParamByName('d22').AsString := Label14.Caption;
  qryExecutar.ParamByName('d23').AsString := 'EFETIVADO';

  if Parametro.VENDEDOR then
    qryExecutar.ParamByName('d24').AsInteger := StrToIntDef(Edit3.Text, 0)
  else
    qryExecutar.ParamByName('d24').AsInteger := 0;

  qryExecutar.ParamByName('d25').AsInteger :=
    StrToIntDef(DM1.TERMINAL, 1);

  qryExecutar.ParamByName('d26').AsString  :=
    AjustaStr_zero_esq(StaticText2.Caption, 6);
  qryExecutar.ParamByName('d27').AsString  := 'BA';

  if not TryStrToInt(edtComanda.Text, nComanda) then
    nComanda := 0;
  if not TryStrToInt(edtMesa.Text, nMesa) then
    nMesa := 0;

  qryExecutar.ParamByName('comanda').AsInteger := nComanda;
  qryExecutar.ParamByName('mesa').AsInteger    := nMesa;
  qryExecutar.ParamByName('numero_pessoas').AsInteger := 0;

  qryExecutar.ExecSQL;
end;

{-----------------------------------------}
{  S_ITEVENDAS  �  mesma transa��o + ordem}
{-----------------------------------------}
procedure TFbalcao.s_itevendas;
var
  contador: Integer;
  qryVerificaDuplicidade: TIBQuery;
  itensProcessados: Integer; // Contador de itens processados para debug
begin
  // todas as queries usam a MESMA transa��o
  qryConsulta.Transaction := DM1.TRANS2;
  qryTMPItens.Transaction := DM1.TRANS2;
  qryExecutar.Transaction := DM1.TRANS2;
  qryConsulta.Database := DM1.Data2;
  qryTMPItens.Database := DM1.Data2;
  qryExecutar.Database := DM1.Data2;
  qryVerificaDuplicidade := TIBQuery.Create(nil);
  try
    qryVerificaDuplicidade.Database    := DM1.Data2;
    qryVerificaDuplicidade.Transaction := DM1.TRANS2;
    // pr�ximo item
    qryConsulta.Close;
    qryConsulta.SQL.Text :=
      'SELECT COALESCE(MAX(item), 0) + 1 AS NextItem '+
      'FROM itevendas WHERE nota = :nota AND origem = :origem';
    qryConsulta.ParamByName('nota').AsString   := StaticText2.Caption;
    qryConsulta.ParamByName('origem').AsString := 'BA';
    qryConsulta.Open;
    contador := qryConsulta.FieldByName('NextItem').AsInteger;
    // pega itens tempor�rios SEMPRE na mesma ordem (por CODIGO)
    // CR�TICO: Remove o filtro de operador - o cupom j� identifica unicamente os itens da venda
    // O filtro de operador pode causar problemas se Edit3.Text estiver vazio ou diferente
    qryTMPItens.Close;
    qryTMPItens.SQL.Text :=
      'SELECT * FROM frente_tmpitvendas '+
      'WHERE cupom = :d0 AND tipo = 1 '+
      'ORDER BY codigo, item';
    qryTMPItens.ParamByName('d0').AsString   := StaticText2.Caption;
    qryTMPItens.Open;
    
    // CR�TICO: Verifica se h� itens para salvar
    if qryTMPItens.IsEmpty then
    begin
      raise Exception.Create(Format('Nenhum item encontrado em frente_tmpitvendas para salvar em itevendas. Cupom: %s', 
        [StaticText2.Caption]));
    end;
    
    // CR�TICO: Contador de itens processados para debug
    itensProcessados := 0;
    while not qryTMPItens.Eof do
    begin
      // evita colis�o de item (improv�vel na mesma transa��o, mas mantido)
      qryVerificaDuplicidade.Close;
      qryVerificaDuplicidade.SQL.Text :=
        'SELECT first 1 1 FROM itevendas '+
        'WHERE nota=:nota AND modelo=:modelo AND origem=:origem AND item=:item';
      qryVerificaDuplicidade.ParamByName('nota').AsString    := StaticText2.Caption;
      qryVerificaDuplicidade.ParamByName('modelo').AsString  := qryTMPItens.FieldByName('modelo').AsString;
      qryVerificaDuplicidade.ParamByName('origem').AsString  := 'BA';
      qryVerificaDuplicidade.ParamByName('item').AsInteger   := contador;
      qryVerificaDuplicidade.Open;
      if not qryVerificaDuplicidade.IsEmpty then
      begin
        Inc(contador);
        qryTMPItens.Next;
        Continue;
      end;
      // INSERT no ITEVENDAS (gatilho far� o ajuste do estoque)
      qryExecutar.Close;
      qryExecutar.SQL.Text :=
        'INSERT INTO itevendas (nota, modelo, serie, subserie, origem, emissao, item, codigo, barras, cfop, st, und, qtd, preco, desconto, acrescimo, total, cancelado, sequencia, preco_custo, serial, icms, sinalm) '+
        'VALUES (:nota,:modelo,:serie,:subserie,:origem,:emissao,:item,:codigo,:barras,:cfop,:st,:und,:qtd,:preco,:desconto,:acrescimo,:total,:cancelado,:sequencia,:preco_custo,:serial,:icms,:sinalm)';
      qryExecutar.ParamByName('nota').AsString     := StaticText2.Caption;
      qryExecutar.ParamByName('modelo').AsString   := qryTMPItens.FieldByName('modelo').AsString;
      qryExecutar.ParamByName('serie').AsString    := '';  // CHAR(3) not null -> vira '   '
      qryExecutar.ParamByName('subserie').AsString := '';
      qryExecutar.ParamByName('origem').AsString   := 'BA';
      qryExecutar.ParamByName('emissao').AsDate    := StrToDate(Label11.Caption);
      qryExecutar.ParamByName('item').AsInteger    := contador;
      qryExecutar.ParamByName('codigo').AsInteger  := qryTMPItens.FieldByName('codigo').AsInteger;
      qryExecutar.ParamByName('barras').AsString   := qryTMPItens.FieldByName('barras').AsString;
      qryExecutar.ParamByName('cfop').AsInteger    := 5102;
      qryExecutar.ParamByName('st').AsString       := '0000';
      qryExecutar.ParamByName('und').AsString      := qryTMPItens.FieldByName('und').AsString;
      qryExecutar.ParamByName('qtd').AsFloat       := qryTMPItens.FieldByName('qtd').AsFloat;
      qryExecutar.ParamByName('preco').AsFloat     := qryTMPItens.FieldByName('preco').AsFloat;
      qryExecutar.ParamByName('desconto').AsFloat  := qryTMPItens.FieldByName('desconto').AsFloat + qryTMPItens.FieldByName('desconto1').AsFloat;
      qryExecutar.ParamByName('acrescimo').AsFloat := qryTMPItens.FieldByName('acrescimo').AsFloat;
      qryExecutar.ParamByName('total').AsFloat     := qryTMPItens.FieldByName('total').AsFloat;
      qryExecutar.ParamByName('cancelado').AsString:= '0';
      qryExecutar.ParamByName('sequencia').AsInteger := StrToIntDef(StaticText2.Caption, 0);
      qryExecutar.ParamByName('preco_custo').AsFloat:= qryTMPItens.FieldByName('precocusto').AsFloat;
      if Parametro.Tipo = 2 then
        qryExecutar.ParamByName('serial').AsString := qryTMPItens.FieldByName('serial').AsString
      else
        qryExecutar.ParamByName('serial').AsString := '';
      qryExecutar.ParamByName('icms').AsFloat := qryTMPItens.FieldByName('icms').AsFloat;
      qryExecutar.ParamByName('sinalm').AsInteger := IfThen(parametro.ESTOQUE, -1, 0);
      try
        qryExecutar.ExecSQL;
      except
        on E: Exception do
        begin
          raise Exception.Create(Format('Erro ao salvar item %d em itevendas. Cupom: %s, C�digo: %d. Erro: %s', 
            [contador, StaticText2.Caption, qryTMPItens.FieldByName('codigo').AsInteger, E.Message]));
        end;
      end;
      Inc(itensProcessados); // Incrementa contador de itens processados
      Inc(contador);
      qryTMPItens.Next;
    end;
    // CR�TICO: Verifica se algum item foi processado
    if itensProcessados = 0 then
    begin
      raise Exception.Create(Format('s_itevendas: Nenhum item foi processado. Cupom: %s. qryTMPItens tinha registros mas nenhum foi inserido em itevendas.', 
        [StaticText2.Caption]));
    end;
    
    // CR�TICO: Recarrega qryTMPItens para manter os itens vis�veis na tela
    // IMPORTANTE: Isso garante que os itens permane�am vis�veis mesmo ap�s serem salvos em itevendas
    try
      qryTMPItens.Close;
      qryTMPItens.SQL.Text :=
        'select * from frente_tmpitvendas '+
        'where cupom = :d0 and tipo = 1 '+
        'order by cupom, item';
      qryTMPItens.ParamByName('d0').AsString := StaticText2.Caption;
      qryTMPItens.Open;
    except
      // Ignora erro - os itens podem n�o existir mais se foram deletados
      // Mas tenta manter a query aberta se poss�vel
    end;
  finally
    qryVerificaDuplicidade.Free;
  end;
end;

procedure TFbalcao.ExcluirItem1Click(Sender: TObject);
begin
  qryExecutar.Close;
  qryExecutar.SQL.Clear;
  qryExecutar.SQL.Add(
    'delete from frente_tmpitvendas '+
    'where item = :d0 and cupom = :d1 and tipo = 1 ');
  qryExecutar.Params[0].AsInteger := qryTMPItens.FieldByName('item').AsInteger;
  qryExecutar.Params[1].AsString  := StaticText2.Caption;
  qryExecutar.ExecSQL;

  ShowMessage('Item exclu�do com sucesso.');

  qryTMPItens.Close;
  qryTMPItens.SQL.Clear;
  qryTMPItens.SQL.Add(
    'select * from frente_tmpitvendas '+
    'where cupom = :d0 and tipo = 1 '+
    'order by cupom, item');
  qryTMPItens.ParamByName('d0').AsString := StaticText2.Caption;
  qryTMPItens.Open;

  // Revalida erros fiscais ap�s exclus�o (remove item da lista se for o exclu�do)
  if FTransmitirDocumento and (Length(FItensComErroFiscal) > 0) then
    ValidarItensFiscaisAtivos;

  atualiza;
end;

procedure TFbalcao.Edit3Exit(Sender: TObject);
begin
  if FModoNovo = '1' then
  begin
    // Obrigat�rio informar vendedor
    if Trim(Edit3.Text) = '' then
    begin
      MessageDlgPT('Erro: Favor indicar o VENDEDOR.', mtError, [mbOK], 0);
      if Edit3.CanFocus then
        Edit3.SetFocus;
      Exit;
    end;

    // Consulta do vendedor
    qryVendedor.Close;
    qryVendedor.SQL.Clear;
    qryVendedor.SQL.Add(
      'select * from vendedor where id = :id');
    qryVendedor.ParamByName('id').AsInteger := StrToIntDef(Edit3.Text, 0);
    qryVendedor.Open;

    if qryVendedor.IsEmpty then
    begin
      MessageDlgPT('Erro: Vendedor n�o encontrado.', mtError, [mbOK], 0);
      Edit3.Clear;
      if Edit3.CanFocus then
        Edit3.SetFocus;
      Exit;
    end
    else
    begin
      // Mostra o nome do vendedor selecionado
      StaticText5.Caption := qryVendedor.FieldByName('nome').AsString;
      if Edit2.CanFocus then
        Edit2.SetFocus;
    end;
  end;
end;

procedure TFbalcao.vale_troca;
begin
fimp3 := TFimp3.create(Application);
  begin
    fimp3.RLvaletroca.DataSource := DSTmpItens;
    fimp3.RLdbcodigo.DataSource := DSTmpItens;
    fimp3.RLdbdescricao.DataSource := DSTmpItens;

    fimp3.rl_fantasia.caption := gemitente.fantasia;
    fimp3.rl_nota.caption := StaticText2.Caption;
    fimp3.rl_data.caption := stdata.caption;

    chama_troca;

    RLPrinter.PrinterName := Parametro.impressora;
    if parametro.PRINTDIALOG then
      fimp3.RLvaletroca.PrintDialog := true
    else
      fimp3.RLvaletroca.PrintDialog := false;
    fimp3.RLvaletroca.Print;
    fimp3.Release;
    fimp3 := nil;
    Fbalcao.SetFocus;
  end;
end;

procedure TFbalcao.chama_troca;
begin
  qryTMPItens.Close;
  qryTMPItens.SQL.Clear;
  qryTMPItens.SQL.add('select * from frente_tmpitvendas where cupom = :d0 and tipo = 1 order by cupom, item');
  qryTMPItens.ParamByName('d0').AsString := StaticText2.Caption;
  qryTMPItens.open;
end;

end.
