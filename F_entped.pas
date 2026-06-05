unit F_entped;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, Grids, DBGrids, ComCtrls, pessoal, Buttons,
  Menus, DB, ppCtrls, ppPrnabl, ppClass, ppBands, ppCache, ppDB, ppDBPipe,  uMsgPT,
  ppComm, ppRelatv, ppProd, ppReport, ppStrtch, ppSubRpt, Mask, RLPrinters,
  IBCustomDataSet, IBQuery, IBDatabase, ppDesignLayer, ppParameter;

type
  TFentped = class(TForm)
    Panel1: TPanel;
    StatusBar1: TStatusBar;
    Panel2: TPanel;
    DBGrid1: TDBGrid;
    Label7: TLabel;
    Label8: TLabel;
    pnlButtton: TPanel;
    b1: TBitBtn;
    b6: TBitBtn;
    b2: TBitBtn;
    b7: TBitBtn;
    b3: TBitBtn;
    b4: TBitBtn;
    b5: TBitBtn;
    PopupMenu1: TPopupMenu;
    Excluiritem1: TMenuItem;
    Label23: TLabel;
    Editar1: TMenuItem;
    Panel6: TPanel;
    Label58: TLabel;
    Label59: TLabel;
    Label60: TLabel;
    Label61: TLabel;
    Shape3: TShape;
    Label62: TLabel;
    Label63: TLabel;
    Shape4: TShape;
    Label64: TLabel;
    Label65: TLabel;
    StatusBar3: TStatusBar;
    Panel7: TPanel;
    Edit46: TEdit;
    Edit47: TEdit;
    Edit48: TEdit;
    BitBtn7: TBitBtn;
    BitBtn8: TBitBtn;
    cb1: TComboBox;
    Edit49: TEdit;
    cb2: TComboBox;
    Edit50: TEdit;
    cb3: TComboBox;
    Edit51: TEdit;
    cb4: TComboBox;
    Edit52: TEdit;
    cb5: TComboBox;
    Edit53: TEdit;
    cb6: TComboBox;
    Edit54: TEdit;
    ppReport1: TppReport;
    ppDBPipeline1: TppDBPipeline;
    ppHeaderBand1: TppHeaderBand;
    ppDetailBand1: TppDetailBand;
    ppFooterBand1: TppFooterBand;
    ppLabel1: TppLabel;
    ppLabel2: TppLabel;
    ppLabel3: TppLabel;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppLabel6: TppLabel;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    ppLabel9: TppLabel;
    ppLabel10: TppLabel;
    ppLabel11: TppLabel;
    ppLabel12: TppLabel;
    ppLine1: TppLine;
    ppLabel13: TppLabel;
    ppLabel15: TppLabel;
    ppLabel16: TppLabel;
    ppLabel17: TppLabel;
    ppLabel18: TppLabel;
    ppDBText1: TppDBText;
    ppDBText2: TppDBText;
    ppDBText3: TppDBText;
    ppDBText4: TppDBText;
    ppDBText5: TppDBText;
    ppDBText6: TppDBText;
    ppLabel14: TppLabel;
    ppSummaryBand1: TppSummaryBand;
    ppLine2: TppLine;
    ppDBCalc1: TppDBCalc;
    ppDBCalc2: TppDBCalc;
    ppLabel19: TppLabel;
    ppLabel20: TppLabel;
    ppDBPipeline2: TppDBPipeline;
    ppLabel21: TppLabel;
    ppLabel22: TppLabel;
    ppLabel23: TppLabel;
    ppLabel24: TppLabel;
    ppLabel25: TppLabel;
    ppLabel26: TppLabel;
    ppLabel27: TppLabel;
    ppLabel28: TppLabel;
    ppLabel29: TppLabel;
    ppLabel30: TppLabel;
    ppLabel31: TppLabel;
    ppLabel32: TppLabel;
    ppLabel33: TppLabel;
    ppLabel34: TppLabel;
    ppLine3: TppLine;
    ppLabel35: TppLabel;
    IncluirLote1: TMenuItem;
    Label75: TLabel;
    b9: TBitBtn;
    BitBtn10: TBitBtn;
    qryEstoque: TIBQuery;
    DSqItevendas: TDataSource;
    qryIteCompras: TIBQuery;
    qryConsulta: TIBQuery;
    qryConDBgrid: TIBQuery;
    qryExecutar: TIBQuery;
    DSConDBGrid: TDataSource;
    qryLog: TIBQuery;
    qryLogID: TIntegerField;
    qryLogTIPO: TIBStringField;
    qryLogDATA: TDateField;
    qryLogHORA: TTimeField;
    qryLogOPERADOR: TIntegerField;
    qryLogCODPRO: TIntegerField;
    qryLogQTD: TIBBCDField;
    DSLog: TDataSource;
    pnlProdutos: TPanel;
    Label39: TLabel;
    Label15: TLabel;
    Label29: TLabel;
    Label37: TLabel;
    Label30: TLabel;
    lbQtd: TLabel;
    Label24: TLabel;
    Label13: TLabel;
    Label12: TLabel;
    Label11: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label38: TLabel;
    Label16: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label68: TLabel;
    BitBtn2: TBitBtn;
    Edit4: TEdit;
    Edit5: TEdit;
    Edit13: TEdit;
    Edit6: TEdit;
    Edit18: TEdit;
    Edit19: TEdit;
    Edit26: TEdit;
    Edit7: TEdit;
    Edit44: TEdit;
    Edit57: TEdit;
    Edit14: TEdit;
    Edit15: TEdit;
    Edit16: TEdit;
    Edit17: TEdit;
    Edit20: TEdit;
    Edit21: TEdit;
    Edit22: TEdit;
    Edit23: TEdit;
    Edit27: TEdit;
    Edit8: TEdit;
    Edit24: TEdit;
    Edit25: TEdit;
    BitBtn3: TBitBtn;
    pnlCabecalho: TPanel;
    Label20: TLabel;
    Label22: TLabel;
    Label10: TLabel;
    Label9: TLabel;
    Label6: TLabel;
    Label5: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label66: TLabel;
    Label67: TLabel;
    Label19: TLabel;
    pnlCarro: TPanel;
    Label69: TLabel;
    Label70: TLabel;
    Label71: TLabel;
    Label72: TLabel;
    btnCar: TBitBtn;
    Edit58: TEdit;
    Edit59: TEdit;
    Edit60: TEdit;
    Edit61: TEdit;
    Edit1: TEdit;
    btnNota: TBitBtn;
    DateTimePicker1: TDateTimePicker;
    DateTimePicker2: TDateTimePicker;
    Edit12: TEdit;
    Edit11: TEdit;
    BitBtn1: TBitBtn;
    Edit2: TEdit;
    Edit3: TEdit;
    ComboBox1: TComboBox;
    Edit9: TEdit;
    Edit55: TEdit;
    Edit56: TEdit;
    Edit10: TEdit;
    pnlSoma: TPanel;
    Label1: TLabel;
    Label74: TLabel;
    Label21: TLabel;
    Label2: TLabel;
    Label76: TLabel;
    edtBarras: TEdit;
    ckBarras: TCheckBox;
    edtAtacado: TEdit;
    Label78: TLabel;
    lbSugerido: TLabel;
    ppLabel36: TppLabel;
    ppDBText7: TppDBText;
    btnImprimir: TBitBtn;
    btnEfetivar: TBitBtn;
    qryConItens: TIBQuery;
    btnImporta: TBitBtn;
    qryConsulta01: TIBQuery;
    dsQryConsulta: TDataSource;
    qryCompra_IMP: TIBQuery;
    qryIteCompra_IMP: TIBQuery;
    qryForn_IMP: TIBQuery;
    qryFat_IMP: TIBQuery;
    CBTIPO: TComboBox;
    Label14: TLabel;
    QryFornecedor: TIBQuery;
    qryproduto: TIBQuery;
    qryNota: TIBQuery;
    qryExecutar_del: TIBQuery;
    ppLabel37: TppLabel;
    ppDBText8: TppDBText;
    qryvalor: TIBQuery;
    qryConIte: TIBQuery;
    qryExec: TIBQuery;
    dsQryConIte: TDataSource;
    Panel4: TPanel;
    Label40: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    Label47: TLabel;
    Label48: TLabel;
    Label49: TLabel;
    Label50: TLabel;
    Label51: TLabel;
    Label52: TLabel;
    Label53: TLabel;
    Label54: TLabel;
    Label55: TLabel;
    Label57: TLabel;
    StatusBar2: TStatusBar;
    Edit28: TEdit;
    Edit29: TEdit;
    Edit31: TEdit;
    Edit30: TEdit;
    Edit32: TEdit;
    Edit33: TEdit;
    Edit34: TEdit;
    Edit35: TEdit;
    Edit36: TEdit;
    Edit45: TEdit;
    Edit37: TEdit;
    Edit38: TEdit;
    Edit39: TEdit;
    Edit40: TEdit;
    Edit41: TEdit;
    Edit42: TEdit;
    Edit43: TEdit;
    BitBtn5: TBitBtn;
    BitBtn6: TBitBtn;
    Panel5: TPanel;
    Label56: TLabel;
    btnBuscaProd: TBitBtn;
    qrySinal: TIBQuery;
    Panel8: TPanel;
    Label73: TLabel;
    GroupBox20: TGroupBox;
    MaskEdit25: TMaskEdit;
    Panel9: TPanel;
    BitBtn11: TBitBtn;
    BitBtn12: TBitBtn;
    GroupBox21: TGroupBox;
    MaskEdit26: TMaskEdit;
    GroupBox18: TGroupBox;
    MaskEdit23: TMaskEdit;
    ComboBox2: TComboBox;
    Panel10: TPanel;
    qryCodigo: TIBQuery;
    LB_ST: TLabel;
    qryBuscaQTD: TIBQuery;
    qryAltera: TIBQuery;
    Panel11: TPanel;
    Label77: TLabel;
    Memo1: TMemo;
    BitBtn9: TBitBtn;
    qrySomaQtd: TIBQuery;
    qryDefensivo: TIBQuery;
    qryConDefensivo: TIBQuery;
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure Edit1Exit(Sender: TObject);
    procedure b7Click(Sender: TObject);
    procedure b1Click(Sender: TObject);
    procedure b3Click(Sender: TObject);
    procedure b2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Edit7Exit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure b4Click(Sender: TObject);
    procedure b6Click(Sender: TObject);
    procedure Edit4E(Sender: TObject);
    procedure ComboBox1Exit(Sender: TObject);
    procedure Excluiritem1Click(Sender: TObject);
    procedure Edit11Exit(Sender: TObject);
    procedure Edit9Exit(Sender: TObject);
    procedure customedio(AIndexTrans: Integer = 0);
    procedure Edit25Enter(Sender: TObject);
    procedure Edit25Exit(Sender: TObject);
    procedure Edit23Exit(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Edit14Exit(Sender: TObject);
    procedure Edit15Exit(Sender: TObject);
    procedure Edit16Exit(Sender: TObject);
    procedure Edit17Exit(Sender: TObject);
    procedure Edit20Exit(Sender: TObject);
    procedure Edit21Exit(Sender: TObject);
    procedure Edit22Exit(Sender: TObject);
    procedure Edit24Exit(Sender: TObject);
    procedure Edit8Exit(Sender: TObject);
    procedure Edit27Exit(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure Edit28Exit(Sender: TObject);
    procedure BitBtn6Click(Sender: TObject);
    procedure Editar1Click(Sender: TObject);
    procedure Edit32Exit(Sender: TObject);
    procedure Edit33Exit(Sender: TObject);
    procedure Edit34Exit(Sender: TObject);
    procedure Edit35Exit(Sender: TObject);
    procedure Edit36Exit(Sender: TObject);
    procedure Edit37Exit(Sender: TObject);
    procedure Edit38Exit(Sender: TObject);
    procedure Edit39Exit(Sender: TObject);
    procedure Edit30Exit(Sender: TObject);
    procedure Edit43Enter(Sender: TObject);
    procedure Edit43Exit(Sender: TObject);
    procedure Edit31Exit(Sender: TObject);
    procedure Edit6Exit(Sender: TObject);
    procedure btnNotaClick(Sender: TObject);
    procedure Edit44Exit(Sender: TObject);
    procedure BitBtn7Click(Sender: TObject);
    procedure BitBtn8Click(Sender: TObject);
    procedure Edit49Exit(Sender: TObject);
    procedure Edit50Exit(Sender: TObject);
    procedure Edit51Exit(Sender: TObject);
    procedure Edit52Exit(Sender: TObject);
    procedure Edit53Exit(Sender: TObject);
    procedure Edit54Exit(Sender: TObject);
    procedure Edit55Exit(Sender: TObject);
    procedure Edit57Exit(Sender: TObject);
    procedure b5Click(Sender: TObject);
    procedure btnCarClick(Sender: TObject);
    procedure IncluirLote1Click(Sender: TObject);
    procedure BitBtn12Click(Sender: TObject);
    procedure MaskEdit23Exit(Sender: TObject);
    procedure BitBtn11Click(Sender: TObject);
    procedure ComboBox2Exit(Sender: TObject);
    procedure b9Click(Sender: TObject);
    procedure BitBtn9Click(Sender: TObject);
    procedure BitBtn10Click(Sender: TObject);
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure Edit6KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Edit7KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Edit4KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DBGrid1CellClick(Column: TColumn);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure ckBarrasClick(Sender: TObject);
    procedure edtBarrasExit(Sender: TObject);
    procedure edtBarrasKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtAtacadoEnter(Sender: TObject);
    procedure edtAtacadoExit(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnImportaClick(Sender: TObject);
    procedure btnBuscaProdClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormActivate(Sender: TObject);
    procedure DBGrid1Exit(Sender: TObject);
    procedure btnEfetivarClick(Sender: TObject);

  private
    { Private declarations }
    index :Integer;
    procedure Baixa_Estoque(AIndexTrans: Integer);
    procedure Salvar(AIndexTrans: Integer);
    procedure Gravar;
    procedure SalvarRascunho;
    procedure Caixa(AIndexTrans: Integer);
    procedure Pagar(AIndexTrans: Integer);
    procedure Destrava;
    procedure Trava;
    procedure Limpa;
    procedure Atualiza_Valores;
    procedure Est_Carro(AIndexTrans: Integer);
    procedure Qtd_Tempor;
    procedure Log_Inclusao(AIndexTrans: Integer);
    procedure Log_Edicao(AIndexTrans: Integer);
    procedure Log(const ASituacao, AStatus: string; ACodpro: Integer; AQtd: Double);
    procedure Criar_Codbarras(AIndexTrans: Integer);
    procedure Lote(AIndexTrans: Integer);
    procedure Lanca_Produto_Carro;
    procedure Salva_Temp_Desconto;
    procedure Atualiza_Vendas;
    procedure Soma_Descontos;
    procedure Soma_Fretes;
    procedure Soma_Totais;
    procedure Imprimir;
    procedure Imprimir1;
    procedure Calculo_Despesa;
    procedure Limpa_Valores;
    procedure Soma_Impostos;
    procedure Soma_Impostos2;
    procedure Imprimir_40_New;
    procedure Chama_Temp;
    procedure monta_cabeca_compra;
    procedure novo_xml;
    procedure Dados_Estoque(AIndexTrans: Integer);
    procedure recalcula_item;
    procedure Gerar_item(AIndexTrans: Integer);
    procedure recalcula_nitem;
    procedure Alterar_itens(AIndexTrans: Integer);
    procedure margem_custo;
    procedure Dados_Estoque_old(AIndexTrans: Integer);
    procedure Dados_Estoque_Preco(AIndexTrans: Integer);
    procedure Dados_Estoque_Importa(AIndexTrans: Integer);
    procedure retorna_desconto;
    procedure defensivo;
  public
    desconto: real;
    novo: boolean;
    limpa_ivenda: string;
    nota_imp : string;
    xml_novo : Boolean;
    Fnumero_nota : integer;
    finalizado : Integer;
    importaXML : integer;
    { Public declarations }
  end;

var
  Fentped: TFentped;
  item: Integer;
  total: real;
  numero: string[9];
  pgto: string[1];
  v1, v2, v3, v4, v5, v6, frete: real;
  rescustomedio, estoqueatual, customedioatual, qtdcomprada, precocompra: real;
  COD: Integer;
  soma_imposto, soma_desconto, soma_frete, soma_total: real;
  tot_icms_sub, tot_produtos, totalc: real;
  linha1, coluna1: Integer;
  fim: boolean;
  chaveacesso: string;
  qtd_customedio : Real;
  preco_custoMedio : Real;
  precovenda_CustoMedio : Real;
  atacado_custoMedio : Real;
  margem_CustoMedio : Real;
  despesas_customedio : Real;
  totcusto_customedio : Real;
  ipi_customedio : Real;
  frete_customedio : Real;
  icms_st_customedio : Real;

implementation

uses f_dm1, F_menu, F_buscli, F_buspro, F_parc, F_busfor, F_login, F_imp,
  F_conent, F_buscar, F_cadlote, F_cadprorap, F_pedido, uFrmImportarXML,
  F_cadpro;

{$R *.dfm}

procedure TFentped.Log(const ASituacao, AStatus: string; ACodpro: Integer; AQtd: Double);
begin
  try
    qryLog.Close;
    qryLog.SQL.Clear;
    qryLog.SQL.Text := 'insert into log (tipo,data,hora,operador,codpro,qtd,situacao,nota,status,cnpj_loja) values (:d0,:d1,:d2,:d3,:d4,:d5,:d6,:d7,:d8,:d9)';
    qryLog.Params[0].AsString := Trim(Copy(Fentped.Caption, 1, 150));
    qryLog.Params[1].AsDate := Now;
    qryLog.Params[2].AsTime := Now;
    qryLog.Params[3].AsInteger := GUsuario.Operador;
    qryLog.Params[4].AsInteger := ACodpro;
    qryLog.Params[5].AsFloat := AQtd;
    qryLog.Params[6].AsString := ASituacao;
    qryLog.Params[7].AsString := Trim(Edit1.Text);
    qryLog.Params[8].AsString := AStatus;
    qryLog.Params[9].AsString := GEmitente.CPFCNPJ;
    qryLog.ExecSQL;
    if qryLog.Transaction.Active then
      qryLog.Transaction.Commit;
  except
    on e: Exception do
    begin
      if qryLog.Transaction.Active then
        qryLog.Transaction.Rollback;
      messagedlgPT('Erro ao gerar Log' + #10#13 + 'Erro: ' + e.Message, mtError, [mbOK], 0);
    end;
  end;
end;

procedure TFentped.Log_Edicao(AIndexTrans: Integer);
begin
  Log('EDICAO', 'A', qryConsulta.FieldByName('codpro').AsInteger, qryConsulta.FieldByName('QTD').AsFloat);
end;

procedure TFentped.Log_Inclusao(AIndexTrans: Integer);
begin
  Log('INCLUSAO', 'E', qryConIte.FieldByName('Codigo').AsInteger, qryConIte.FieldByName('qtd').AsFloat);
end;

procedure TFentped.BitBtn1Click(Sender: TObject);
var
  sFornNome: string;
begin
  fbusfor := Tfbusfor.create(nil);
  try
    fbusfor.sit := '2';
    fbusfor.showmodal;
  finally
    FreeAndNil(fbusfor);
  end;

  // Após selecionar fornecedor, verificar se nota+fornecedor já existe
  if (Trim(Edit1.Text) <> '') and (Trim(Edit1.Text) <> '000000000')
    and (Trim(Edit2.Text) <> '') then
  begin
    DM1.Q11.Close;
    DM1.Q11.SQL.Clear;
    DM1.Q11.SQL.Add(
      'SELECT C.NOTA, F.NOME AS FORNOME ' +
      'FROM COMPRAS C ' +
      'LEFT JOIN FORNECEDOR F ON F.CODIGO = C.FORNECEDOR ' +
      'WHERE C.NOTA = :nota AND C.CANCELADO = 0 ' +
      '  AND C.FORNECEDOR = :forn');
    DM1.Q11.ParamByName('nota').AsString := Edit1.Text;
    DM1.Q11.ParamByName('forn').AsInteger := StrToIntDef(Edit2.Text, 0);
    DM1.Q11.Open;
    if not DM1.Q11.IsEmpty then
    begin
      sFornNome := Trim(DM1.Q11.FieldByName('FORNOME').AsString);
      DM1.Q11.Close;
      messagedlgPT(
        'ATEN'#199#195'O: Esta nota j'#225' foi lan'#231'ada para este fornecedor!' + #13#10 +
        'Fornecedor : ' + sFornNome + #13#10 +
        'N'#250'mero Nota: ' + Edit1.Text + #13#10#13#10 +
        'O n'#250'mero da nota foi apagado. Por favor informe outro n'#250'mero.',
        mtWarning, [mbOK], 0);
      Edit1.Clear;
      if Edit1.CanFocus then Edit1.SetFocus;
      Exit;
    end;
    DM1.Q11.Close;
  end;

  Fentped.ComboBox1.SetFocus;
end;

procedure TFentped.BitBtn2Click(Sender: TObject);
begin
  fbuspro := Tfbuspro.create(Application);
  try
    fbuspro.sit := '4';
    fbuspro.showmodal;
  finally
    FreeAndNil(fbuspro);
  end;

  Fentped.Edit6.SetFocus;

  Edit22.Text := '0,0000';

  if not qryConDBgrid.IsEmpty then
    Atualiza_Vendas;
end;

procedure TFentped.BitBtn3Click(Sender: TObject);
var
  Index: Integer;
  Ultimo_estoque : Real;
begin
  Ultimo_estoque := 0;

  if CBTIPO.ItemIndex = -1 then
    begin
      messagedlgPT('Favor selecionar o Tipo 0/1 !',TMsgDlgType.mtWarning,[mbOk],0);
      Exit;
    end;

  try
    begin
      if parametro.ESTOQUE then
        begin
          qryBuscaQTD.Close;
          qryBuscaQTD.SQL.Clear;
          qryBuscaQTD.SQL.Add('select quantidade from produtoempresa where id = :id ');
          qryBuscaQTD.ParamByName('id').AsInteger := StrToInt(Edit4.Text);
          qryBuscaQTD.Open;
          Ultimo_estoque := qryBuscaQTD.FieldByName('quantidade').AsFloat;

          qryAltera.Close;
          qryaltera.SQL.Clear;
          qryaltera.SQL.Add(' insert into alteracao_estoque ( id , idproduto , data , hora , operador , qtd , qtd_antiga ,qtd_atual, tipo, numero ) values ( :id , :idproduto , :data , :hora , :operador , :qtd , :qtd_antiga , :qtd_atual, :tipo, :numero ) ');
          qryAltera.ParamByName('idproduto').AsInteger := StrToInt(Edit4.Text);
          qryAltera.ParamByName('data').AsDate := now;
          qryAltera.ParamByName('hora').Astime := now;
          qryAltera.ParamByName('operador').Asstring := GUsuario.Nome;
          qryAltera.ParamByName('qtd').AsFloat := StrToFloat(Edit6.Text); //soma_qtd;
          qryAltera.ParamByName('qtd_antiga').AsFloat := qryBuscaQTD.FieldByName('quantidade').AsFloat;
          qryAltera.ParamByName('qtd_atual').AsFloat := qryBuscaQTD.FieldByName('quantidade').AsFloat + StrToFloat(Edit6.Text); //soma_qtd;
          qryAltera.ParamByName('TIPO').Asstring := 'INSERE ENTRADA';
          qryAltera.ParamByName('numero').Asstring := edit1.text;
          qryaltera.ExecSQL;
        end
        else
        begin
          qryBuscaQTD.Close;
          qryBuscaQTD.SQL.Clear;
          qryBuscaQTD.SQL.Add('select quantidade from produtoempresa where id = :id ');
          qryBuscaQTD.ParamByName('id').AsInteger := StrToInt(Edit4.Text);
          qryBuscaQTD.Open;
          Ultimo_estoque := qryBuscaQTD.FieldByName('quantidade').AsFloat;
        end;

      qryIteCompras.Close;
      qryIteCompras.SQL.Clear;
      qryIteCompras.SQL.Add( ' insert into itecompras (nota, emissao, fornecedor, item, codigo, barras, cfop, st, cf, saida, desconto, acrescimo, qtd, preco, total, tot_icms_sub, icms, ipi, tot_pis, tot_cofins, csosn, cest, margem, frete, preco_venda, un_medida,' );
      qryIteCompras.SQL.Add( '                         OUTRAS_DESP_ACRE,codcar,ATACADO,nfe,sinalm,cancelado,estoque_atual ) ');
      qryIteCompras.SQL.Add( ' values ' );
      qryIteCompras.SQL.Add( ' ( :nota, :emissao, :fornecedor, :item, :codigo, :barras, :cfop, :st, :cf, :saida, :desconto, :acrescimo, :qtd, :preco, :total, :tot_icms_sub, :icms, :ipi, :tot_pis, :tot_cofins, :csosn, :cest, :margem, :frete, :preco_venda,  ');
      qryIteCompras.SQL.Add( ' :un_medida,:OUTRAS_DESP_ACRE,:codcar,:ATACADO, :nfe, :sinalm,:cancelado, :estoque_atual ) ');
      qryIteCompras.ParamByName('nota').AsString := Edit1.Text;
      qryIteCompras.ParamByName('emissao').AsDate := DateTimePicker1.Date;
      qryIteCompras.ParamByName('fornecedor').AsInteger := StrToInt(Edit2.Text);
      qryIteCompras.ParamByName('item').AsInteger := item;
      qryIteCompras.ParamByName('codigo').AsInteger := StrToInt(Edit4.Text);
      qryIteCompras.ParamByName('barras').AsString := '';
      qryIteCompras.ParamByName('cfop').AsString := Edit19.Text;
      qryIteCompras.ParamByName('st').AsString := '0000';
      qryIteCompras.ParamByName('cf').AsString := Edit22.Text;
      qryIteCompras.ParamByName('saida').AsDate := DateTimePicker2.Date;
      qryIteCompras.ParamByName('desconto').AsFloat := StrToFloatdef(Edit57.Text, 0);
      qryIteCompras.ParamByName('acrescimo').AsFloat := 0;
      qryIteCompras.ParamByName('qtd').AsFloat := StrToFloatdef(Edit6.Text, 0);
      qryIteCompras.ParamByName('preco').AsFloat := StrToFloatdef(Edit7.Text, 0);
      qryIteCompras.ParamByName('total').AsFloat := StrToFloatdef(Edit8.Text, 0);
      qryIteCompras.ParamByName('tot_icms_sub').AsFloat := StrToFloatdef(Edit15.Text, 0);
      qryIteCompras.ParamByName('icms').AsFloat := StrToFloatdef(Edit14.Text, 0);
      qryIteCompras.ParamByName('ipi').AsFloat := StrToFloatdef(Edit20.Text, 0);
      qryIteCompras.ParamByName('tot_pis').AsFloat := StrToFloatdef(Edit16.Text, 0);
      qryIteCompras.ParamByName('tot_cofins').AsFloat := StrToFloatdef(Edit17.Text, 0);
      qryIteCompras.ParamByName('csosn').AsString := Edit26.Text;
      qryIteCompras.ParamByName('cest').AsString := Edit18.Text;
      qryIteCompras.ParamByName('margem').AsFloat := ( ( StrToFloatdef(Edit25.Text,0) / StrToFloatdef(Edit7.Text,0) * 100 ) -100 ) ;
      //StrToFloatdef(Edit23.Text, 0);
      qryIteCompras.ParamByName('frete').AsFloat := StrToFloatdef(Edit21.Text, 0);
      qryIteCompras.ParamByName('preco_venda').AsFloat := StrToFloatdef(Edit25.Text, 0);
      qryIteCompras.ParamByName('un_medida').AsString := Edit13.Text;
      qryIteCompras.ParamByName('OUTRAS_DESP_ACRE').AsFloat := StrToFloatdef(Edit44.Text, 0);
      if Edit58.Text = '' then
        qryIteCompras.ParamByName('codcar').AsInteger := 0
      else
        qryIteCompras.ParamByName('codcar').AsInteger := StrToInt(Edit58.Text);
      qryIteCompras.ParamByName('atacado').AsFloat := StrToFloatdef(edtAtacado.Text, 0);
      qryIteCompras.ParamByName('estoque_atual').AsFloat := Ultimo_estoque;
      qryIteCompras.ParamByName('nfe').AsInteger := StrToInt(cbtipo.Text);
      qryIteCompras.ParamByName('sinalm').AsInteger := 0;  // sinalm=0: estoque confirmado apenas no Gravar
      qryIteCompras.ParamByName('cancelado').AsInteger := 0;
      qryIteCompras.ExecSQL;

      if qryIteCompras.Transaction.Active then
         qryIteCompras.Transaction.commit;

      item := item + 1;

      Edit4.Text := '';
      Edit5.Text := '';
      Edit6.Text := '0000';
      Edit7.Text := '0,0000';
      Edit8.Text := '0,0000';

      recalcula_nitem;

      Limpa_Valores;

      Soma_Descontos;

      Soma_Fretes;

      Soma_Totais;

      Atualiza_Valores;

      if ckBarras.Checked then
      begin
        if edtBarras.CanFocus then
          edtBarras.SetFocus;
      end
      else
      begin
        if Edit4.CanFocus then
          Edit4.SetFocus;
      end;
    end;
    Atualiza_Vendas;
  except

    on e: exception do
    begin
      if qryIteCompras.Transaction.Active then
      qryIteCompras.Transaction.Rollback;

      messagedlgPT('Erro ao Salvar Item' + #10#13 + 'Erro: ' + e.Message, mtError, [mbOK], 0);
    end;
  end;
end;

procedure TFentped.btnBuscaProdClick(Sender: TObject);
begin
  try
    codigo_alteracao := StrToInt(edit28.Text);
    qtd_alteracao:= StrToFloat(edit31.Text);
    item_alteracao := StrToInt(label56.Caption);

    Fbuspro := TFbuspro.Create(Application);
    try
      Fbuspro.sit := '28';
      Fbuspro.ShowModal;
    finally
      FreeAndNil(Fbuspro);
    end;
  except
    on e: exception do
      messagedlgPT('Erro ao buscar produto: ' + e.Message, mtError, [mbOK], 0);
  end;
  if Edit31.CanFocus then Edit31.SetFocus;
end;

procedure TFentped.Edit1Exit(Sender: TObject);
var
  sFornNome: string;
begin
  Edit1.Text := AjustaStr_zero_esq(Edit1.Text, 9);
  if Trim(Edit1.Text) = '' then Exit;
  if Trim(Edit1.Text) = '000000000' then Exit;

  // Se fornecedor ainda não foi preenchido, pula a verificação
  // (será verificada ao selecionar o fornecedor via BitBtn1)
  if Trim(Edit2.Text) = '' then
  begin
    if CBTIPO.CanFocus then CBTIPO.SetFocus;
    Exit;
  end;

  // verifica duplicidade: mesma nota + mesmo fornecedor
  DM1.Q11.Close;
  DM1.Q11.SQL.Clear;
  DM1.Q11.SQL.Add(
    'SELECT C.NOTA, F.NOME AS FORNOME ' +
    'FROM COMPRAS C ' +
    'LEFT JOIN FORNECEDOR F ON F.CODIGO = C.FORNECEDOR ' +
    'WHERE C.NOTA = :nota AND C.CANCELADO = 0 ' +
    '  AND C.FORNECEDOR = :forn');
  DM1.Q11.ParamByName('nota').AsString := Edit1.Text;
  DM1.Q11.ParamByName('forn').AsInteger := StrToIntDef(Edit2.Text, 0);
  DM1.Q11.Open;

  if not DM1.Q11.IsEmpty then
  begin
    sFornNome := Trim(DM1.Q11.FieldByName('FORNOME').AsString);
    DM1.Q11.Close;
    messagedlgPT(
      'ATEN'#199#195'O: Esta nota j'#225' foi lan'#231'ada para este fornecedor!' + #13#10 +
      'Fornecedor : ' + sFornNome + #13#10 +
      'N'#250'mero Nota: ' + Edit1.Text + #13#10#13#10 +
      'O n'#250'mero foi apagado. Por favor informe outro n'#250'mero.',
      mtWarning, [mbOK], 0);
    Edit1.Clear;
    if Edit1.CanFocus then Edit1.SetFocus;
    Exit;
  end;
  DM1.Q11.Close;

  if CBTIPO.CanFocus then CBTIPO.SetFocus;
end;

procedure TFentped.b7Click(Sender: TObject);
begin
  Close;
end;

procedure TFentped.b1Click(Sender: TObject);
var
  Index: Integer;
begin
  try
    if messagedlgPT('Tem Certeza que Deseja Cancelar este Registro?', mtconfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      Trava;

      if parametro.ESTOQUE then
        begin
          qryConDBgrid.First;
          while not qryConDBgrid.eof do
            begin
              qryBuscaQTD.Close;
              qryBuscaQTD.SQL.Clear;
              qryBuscaQTD.SQL.Add('select quantidade from produtoempresa where id = :id ');
              qryBuscaQTD.ParamByName('id').AsInteger := qryConDBgrid.FieldByName('codigo').AsInteger;
              qryBuscaQTD.Open;

              qryAltera.Close;
              qryaltera.SQL.Clear;
              qryaltera.SQL.Add(' insert into alteracao_estoque ( id , idproduto , data , hora , operador , qtd , qtd_antiga ,qtd_atual, tipo, numero ) values ( :id , :idproduto , :data , :hora , :operador , :qtd , :qtd_antiga , :qtd_atual, :tipo, :numero ) ');
              qryAltera.ParamByName('idproduto').AsInteger := qryConDBgrid.FieldByName('codigo').AsInteger;
              qryAltera.ParamByName('data').AsDate := now;
              qryAltera.ParamByName('hora').Astime := now;
              qryAltera.ParamByName('operador').Asstring := GUsuario.Nome;
              qryAltera.ParamByName('qtd').AsFloat := qryConDBgrid.FieldByName('qtd').AsFloat;
              qryAltera.ParamByName('qtd_antiga').AsFloat := qryBuscaQTD.FieldByName('quantidade').AsFloat;
              qryAltera.ParamByName('qtd_atual').AsFloat := qryBuscaQTD.FieldByName('quantidade').AsFloat - qryConDBgrid.FieldByName('qtd').AsFloat;
              qryAltera.ParamByName('TIPO').Asstring := 'PEDIDO';
              qryAltera.ParamByName('numero').Asstring := edit1.text;
              qryaltera.ExecSQL;

              qryConDBgrid.Next;
            end;
        end;

      qryexecutar.Close;
      qryExecutar.SQL.Clear;
      qryExecutar.SQL.Add(' update itecompras set cancelado = 1 , sinalm = 0 where nota = :nota and fornecedor = :fornecedor and emissao = :emissao');
      qryexecutar.ParamByName('nota').AsString := edit1.Text;
      qryexecutar.ParamByName('fornecedor').AsInteger := StrToInt(edit2.Text);
      qryexecutar.ParamByName('emissao').AsDate := DateTimePicker1.Date;
      qryExecutar.ExecSQL;
      if qryExecutar.Transaction.Active then
        qryExecutar.Transaction.Commit;

      Limpa;
    end;
  except
    on e: exception do
    begin
     if qryExecutar.Transaction.Active then
        qryExecutar.Transaction.Rollback;
      messagedlgPT('Erro ao Cancelar Pedido' + #10#13 + 'Erro: ' + e.Message, mtError, [mbOK], 0);
    end;
  end;
end;

procedure TFentped.novo_xml;
var
  Index: Integer;
begin
  index := DM1.StartTransaction;

  novo := true;
  if xml_novo then Destrava;
  novo := False;
end;

procedure TFentped.b3Click(Sender: TObject);
var
  Index: Integer;
begin
  if b3.Enabled = false then
  begin
    messagedlgPT('TRANSA��O J� ESTA EM ABERTO!',TMsgDlgType.mtWarning,[mbOk],0);
    Exit;
  end;

  index := DM1.StartTransaction;

  Limpa;
  novo := true;
  item := 1;
  Label6.Caption := '55/001/01';
  DateTimePicker1.Date := now;
  DateTimePicker2.Date := now;
  Edit6.Text := '0000';
  Edit7.Text := '0,0000';
  Edit8.Text := '0,0000';
  Destrava;
  ComboBox1.ItemIndex := 0;
  Edit1.SetFocus;
  Edit46.Clear;
  Edit47.Clear;
  Edit48.Clear;
  Label60.Caption := '';
  cb1.ItemIndex := -1;
  cb2.ItemIndex := -1;
  cb3.ItemIndex := -1;
  cb4.ItemIndex := -1;
  cb5.ItemIndex := -1;
  cb6.ItemIndex := -1;
  Edit49.Text := '0,0000';
  Edit50.Text := '0,0000';
  Edit51.Text := '0,0000';
  Edit52.Text := '0,0000';
  Edit53.Text := '0,0000';
  Edit54.Text := '0,0000';
  Label21.Caption := 'DESCONTO: R$ 0,00';
  Label74.Caption := 'VALOR A PAGAR R$: 0,00';
  limpa_ivenda := '0';
  if not Parametro.VEICULO then
    pnlCarro.Enabled := False
  else
    pnlCarro.Enabled := true;
  fim := False;

  CBTIPO.ItemIndex:= 0;
  importaXML := 0;
end;

procedure TFentped.b2Click(Sender: TObject);
var
  Trans: TIBTransaction;
begin
  recalcula_nitem;

  fim := true;
  if not Parametro.DESPESASF then
  begin
    numero := Edit1.Text;
    // Salva como rascunho (SINALM=0) — estoque NÃO é alterado
    // Use o botão EFETIVAR para confirmar no estoque
    SalvarRascunho;
  end
  else
  begin
    if messagedlgPT('Deseja gerar a DESPESA para essa ENTRADA?', mtconfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      Edit46.Text := Edit1.Text;
      Edit47.Text := Edit2.Text;
      Edit48.Text := DateToStr(DateTimePicker1.Date);
      Label60.Caption := Edit3.Text;
      Label65.Caption := '0,0000';
      cb1.ItemIndex := -1;
      cb2.ItemIndex := -1;
      cb3.ItemIndex := -1;
      cb4.ItemIndex := -1;
      cb5.ItemIndex := -1;
      cb6.ItemIndex := -1;
      Edit49.Text := '0,0000';
      Edit50.Text := '0,0000';
      Edit51.Text := '0,0000';
      Edit52.Text := '0,0000';
      Edit53.Text := '0,0000';
      Edit54.Text := '0,0000';
      Panel6.Visible := true;
      if Edit47.CanFocus then
        Edit47.SetFocus;
      if cb1.CanFocus then
        cb1.SetFocus;
    end
    else
    begin
      if ComboBox1.ItemIndex = 0 then
      begin
        pgto := '0';
      end
      else
      begin
        if ComboBox1.ItemIndex = 1 then
        begin
          pgto := '1';
        end
        else
        begin
          if ComboBox1.ItemIndex = 2 then
          begin
            pgto := '2';
          end
        end;
      end;
      numero := Edit1.Text;
      SalvarRascunho;  // nota em aberto: efetivar depois
    end;
  end;

  Trans := DM1.GetTransaction(index);
  if (Trans <> nil) and (Trans.InTransaction) then
    Trans.Rollback;

importaXML := 0;
end;

procedure TFentped.Limpa;
begin
  Edit1.Clear;
  Edit2.Clear;
  Edit3.Clear;
  Edit4.Clear;
  edtBarras.Clear;
  Edit5.Clear;
  Edit6.Clear;
  Edit7.Clear;
  Edit8.Clear;
  Edit9.Text := '0,0000';
  Edit10.Text := '0,0000';
  Edit11.Text := '0,0000';
  Edit12.Text := '1102';
  Edit13.Text := '';
  Edit18.Text := '';
  Edit19.Text := '';
  Edit26.Text := '';
  Edit14.Text := '0,0000';
  Edit15.Text := '0,0000';
  Edit16.Text := '0,0000';
  Edit17.Text := '0,0000';
  Edit20.Text := '0,0000';
  Edit21.Text := '0,0000';
  Edit22.Text := '0,0000';
  Edit23.Text := '0,0000';
  Edit24.Text := '0,0000';
  Edit25.Text := '0,0000';
  Edit27.Text := '0,0000';
  Edit44.Text := '0,0000';
  Edit55.Text := '0,0000';
  Edit56.Text := '0,0000';
  Edit57.Text := '0,0000';
  edtAtacado.Text := '0,0000';
  Edit58.Text := '';
  Edit59.Text := '';
  Edit60.Text := '';
  Edit61.Text := '';
  Memo1.Clear;
  LB_ST.Caption := '0,00';

  ComboBox1.ItemIndex := -1;
  CBTIPO.ItemIndex := -1;
  Label1.Caption := 'Quantidade de Itens: 0000';
  Label2.Caption := 'Valor Total R$: 0,00';
  Label6.Caption := '00/000/00';
  qryConDBgrid.Close;
  btnEfetivar.Enabled := False;  // limpa form: desabilita efetivar
end;

procedure TFentped.Trava;
begin
  Edit1.Enabled := False;
  Edit2.Enabled := False;
  Edit3.Enabled := False;
  Edit4.Enabled := False;
  Edit5.Enabled := False;
  Edit6.Enabled := False;
  Edit7.Enabled := False;
  Edit8.Enabled := False;
  Edit9.Enabled := False;
  Edit10.Enabled := False;
  Edit11.Enabled := False;
  Edit12.Enabled := False;
  Edit13.Enabled := False;
  Edit18.Enabled := False;
  Edit19.Enabled := False;
  Edit26.Enabled := False;
  Edit14.Enabled := False;
  Edit15.Enabled := False;
  Edit16.Enabled := False;
  Edit17.Enabled := False;
  Edit20.Enabled := False;
  Edit21.Enabled := False;
  Edit22.Enabled := False;
  Edit23.Enabled := False;
  Edit24.Enabled := False;
  Edit25.Enabled := False;
  Edit27.Enabled := False;
  Edit44.Enabled := False;
  Edit55.Enabled := False;
  Edit56.Enabled := False;
  Edit57.Enabled := False;
  Edit58.Enabled := False;
  Edit59.Enabled := False;
  Edit60.Enabled := False;
  Edit61.Enabled := False;
  edtBarras.Enabled := False;
  edtAtacado.Enabled := False;
  btnImporta.Enabled := true;
  ComboBox1.Enabled := False;
  BitBtn1.Enabled := False;
  BitBtn2.Enabled := False;
  BitBtn3.Enabled := False;
  DateTimePicker1.Enabled := False;
  DateTimePicker2.Enabled := False;
  b1.Enabled := False;
  b2.Enabled := False;
  b3.Enabled := true;
  b4.Enabled := true;
  b5.Enabled := true;
  b6.Enabled := False;
  b7.Enabled := true;
  btnNota.Enabled := False;
  ckBarras.Enabled := False;
  CBTIPO.Enabled := False;
end;

procedure TFentped.Destrava;
begin
  Edit1.Enabled := true;
  Edit2.Enabled := true;
  Edit3.Enabled := true;
  Edit4.Enabled := true;
  Edit5.Enabled := true;
  Edit6.Enabled := true;
  Edit7.Enabled := true;
  Edit8.Enabled := true;
  Edit9.Enabled := true;
  Edit11.Enabled := true;
  Edit12.Enabled := true;
  Edit13.Enabled := true;
  Edit18.Enabled := true;
  Edit19.Enabled := true;
  Edit26.Enabled := true;
  Edit14.Enabled := true;
  Edit15.Enabled := true;
  Edit16.Enabled := true;
  Edit17.Enabled := true;
  Edit20.Enabled := true;
  Edit21.Enabled := true;
  Edit22.Enabled := true;
  Edit23.Enabled := true;
  Edit24.Enabled := true;
  Edit25.Enabled := true;
  Edit27.Enabled := true;
  Edit44.Enabled := true;
  Edit55.Enabled := true;
  Edit56.Enabled := true;
  Edit57.Enabled := true;
  Edit58.Enabled := true;
  Edit59.Enabled := true;
  Edit60.Enabled := true;
  Edit61.Enabled := true;
  edtAtacado.Enabled := true;
  edtBarras.Enabled := true;
  btnImporta.Enabled := False;

  ComboBox1.Enabled := true;
  BitBtn1.Enabled := true;
  BitBtn2.Enabled := true;
  BitBtn3.Enabled := true;
  DateTimePicker1.Enabled := true;
  DateTimePicker2.Enabled := true;
  b1.Enabled := true;
  b2.Enabled := true;
  b3.Enabled := False;
  b4.Enabled := False;
  b5.Enabled := False;
  b6.Enabled := False;
  b7.Enabled := False;
  btnNota.Enabled := true;
  ckBarras.Enabled := true;
  CBTIPO.Enabled := true;
  btnEfetivar.Enabled := False;  // em modo edicao, efetivar so apos salvar
end;

procedure TFentped.Atualiza_Valores;
begin
//  recalcula_nitem;

  v1 := 0;
  v2 := 0;
  v3 := 0;
  v4 := 0;
  v5 := 0;
  v6 := 0;
  frete := 0;

  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Text := 'select sum(qtd)as qtd, sum(total)as total, sum(tot_icms_sub)as totst from itecompras where nota = :d0 and cancelado = 0 and fornecedor = :forn and emissao = :emissao';
  if Fnumero_nota = 0 then
    qryConsulta.Params[0].AsString := edit1.Text  //AjustaStr_zero_esq(Edit1.Text, 9)
    else
    qryConsulta.Params[0].AsString := inttostr(Fnumero_nota);
  qryConsulta.ParamByName('forn').AsInteger := StrToInt(edit2.Text);
  qryConsulta.ParamByName('emissao').AsDate := DateTimePicker1.Date;
  qryConsulta.Open;

  try
    Label1.Caption := 'Quantidade de Itens: ' + AjustaStr_zero_esq(qryConsulta.FieldByName('qtd').AsString, 4);
    v5 := qryConsulta.FieldByName('qtd').AsFloat;
  except
    Label1.Caption := 'Quantidade de Itens: 0000';
    v5 := 0;
  end;

  try
    LB_ST.Caption := 'ST R$: ' + formatfloat('0.00', qryConsulta.FieldByName('totst').AsFloat);
    v6 := qryConsulta.FieldByName('totst').AsFloat;
  except
    LB_ST.Caption := 'ST R$: 0,00';
    v6 := 0;
  end;

  Edit10.Text := formatfloat('0.00', qryConsulta.FieldByName('total').AsFloat);

  try
    Label2.Caption := 'Valor Total R$: ' + formatfloat('0.0000', qryConsulta.FieldByName('total').AsFloat + StrToFloat(edit55.Text) + StrToFloat(edit11.Text) + v6);
    total := qryConsulta.FieldByName('total').AsFloat;
  except
    Label2.Caption := 'Valor Total R$: 0,0000';
    total := 0;
  end;

  if Parametro.DOLAR then
    try
      Label21.Caption := 'Frete R$: ' + transform(v5 * StrToFloat(Edit11.Text));
    except
      Label21.Caption := 'Frete R$ 0,0000';
    end;

  v1 := qryConsulta.FieldByName('total').AsFloat;
  v2 := StrToFloat(Edit9.Text);
  v3 := v1 * v2;
  frete := StrToFloat(Edit11.Text);
  v4 := (v5 * frete);

  qryConDBgrid.Close;
  qryConDBgrid.SQL.Clear;
  qryConDBgrid.SQL.Add( ' select i.nota,i.emissao,i.fornecedor,i.item,i.codigo,i.barras,i.cfop,i.st,i.cf,i.qtd,i.preco,i.total,p.descricao,I.DESCONTO,i.acrescimo,i.tot_icms_sub, i.icms, i.ipi, i.tot_pis, i.tot_cofins, i.csosn, i.cest, i.margem, i.frete, ');
  qryConDBgrid.SQL.Add( ' i.preco_venda, i.un_medida,i.outras_desp_acre,(((I.PRECO_VENDA/I.PRECO)*100)-100)AS perc from itecompras i,produtoeservico p where i.cancelado = 0 and i.codigo = p.id and i.nota = :nota and i.emissao = :data and i.fornecedor = :forn ORDER BY I.ITEM');
  if Fnumero_nota = 0 then
    qryConDBgrid.ParamByName('nota').AsString := Edit1.Text
  else
    qryConDBgrid.ParamByName('nota').AsString := IntToStr(Fnumero_nota);
  qryConDBgrid.ParamByName('data').AsDate := DateTimePicker1.Date;
  qryConDBgrid.ParamByName('forn').AsInteger := StrToIntDef(Trim(Edit2.Text), 0);
  qryConDBgrid.Open;

  TNumericField(qryConDBgrid.FieldByName('PRECO')).DisplayFormat := ',0.0000;-,0.0000';
  TNumericField(qryConDBgrid.FieldByName('DESCONTO')).DisplayFormat := ',0.0000;-,0.0000';
  TNumericField(qryConDBgrid.FieldByName('total')).DisplayFormat := ',0.0000;-,0.0000';
  TNumericField(qryConDBgrid.FieldByName('PRECO_VENDA')).DisplayFormat := ',0.0000;-,0.0000';
end;

procedure TFentped.FormShow(Sender: TObject);
begin
  if Parametro.DOLAR then
  begin
    Label15.Caption := 'Compra U$';
    Label16.Caption := 'Total Compra U$';
  end
  else
  begin
    Label15.Caption := 'Compra R$';
    Label16.Caption := 'Total Compra R$';
  end;

  if not Parametro.VEICULO then
    pnlCarro.Visible := False
  else
    pnlCarro.Visible := true;

  if Parametro.local then
  begin
    Edit9.Enabled := true;
    Edit10.Enabled := true;
  end
  else
  begin
    Edit9.Enabled := False;
    Edit10.Enabled := False;
  end;

  Limpa;

  Trava;

  if not Parametro.VEICULO then
    IncluirLote1.Visible := False
  else
    IncluirLote1.Visible := true;

  ckBarras.Checked := False;
  edtBarras.Visible := False;
end;

//procedure TFentped.Edit7Exit(Sender: TObject);
//var
//  v1, v2, v3: real;
//
//begin
//  v1 := 0;
//  v2 := 0;
//  v3 := 0;
//
//  if limpa_ivenda = '0' then
//  begin
//    if (Edit7.Text = '') or (Edit7.Text = '0') or (Edit7.Text = '0,00') or (Edit7.Text = '0,000') or (Edit7.Text = '0,0000') then
//    begin
//      ShowMessage('Valor n�o pode ser 0 ou em branco');
//      Edit7.Text := '0,01';
//      Edit44.SetFocus;
//    end
//    else
//    begin
//      v1 := StrToFloat(Edit6.Text);
//
//      v2 := StrToFloat(Edit7.Text);
//
//      v3 := v1 * v2;
//
//      Edit7.Text := formatfloat('0.0000', StrToFloat(Edit7.Text));
//
//      Edit8.Text := formatfloat('0.0000', v3);
//      Edit44.SetFocus;
//    end;
//  end;
//end;                fabiano 09/04/2025

procedure TFentped.Edit7Exit(Sender: TObject);
var
  v1, v2, v3: Real;

  function EhValorInvalido(const S: string): Boolean;
  var
    Valor: Double;
    Texto: string;
  begin
    Texto := StringReplace(S, '.', ',', [rfReplaceAll]);
    Result := (Trim(Texto) = '') or
              (not TryStrToFloat(Texto, Valor)) or
              (Valor = 0);
  end;

  function TextoParaFloat(const S: string): Double;
  begin
    Result := StrToFloat(StringReplace(S, '.', ',', [rfReplaceAll]));
  end;

begin
  if limpa_ivenda <> '0' then
    Exit;

  if EhValorInvalido(Edit7.Text) then
  begin
    ShowMessage('Valor n�o pode ser 0 ou em branco');
    Edit7.Text := '0,01';
    Edit44.SetFocus;
    Exit;
  end;

  v1 := TextoParaFloat(Edit6.Text); // Quantidade
  v2 := TextoParaFloat(Edit7.Text); // Valor total ou unit�rio, a depender da regra

  // Aplicar regra de divis�o do valor pela quantidade
  if parametro.DIVIDE_QTD_ENTRADA then
  begin
    if (v1 <> 1) and (v1 > 0) then
      v2 := v2 / v1;
    // Se v1 = 1, mant�m v2
  end;

  v3 := v1 * v2; // Total (recalculado com o novo valor unit�rio)

  Edit7.Text := FormatFloat('0.0000', v2); // Atualiza valor unit�rio
  Edit8.Text := FormatFloat('0.0000', v3); // Atualiza total
  Edit44.SetFocus;
end;




procedure TFentped.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    Key := #0;
    SelectNext(ActiveControl, true, true);
  end;
  Key := AnsiUpperCase(Key)[Length(Key)];
end;

procedure TFentped.customedio(AIndexTrans: Integer);
begin
  try
    try
      rescustomedio := 0;
      estoqueatual := 0;
      customedioatual := 0;
      qtdcomprada := 0;
      precocompra := 0;

      qryEstoque.Close;
      qryEstoque.SQL.Clear;
      qryEstoque.SQL.Text := 'select produtoeservicoempresa.precocustomedio, produtoempresa.quantidade from produtoeservicoempresa, produtoempresa where produtoempresa.id = produtoeservicoempresa.id and produtoempresa.id = :d0';
      qryEstoque.Params[0].AsInteger := COD;
      if AIndexTrans > 0 then
        qryEstoque.Transaction := DM1.GetTransaction(AIndexTrans);
      qryEstoque.Open;

      customedioatual := qryEstoque.FieldByName('precocustomedio').AsFloat; // Values['precocustomedio'];

      estoqueatual := qryEstoque.FieldByName('quantidade').AsFloat; // .FieldByName('quantidade'];

      qtdcomprada := qryConIte.FieldByName('qtd').Asfloat;   //qryConsulta.FieldByName('qtd').AsFloat; // .FieldByName('qtd'];

      precocompra := qryConIte.FieldByName('preco').AsFloat; //qryConsulta.FieldByName('preco').AsFloat; // .FieldByName('preco'];

      if (estoqueatual + qtdcomprada) > 0 then
        rescustomedio := ((estoqueatual * customedioatual) + (qtdcomprada * precocompra)) / (estoqueatual + qtdcomprada);
    except
      on e: exception do
        messagedlgPT('Erro ao Calcular Custo M�dio' + #10#13 + 'Erro: ' + e.Message, mtError, [mbOK], 0);
    end;
  finally
    qryEstoque.Close;
    qryEstoque.Transaction := DM1.TRANS2;
  end;
end;

procedure TFentped.Baixa_Estoque(AIndexTrans: Integer);
var
  QT1, QT2, QT3: real;
begin
  QT1 := 0;
  QT2 := 0;
  QT3 := 0;
  COD := 0;

  if novo = False then // EDICAO ... SUBTRUI ESTOQUE
  begin
    qryConsulta.Close;
    qryConsulta.SQL.Clear;
    qryConsulta.SQL.Text := 'select * from temp_entrada where nota = :d0';
    qryConsulta.Params[0].AsString := Edit1.Text;
    qryConsulta.Open;

    qryConsulta.First;

    while not qryConsulta.Eof do
    begin
      qryEstoque.Close;
      qryEstoque.SQL.Clear;
      qryEstoque.SQL.Text := 'select quantidade from produtoempresa where id = :d0';
      qryEstoque.Params[0].AsInteger := qryConsulta.FieldByName('codpro').AsInteger;
      qryEstoque.Open;

      QT1 := qryConsulta.FieldByName('qtd').AsFloat; // .FieldByName('QTD'];

      QT2 := qryEstoque.FieldByName('quantidade').AsFloat; // .FieldByName('QUANTIDADE'];

      QT3 := QT2 - QT1;

      qryExecutar.Close;
      qryExecutar.SQL.Clear;
      qryExecutar.SQL.Text := 'update produtoempresa set quantidade = :d0,dataultimacompra = :D1 where id = :d2';
      qryExecutar.ParamByName('d0').AsFloat := QT3; // StrToFloat((dm1.Q12.FieldByName('quantidade'])+(dm1.q16.FieldByName('qtd']));
      qryExecutar.ParamByName('d1').AsDate := DateTimePicker1.Date;
      qryExecutar.ParamByName('d2').AsInteger := qryConsulta.FieldByName('codpro').AsInteger;
      qryExecutar.Transaction := DM1.GetTransaction(AIndexTrans);
      qryExecutar.ExecSQL;

      Log_Edicao(AIndexTrans);

      qryConsulta.Next;
    end;
  end;

  QT1 := 0;
  QT2 := 0;
  QT3 := 0;
  COD := 0;

  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Text := 'select * from itecompras where nota = :nota and cancelado = 0 and emissao = :emissao';
  if numero_nota = 0 then
  qryConsulta.ParamByName('nota').AsString := numero
  else
  qryconsulta.ParamByName('nota').AsString := IntToStr(numero_nota);
  qryConsulta.ParamByName('emissao').AsDate := DateTimePicker1.Date;
  qryConsulta.Open;

  qryConsulta.First;
  while not qryConsulta.Eof do
  begin
    COD := qryConsulta.FieldByName('codigo').AsInteger;

    qryEstoque.Close;
    qryEstoque.SQL.Clear;
    qryEstoque.SQL.Text := 'select quantidade from produtoempresa where id = :d0';
    qryEstoque.ParamByName('d0').AsInteger := COD;
    qryEstoque.Open;

    QT1 := qryConsulta.FieldByName('QTD').AsFloat;

    QT2 := qryEstoque.FieldByName('QUANTIDADE').AsFloat;

    QT3 := QT1 + QT2;

    qryExecutar.Close;
    qryExecutar.SQL.Clear;
    qryExecutar.SQL.Text := 'update produtoempresa set quantidade = :d0,dataultimacompra = :D1 where id = :d2';
    qryExecutar.ParamByName('d0').AsFloat := QT3; // StrToFloat((dm1.Q12.FieldByName('quantidade'])+(dm1.q16.FieldByName('qtd']));
    qryExecutar.ParamByName('d1').AsDate := DateTimePicker1.Date;
    qryExecutar.ParamByName('d2').AsInteger := qryConsulta.FieldByName('codigo').AsInteger;
    qryExecutar.Transaction := DM1.GetTransaction(AIndexTrans);
    qryExecutar.ExecSQL;

    Log_Inclusao(AIndexTrans);

    customedio(AIndexTrans);

    if not Parametro.PRECO_VENDA then
    begin
      qryExecutar.Close;
      qryExecutar.SQL.Clear;
      qryExecutar.SQL.Text := 'update produtoeservicoempresa set precocustomedio = :d0 where id = :d1';
      qryExecutar.ParamByName('d0').AsFloat := rescustomedio; // dm1.Q16.FieldByName('preco'];
      qryExecutar.ParamByName('d1').AsInteger := qryConsulta.FieldByName('codigo').AsInteger;
      qryExecutar.ExecSQL;
    end
    else
    begin
      qryExecutar.Close;
      qryExecutar.SQL.Clear;
      qryExecutar.SQL.Text := 'update produtoeservicoempresa set precocustomedio = :precocustomedio,precocusto = :precocusto, precovenda = :precovenda,  percentual = :percentual, atacado = :atacado, custo_seguranca = :custo_seguranca  where id = :id';
//      qryExecutar.SQL.Text := 'update produtoeservicoempresa set precocustomedio = :precocustomedio,precocusto = :precocusto, precovenda = :precovenda,  percentual = :percentual  where id = :id';
      qryExecutar.ParamByName('precocustomedio').AsFloat := rescustomedio; // dm1.Q16.FieldByName('preco'];
      qryExecutar.ParamByName('precocusto').AsFloat := qryConsulta.FieldByName('preco').AsFloat;
      qryExecutar.ParamByName('precovenda').AsFloat := qryConsulta.FieldByName('preco_venda').AsFloat;
      qryExecutar.ParamByName('percentual').AsFloat := qryConsulta.FieldByName('margem').AsFloat;
      qryExecutar.ParamByName('atacado').AsFloat := qryConsulta.FieldByName('atacado').AsFloat;
      qryExecutar.ParamByName('id').AsInteger := qryConsulta.FieldByName('codigo').AsInteger;
      qryExecutar.ParamByName('custo_seguranca').AsFloat := qryConsulta.FieldByName('preco').AsFloat;
      qryExecutar.ExecSQL;
    end;

    qryExecutar.Close;
    qryExecutar.SQL.Clear;
    //qryExecutar.SQL.Text := 'update produtoeservico set despesas = :despesas , tot_custo = :tot_custo, ipi = :ipi , frete = :frete, cf = :cf, icms_st = :icms_st where id = :id';
    qryExecutar.SQL.Text := 'update produtoeservico set despesas = :despesas , tot_custo = :tot_custo, ipi = :ipi , frete = :frete, icms_st = :icms_st where id = :id';
    qryExecutar.ParamByName('despesas').AsFloat := qryConsulta.FieldByName('OUTRAS_DESP_ACRE').AsFloat;
    qryExecutar.ParamByName('tot_custo').AsFloat := qryConsulta.FieldByName('preco').AsFloat;
    qryExecutar.ParamByName('ipi').AsFloat := qryConsulta.FieldByName('ipi').AsFloat;
    qryExecutar.ParamByName('frete').AsFloat := qryConsulta.FieldByName('frete').AsFloat;
  //  qryExecutar.ParamByName('cf').AsFloat := StrToFloat(qryConsulta.FieldByName('cf').AsString);
    qryExecutar.ParamByName('icms_st').AsFloat := qryConsulta.FieldByName('TOT_ICMS_SUB').AsFloat;
    qryExecutar.ParamByName('id').AsInteger := qryConsulta.FieldByName('codigo').AsInteger;

    qryExecutar.ExecSQL;

    qryConsulta.Next;
  end;
end;

procedure TFentped.Salvar(AIndexTrans: Integer);
begin
  if novo = true then
  begin
    try
    qryExecutar.Close;
    qryExecutar.SQL.Clear;
    qryExecutar.SQL.Add(' insert into compras (nota, modelo, serie, subserie, emissao, fornecedor, hora, cfops, obs, natureza, total, dolar,tot_dolar,tot_frete,especie,pis_valor_bc,desconto,comercializacao,codcar,nfe,chave_nfe,cancelado) values (:d0,:d1,');
    qryExecutar.SQL.Add(' :d2,:d3,:d4,:d5,:d6,:d7,:d8,:d9,:d10,:d11,:d12,:d13,:d14,:d15,:d16,:d17,:d18,:nfe,:chave_nfe,:cancelado)');
    qryExecutar.Params[0].AsString := Edit1.Text;
    qryExecutar.Params[1].AsString := '55';
    qryExecutar.Params[2].AsString := '001';
    qryExecutar.Params[3].AsString := '01';
    qryExecutar.Params[4].AsDate := DateTimePicker1.Date;
    qryExecutar.Params[5].AsInteger := StrToInt(Edit2.Text);
    qryExecutar.Params[6].AsTime := now;
    qryExecutar.Params[7].AsString := Edit12.Text; // '1102';
    qryExecutar.Params[8].AsString := Memo1.Text;
    qryExecutar.Params[9].AsString := '';
    qryExecutar.Params[10].AsFloat := total - StrToFloat(Edit56.Text);
    qryExecutar.Params[11].AsFloat := StrToFloat(Edit9.Text);
    qryExecutar.Params[12].AsFloat := StrToFloat(Edit10.Text);
    qryExecutar.Params[13].AsFloat := StrToFloat(Edit11.Text);
    qryExecutar.Params[14].AsString := ComboBox1.Text;
    qryExecutar.Params[15].AsFloat := StrToFloatdef(Edit55.Text, 0);
    qryExecutar.Params[16].AsFloat := StrToFloatdef(Edit56.Text, 0);
    if ComboBox1.Text = 'CAIXA' then
      qryExecutar.Params[17].AsInteger := 0
    else
      qryExecutar.Params[17].AsInteger := 1;
    if Edit58.Text = '' then
      qryExecutar.Params[18].AsInteger := 0
    else
      qryExecutar.Params[18].AsInteger := StrToInt(Edit58.Text);
    qryExecutar.ParamByName('nfe').AsInteger := StrToInt(cbtipo.Text);
    qryExecutar.ParamByName('chave_nfe').Asstring := chaveacesso;
    qryExecutar.ParamByName('cancelado').AsInteger := 0;
//    qryExecutar.Transaction := DM1.GetTransaction(AIndexTrans);
    qryExecutar.ExecSQL;

    if qryExecutar.Transaction.Active then
      qryExecutar.Transaction.commit;
    except
    if qryExecutar.Transaction.Active then
      qryExecutar.Transaction.Rollback;
    end;
  end
  else
  begin
    try
    qryExecutar.Close;
    qryExecutar.SQL.Clear;
    qryExecutar.SQL.Add( ' update compras set modelo=:d0, serie=:d1, subserie=:d2, emissao=:d3, fornecedor=:d4, hora=:d5, cfops=:d6, obs=:d7, natureza=:d8, total=:d9, dolar=:d10,tot_dolar=:d11,tot_frete=:d12,especie=:d13,pis_valor_bc=:d14,desconto=:d15,' );
    qryExecutar.SQL.Add( ' comercializacao=:d16, codcar =:d17, nfe = :nfe, chave_nfe = :chave_nfe, cancelado = :cancelado where nota=:nota ' );
    qryExecutar.Params[0].AsString := '55';
    qryExecutar.Params[1].AsString := '001';
    qryExecutar.Params[2].AsString := '01';
    qryExecutar.Params[3].AsDate := DateTimePicker1.Date;
    qryExecutar.Params[4].AsInteger := StrToInt(Edit2.Text);
    qryExecutar.Params[5].AsTime := now;
    qryExecutar.Params[6].AsString := Edit12.Text; // '1102';
    qryExecutar.Params[7].AsString := Memo1.Text;
    qryExecutar.Params[8].AsString := '';
    qryExecutar.Params[9].AsFloat := StrToFloat(Edit10.Text);
    qryExecutar.Params[10].AsFloat := StrToFloat(Edit9.Text);
    qryExecutar.Params[11].AsFloat := StrToFloat(Edit9.Text);
    qryExecutar.Params[12].AsFloat := StrToFloat(Edit11.Text);
    qryExecutar.Params[13].AsString := ComboBox1.Text;
    qryExecutar.Params[14].AsFloat := StrToFloatdef(Edit55.Text, 0);
    qryExecutar.Params[15].AsFloat := StrToFloatdef(Edit56.Text, 0);
    if ComboBox1.Text = 'CAIXA' then
      qryExecutar.Params[16].AsInteger := 0
    else
      qryExecutar.Params[16].AsInteger := 1;
    if Edit58.Text = '' then
      qryExecutar.Params[17].AsInteger := 0
    else
      qryExecutar.Params[17].AsInteger := StrToInt(Edit58.Text);
    qryExecutar.ParamByName('nfe').AsInteger := StrToInt(cbtipo.Text);
    qryExecutar.ParamByName('chave_nfe').Asstring := chaveacesso;
    qryExecutar.ParamByName('nota').AsString := Edit1.Text;
    qryExecutar.ParamByName('cancelado').AsInteger := 0;
//    qryExecutar.Transaction := DM1.GetTransaction(AIndexTrans);
    qryExecutar.ExecSQL;

    if qryExecutar.Transaction.Active then
      qryExecutar.Transaction.commit;
    except
    if qryExecutar.Transaction.Active then
      qryExecutar.Transaction.Rollback;
    end;
  end;
end;

procedure TFentped.SalvarRascunho;
// Salva cabeçalho + itens com SINALM=0 (nota EM ABERTO, sem mexer no estoque)
var
  Index: Integer;
begin
  Index := DM1.StartTransaction;
  try
    Salvar(Index);   // grava/atualiza COMPRAS (cabecalho)
    DM1.Commit(Index);
    Trava;
    btnEfetivar.Enabled := True;  // habilita efetivar apos salvar rascunho
    messagedlgPT(
      'Nota salva em aberto (rascunho).' + #13#10 +
      'Os itens NÃO foram confirmados no estoque.' + #13#10 +
      'Use "EFETIVAR NOTA" quando quiser confirmar.',
      mtInformation, [mbOK], 0);
  except
    on e: Exception do
    begin
      DM1.Rollback(Index);
      messagedlgPT('Erro ao salvar rascunho: ' + e.Message, mtError, [mbOK], 0);
    end;
  end;
end;

procedure TFentped.btnEfetivarClick(Sender: TObject);
// Efetiva a nota: seta SINALM=1 nos itens e processa estoque + financeiro
var
  nCount: Integer;
begin
  // verifica se há itens em aberto (SINALM=0) para essa nota
  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Text :=
    'SELECT COUNT(*) AS QTD FROM ITECOMPRAS ' +
    'WHERE NOTA=:nota AND FORNECEDOR=:forn AND EMISSAO=:emissao ' +
    '  AND CANCELADO=0 AND SINALM=0';
  qryConsulta.ParamByName('nota').AsString := Edit1.Text;
  qryConsulta.ParamByName('forn').AsInteger := StrToIntDef(Edit2.Text, 0);
  qryConsulta.ParamByName('emissao').AsDate := DateTimePicker1.Date;
  qryConsulta.Open;
  nCount := qryConsulta.FieldByName('QTD').AsInteger;
  qryConsulta.Close;

  if nCount = 0 then
  begin
    messagedlgPT(
      'N'#227'o h'#225' itens em aberto para efetivar nesta nota.' + #13#10 +
      'Verifique se a nota j'#225' foi efetivada anteriormente.',
      mtWarning, [mbOK], 0);
    Exit;
  end;

  if messagedlgPT(
    'EFETIVAR a nota ' + Edit1.Text + '?' + #13#10 +
    IntToStr(nCount) + ' item(ns) ser'#227'o confirmados no estoque.' + #13#10#13#10 +
    'Esta a'#231#227'o N'#195'O pode ser desfeita.',
    mtConfirmation, [mbYes, mbNo], 0) <> mrYes then Exit;

  // chama o Gravar original que faz SINALM=1 + estoque + financeiro
  recalcula_nitem;
  fim := True;
  if ComboBox1.ItemIndex = 0 then pgto := '0'
  else if ComboBox1.ItemIndex = 1 then pgto := '1'
  else pgto := '2';
  numero := Edit1.Text;
  Gravar;
end;

procedure TFentped.Gravar;
var
  Index: Integer;
begin
  finalizado := 1;

  Index := DM1.StartTransaction;
  try
      // financeiro
    if not(Edit12.Text = '1910') or (Edit12.Text = '2910') then
    begin
      if pgto = '0' then Caixa(Index);

      if pgto = '1' then Pagar(Index);
    end;

    if finalizado = 1 then
      begin
        // Confirmar itens no estoque: sinalm 0->1 dispara trigger somando QTD ao estoque por item
        qryExecutar.Close;
        qryExecutar.SQL.Clear;
        qryExecutar.SQL.Add('UPDATE ITECOMPRAS SET SINALM=1 WHERE NOTA=:nota AND FORNECEDOR=:forn AND EMISSAO=:emissao AND CANCELADO=0 AND SINALM=0');
        qryExecutar.ParamByName('nota').AsString := Edit1.Text;
        qryExecutar.ParamByName('forn').AsInteger := StrToInt(Edit2.Text);
        qryExecutar.ParamByName('emissao').AsDate := DateTimePicker1.Date;
        qryExecutar.Transaction := DM1.GetTransaction(Index);
        qryExecutar.ExecSQL;


        // baixar estoque
        //if CBTIPO.ItemIndex = 0 then

        if importaXML = 0 then
        Dados_Estoque_Preco(Index)
        else
        Dados_Estoque_Importa(Index);

        //        Baixa_Estoque(Index);

        if Parametro.VEICULO then
        begin
          Lote(index);

          Est_Carro(index);

          Criar_Codbarras(index);
        end;

        if CBTIPO.ItemIndex = 1 then
          begin
            if parametro.DEFENSIVO then
               defensivo;
          end;

        If messagedlgPT('DESEJA GERAR A IMPRESS�O EM FOLHA A4?',mtConfirmation,[mbyes,mbno],0)=mryes
        then
        Imprimir ELSE
        Imprimir_40_New;

        Limpa;
        Trava;
        DM1.Commit(index);
      end
      else
      begin
        DM1.Rollback(index);
        Exit;
      end;
  except
    on e: exception do
    begin
      DM1.Rollback(index);
      messagedlgPT('Erro ao Gravar o Pedido' + #10#13 + 'Erro: ' + e.Message, mtError, [mbOK], 0);
    end;
  end;
end;

procedure TFentped.Caixa(AIndexTrans: Integer);
var
  codcai: Integer;
  saldo: real;
begin
  codcai := 0;
  saldo := 0;

  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Add('select max(codigo) from caixa');
  qryConsulta.Open;

  codcai := qryConsulta.FieldByName('max').AsInteger;

  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Text := 'select saldo from caixa where codigo = :D0';
  qryConsulta.Params[0].AsInteger := codcai;
  qryConsulta.Open;
  if not qryConsulta.IsEmpty then
    saldo := qryConsulta.FieldByName('saldo').AsFloat;

  qryExecutar.Close;
  qryExecutar.SQL.Clear;
  qryExecutar.SQL.Text := 'insert into caixa (data,hora,documento,custo,conta,entrada,saida,saldo,historico,gravacao,origem) values (:d0,:d1,:d2,:d3,:d4,:d5,:d6,:d7,:d8,:d9,:d10)';
  qryExecutar.ParamByName('d0').AsDate := now;
  qryExecutar.ParamByName('d1').AsTime := now;
  qryExecutar.ParamByName('d2').AsString := 'C' + Edit1.Text;
  qryExecutar.ParamByName('d3').AsInteger := 0;
  qryExecutar.ParamByName('d4').AsInteger := Parametro.CONTA_FORNECEDOR;
  qryExecutar.ParamByName('d5').AsFloat := 0;

  if not Parametro.DESPESASF then
  begin
    qryExecutar.ParamByName('d6').AsFloat := total - StrToFloat(Edit56.Text);
    qryExecutar.ParamByName('d7').AsFloat := saldo - (total - StrToFloat(Edit56.Text));
  end
  else
  begin
    qryExecutar.ParamByName('d6').AsFloat := total + StrToFloat(Label65.Caption) - StrToFloat(Edit56.Text);
    qryExecutar.ParamByName('d7').AsFloat := (total + StrToFloat(Label65.Caption) - StrToFloat(Edit56.Text)) - saldo;
  end;

  qryExecutar.ParamByName('d8').AsString := 'Compra � vista ' + copy(Edit3.Text, 1, 30);
  qryExecutar.ParamByName('d9').AsString := DateTimeToStr(now);
  qryExecutar.ParamByName('d10').AsString := 'COM' + Edit1.Text;
  qryExecutar.Transaction := DM1.GetTransaction(AIndexTrans);
  qryExecutar.ExecSQL;
end;

procedure TFentped.Pagar(AIndexTrans: Integer);
begin
  Atualiza_Valores;

  qryExecutar.Close;
  qryExecutar.SQL.Clear;
  qryExecutar.SQL.Text := 'delete from pagar where numero = :numero';
  qryExecutar.ParamByName('numero').AsString := Edit1.Text;
  qryExecutar.Transaction := DM1.GetTransaction(AIndexTrans);
  qryExecutar.ExecSQL;

  if fparc = nil then
    fparc := TFparc.create(Application);
  fparc.sit := '2';
  fparc.Index := AIndexTrans;

  if not Parametro.local then
  begin
    if not Parametro.DESPESASF then
      fparc.Edit1.Text := formatfloat('0.0000', total + StrToFloat(edit11.Text))
    else
      fparc.Edit1.Text := formatfloat('0.0000', total + StrToFloat(Label65.Caption));
    fparc.frete := 0;
  end
  else
  begin
    if not Parametro.DESPESASF then
      fparc.Edit1.Text := formatfloat('0.0000', total + StrToFloat(edit11.Text))
    else
      fparc.Edit1.Text := formatfloat('0.0000', total + StrToFloat(Label65.Caption));
    fparc.frete := v4;
  end;

  fparc.showmodal;
  fparc.release;
  fparc := nil;
  Fentped.SetFocus;
end;

procedure TFentped.b4Click(Sender: TObject);
begin
  if Edit1.Text = '' then
    b5.Click;

//  Gerar_item(AIndexTrans);

  DBGrid1.Enabled := true;

  novo := False;

  Destrava;

  Edit1.Enabled := False;

  Edit2.SetFocus;

  limpa_ivenda := '0';

  //recalcula_item;

  Atualiza_Valores;

//  Qtd_Tempor;
end;

procedure TFentped.b6Click(Sender: TObject);
var
  Index: Integer;
begin
  //index := DM1.StartTransaction;
  try
    if messagedlgPT('Tem Certeza que Deseja Cancelar este Registro?', mtconfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      Trava;

//      qryExecutar.Transaction := DM1.GetTransaction(index);

      qryExecutar.Close;
      qryExecutar.SQL.Clear;
      //qryExecutar.SQL.Text := 'delete from compras where nota = :d0';
      qryExecutar.SQL.Text := 'update compras set cancelado = 1 where nota = :nota and emissao = :emissao';
      qryExecutar.ParamByName('nota').AsString := Edit1.Text;
      qryExecutar.ParamByName('emissao').AsDate := DateTimePicker1.Date;
      qryExecutar.ExecSQL;

      qryExecutar.Close;
      qryExecutar.SQL.Clear;
      //qryExecutar.SQL.Text := 'delete from itecompras where nota = :D0';
      qryExecutar.SQL.Text := 'update itecompras set cancelado = 1, sinalm = 0 where nota = :nota and emissao =:emissao';
      qryExecutar.ParamByName('nota').AsString := Edit1.Text;
      qryexecutar.ParamByName('emissao').AsDate := DateTimePicker1.Date;
      qryExecutar.ExecSQL;

//      qryExecutar.Close;
//      qryExecutar.SQL.Clear;
//      qryExecutar.SQL.Text := 'delete from temp_entrada where nota = :nota';
//      qryExecutar.ParamByName('nota').AsString := Edit1.Text;
//      qryExecutar.ExecSQL;

      Limpa;

//      DM1.Commit(index);
      if qryExecutar.Transaction.Active then
        qryExecutar.Transaction.Commit;
    end;
  except
    on e: exception do
    begin
//      DM1.Rollback(index);
      if qryExecutar.Transaction.Active then
        qryExecutar.Transaction.Rollback;

      messagedlgPT('Erro ao Excluir Nota de Entrada' + #10#13 + 'Erro: ' + e.Message, mtError, [mbOK], 0);
    end;
  end;
end;

procedure TFentped.Edit4E(Sender: TObject);
begin
  try
    if Edit4.Text = '' then
    begin
      BitBtn2.SetFocus;
    end
    else
    begin
      Edit13.Text := 'UN';
      Edit19.Text := '0000';
      Edit26.Text := '000';
      Edit18.Text := '0000';
      Edit23.Text := '40,0000';
      Edit22.Text := '0,0000';
      Edit6.Text := '0000';
      Edit8.Text := '0,0000';
      Edit57.Text := '0,0000';
      Edit14.Text := '0,0000';
      Edit15.Text := '0,0000';
      Edit16.Text := '0,0000';
      Edit20.Text := '0,0000';
      Edit21.Text := '0,0000';
      Edit27.Text := '0,0000';
      Edit25.Text := '0,0000';
      Edit44.Text := '0,0000';
      Edtatacado.Text := '0,0000';

      DM1.Q16.Close;
      DM1.Q16.SQL.Clear;
      DM1.Q16.SQL.Add( ' select p1.id, p3.codigointerno, p1.codigobarra, p2.quantidade, p3.descricao, p3.un_medida, p4.precocusto, p4.precovenda,p4.precodolar,p3.cfop,p3.csosn,p3.cest,p4.percentual,p4.atacado from produto p1, PRODUTOEMPRESA p2, ');
      DM1.Q16.SQL.Add( ' PRODUTOESERVICO p3, PRODUTOESERVICOEMPRESA p4 where p1.id = p2.id and p1.id = p3.id and p1.id = p4.id and p1.id = :d0 order by p3.descricao ' );
      DM1.Q16.ParamByName('d0').AsInteger := StrToInt(Edit4.Text);
      DM1.Q16.Open;

      if not DM1.Q16.IsEmpty then
      begin
        Edit4.Text := DM1.Q16.FieldByName('id').AsString;

        Edit5.Text := DM1.Q16.FieldByName('descricao').AsString;

        Edit13.Text := DM1.Q16.FieldByName('un_medida').AsString;

        Edit19.Text := DM1.Q16.FieldByName('cfop').AsString;

        Edit26.Text := DM1.Q16.FieldByName('csosn').AsString;

        Edit18.Text := DM1.Q16.FieldByName('cest').AsString;

        Edit23.Text := formatfloat('0.0000', DM1.Q16.FieldByName('percentual').AsFloat);

        Edit24.Text := formatfloat('0.0000', DM1.Q16.FieldByName('precovenda').AsFloat);

        Edit7.Text := formatfloat('0.0000', DM1.Q16.FieldByName('precodolar').AsFloat);

        edtAtacado.Text := formatfloat('0.0000', DM1.Q16.FieldByName('atacado').AsFloat);

        if not Parametro.DOLAR then
          Edit7.Text := formatfloat('0.0000', DM1.Q16.FieldByName('precocusto').AsFloat);

        if Edit6.CanFocus then
          Edit6.SetFocus;
      end
      else
      begin
        messagedlgPT('Produto n�o encontrado', mtError, [mbOK], 0);
        edtBarras.Clear;
        if edtBarras.CanFocus then edtBarras.SetFocus;
      end;
    end;
  except
    on e: exception do
      messagedlgPT('Erro ao Inserir Dados Produto' + #10#13 + 'Erro:' + e.Message, mtError, [mbOK], 0);
  end;
end;

procedure TFentped.ComboBox1Exit(Sender: TObject);
begin
  if not Parametro.VEICULO then
  begin
    if not Parametro.DOLAR then
      Edit4.SetFocus
    else
      Edit9.SetFocus;
  end
  else
  begin
    if not Parametro.DOLAR then
      btnCar.SetFocus
    else
      Edit9.SetFocus;
  end;
end;

procedure TFentped.Excluiritem1Click(Sender: TObject);
var
  Index: Integer;
  Xcodigo : Integer;
  Xqtd : Real;
begin
Xcodigo := 0;
Xqtd := 0;
//  index := DM1.StartTransaction;
  try
    Xcodigo := qryConDBgrid.FieldByName('codigo').AsInteger;
    Xqtd := qryConDBgrid.FieldByName('qtd').AsFloat;

    qryexecutar.Close;
    qryexecutar.SQL.Clear;
    qryexecutar.SQL.Text := 'update itecompras set cancelado = 1 , sinalm = 0 where nota = :nota and item = :item and emissao =:emissao and codigo = :codigo';
    qryexecutar.ParamByName('nota').AsString := Edit1.Text;
    qryexecutar.ParamByName('item').AsInteger := qryConDBgrid.FieldByName('item').AsInteger;
    qryexecutar.ParamByName('emissao').AsDate := DateTimePicker1.Date;
    qryexecutar.ParamByName('codigo').AsInteger := qryConDBgrid.FieldByName('codigo').AsInteger;
    qryexecutar.ExecSQL;
    if qryexecutar.Transaction.Active then
      qryexecutar.Transaction.Commit;
  except
    on e: exception do
    begin
    //  DM1.Rollback(index);
    if qryexecutar.Transaction.Active then
      qryexecutar.Transaction.Rollback;
      messagedlgPT('Erro ao Excluir Item' + #10#13 + 'Erro: ' + e.Message, mtError, [mbOK], 0);
    end;
  end;

  if parametro.ESTOQUE then
    begin
      qryBuscaQTD.Close;
      qryBuscaQTD.SQL.Clear;
      qryBuscaQTD.SQL.Add('select quantidade from produtoempresa where id = :id ');
      qryBuscaQTD.ParamByName('id').AsInteger := Xcodigo; //qryConDBgrid.FieldByName('codigo').AsInteger;
      qryBuscaQTD.Open;

      qryAltera.Close;
      qryaltera.SQL.Clear;
      qryaltera.SQL.Add(' insert into alteracao_estoque ( id , idproduto , data , hora , operador , qtd , qtd_antiga ,qtd_atual, tipo, numero ) values ( :id , :idproduto , :data , :hora , :operador , :qtd , :qtd_antiga , :qtd_atual, :tipo, :numero ) ');
      qryAltera.ParamByName('idproduto').AsInteger := Xcodigo; //qryConDBgrid.FieldByName('codigo').AsInteger;
      qryAltera.ParamByName('data').AsDate := now;
      qryAltera.ParamByName('hora').Astime := now;
      qryAltera.ParamByName('operador').Asstring := GUsuario.Nome;
      qryAltera.ParamByName('qtd').AsFloat := Xqtd; //qryConDBgrid.FieldByName('qtd').AsInteger;
      qryAltera.ParamByName('qtd_antiga').AsFloat := qryBuscaQTD.FieldByName('quantidade').AsFloat;
      qryAltera.ParamByName('qtd_atual').AsFloat := qryBuscaQTD.FieldByName('quantidade').AsFloat - Xqtd; //qryConDBgrid.FieldByName('qtd').AsInteger;
      qryAltera.ParamByName('TIPO').Asstring := 'EXCLUIR ITEM ENTRADA';
      qryAltera.ParamByName('numero').Asstring := edit1.text;
      qryaltera.ExecSQL;
    end;

  Atualiza_Valores;
end;

procedure TFentped.Edit11Exit(Sender: TObject);
begin
  Edit11.Text := formatfloat('0.0000', StrToFloat(Edit11.Text));

  if qryconsulta.IsEmpty then
  Label2.Caption := 'Valor Total R$: ' + formatfloat('0.0000', StrToFloat(edit55.Text) + StrToFloat(edit11.Text) ) else
  Label2.Caption := 'Valor Total R$: ' + formatfloat('0.0000', qryConsulta.FieldByName('total').AsFloat + StrToFloat(edit55.Text) + StrToFloat(edit11.Text) );

  BitBtn1.SetFocus;
end;

procedure TFentped.Edit9Exit(Sender: TObject);
begin
  if total = 0 then
  begin

  end
  else
  begin
    Edit10.Text := formatfloat('0.0000', StrToFloat(Edit9.Text) * total);
  end;
end;

procedure TFentped.Edit25Enter(Sender: TObject);
begin
  Edit25.Color := CLred;
end;

procedure TFentped.Edit25Exit(Sender: TObject);
begin
  Edit25.Color := clNavy;
  Edit25.Text := formatfloat('0.0000', StrToFloat(Edit25.Text));
  if edtAtacado.CanFocus then
    edtAtacado.SetFocus;
end;

procedure TFentped.Edit23Exit(Sender: TObject);
var
  v1, v2, v3: real;
begin
  v1 := 0;
  v2 := 0;
  v3 := 0;

  /// ///valor venda ///////
  /// /////////////////////////////////////
  v1 := StrToFloat(Edit7.Text);
  v2 := StrToFloat(Edit23.Text);

  v3 := ((((v1 + soma_imposto) / 100) * v2) + v1);

  Edit23.Text := formatfloat('0.0000', StrToFloat(Edit23.Text));

  Edit27.Text := formatfloat('0.0000', v3);

  Edit25.Text := formatfloat('0.00', v3);
 // Edit25.Text := Edit24.Text; // formatfloat('0.00', v3);

  Edit8.Text := formatfloat('0.0000', StrToFloat(Edit8.Text) + soma_imposto);
  /// //////////////////////////////////////////////
  ///
  ///
  /// valor atacado /////////////////////////////
  /// ///////////////////////////////
  v1 := 0;
  v2 := 0;
  v3 := 0;

  v1 := StrToFloat(Edit7.Text);

  v3 := ((v1 / 100) * 25) + v1;
  lbSugerido.Caption := 'Vl. Sugerido R$: ' + formatfloat('0.0000', v3);
  /// ////////////////////////////////////////////
  Edit25.SetFocus;
end;

procedure TFentped.FormActivate(Sender: TObject);
begin
  panel4.Top := (Screen.Height div 2) - (panel4.Height div 2);
  panel4.Left := (Screen.Width div 2) - (panel4.Width div 2);

  panel8.Top := (Screen.Height div 2) - (panel8.Height div 2);
  panel8.Left := (Screen.Width div 2) - (panel8.Width div 2);

  panel11.Top := (Screen.Height div 2) - (panel11.Height div 2);
  panel11.Left := (Screen.Width div 2) - (panel11.Width div 2);
end;

procedure TFentped.FormClose(Sender: TObject; var Action: TCloseAction);
var
  Trans: TIBTransaction;
begin
  Trans := DM1.GetTransaction(index);
  if (Trans <> nil) and (Trans.InTransaction) then
    Trans.Rollback;
end;

procedure TFentped.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = vk_escape then
  begin
    limpa_ivenda := '1';

    Edit4.Clear;
    Edit5.Clear;
    Edit13.Text := 'UN';
    Edit6.Text := '0000';
    Edit18.Text := '0';
    Edit19.Text := '0000';
    Edit26.Text := '0000';
    Edit7.Text := '0,0000';
    Edit44.Text := '0,0000';
    Edit57.Text := '0,0000';
    Edit14.Text := '0,0000';
    Edit15.Text := '0,0000';
    Edit16.Text := '0,0000';
    Edit17.Text := '0,0000';
    Edit20.Text := '0,0000';
    Edit21.Text := '0,0000';
    Edit22.Text := '0,0000';
    Edit23.Text := '0,0000';
    Edit27.Text := '0,0000';
    Edit8.Text := '0,0000';
    Edit24.Text := '0,0000';
    Edit25.Text := '0,0000';
    edtAtacado.Text := '0,0000';
    edtBarras.Clear;

    if Edit4.Visible then
      begin
        if Edit4.CanFocus then Edit4.SetFocus
      end
      else
      begin
      if edtBarras.CanFocus then edtBarras.SetFocus;
      end;

    limpa_ivenda := '0';
  end;

  if Key = vk_F2 then
    b4.Click; // editar;

  if Key = vk_F3 then
    b5.Click; // buscar;

  if Key = vk_F4 then
    b3.Click; // novo;

  if Key = vk_F5 then
    b2.Click; // salvar;

  if Key = vk_F6 then
    b1.Click; // cancelar;

  // IF key = vk_F7 then B6.Click;  //cancelar;

  if Key = vk_F8 then // DESCONTO TOTAL
  begin
    Edit4.SetFocus;

    Panel8.Visible := true;
    panel8.Left := (Self.ClientWidth div 2) - (panel8.Width div 2);
    panel8.Top := (Self.ClientHeight div 2) - (panel8.Height div 2);

    ComboBox2.SetFocus;

    DM1.Q16.Close;
    DM1.Q16.SQL.Clear;
    DM1.Q16.SQL.Add(' select sum(total) from itecompras where nota = :nota and emissao =:emissao and fornecedor =:fornecedor ');
    DM1.Q16.ParamByName('nota').AsString := Edit1.Text;
    dm1.Q16.ParamByName('emissao').AsDate := DateTimePicker1.Date;
    dm1.Q16.ParamByName('fornecedor').AsInteger := StrToInt(edit2.Text);
    DM1.Q16.Open;

    MaskEdit25.Text := formatfloat('0.0000', DM1.Q16.FieldByName('sum').AsFloat); // label14.caption;

    if Parametro.DIGITO = 3 then
    begin
      MaskEdit23.Text := '0,000';
    end
    else
    begin
      MaskEdit23.Text := '0,0000';
    end;

    MaskEdit26.Text := formatfloat('0.0000', DM1.Q16.FieldByName('sum').AsFloat); // label14.caption;
    ComboBox2.SetFocus;
  end;

  if Key = vk_F9 then
    b9.Click; // produto novo ;

  if Key = vk_F10 then
  begin
    Panel11.Visible := true;
//    panel11.Left := (panel11.ClientWidth div 2) - (panel11.Width div 2);
//    panel11.Top := (panel11.ClientHeight div 2) - (panel11.Height div 2);

    Panel11.SetFocus;

    Memo1.SetFocus;
  end;

  if Key = vk_F11 then
  begin
    BitBtn10.Click;
  end;

  if Key = vk_F12 then
    b7.Click; // cancelar;

  if (ssCtrl in Shift) then
    if Key = 68 then
    begin
      retorna_desconto;
    end;
end;

procedure TFentped.Edit14Exit(Sender: TObject);
begin
  Edit14.Text := formatfloat('0.0000', StrToFloat(Edit14.Text));
  Soma_Impostos;
end;

procedure TFentped.Edit15Exit(Sender: TObject);
begin
  Edit15.Text := formatfloat('0.0000', StrToFloat(Edit15.Text));
  Soma_Impostos;
end;

procedure TFentped.Edit16Exit(Sender: TObject);
begin
  Edit16.Text := formatfloat('0.0000', StrToFloat(Edit16.Text));
  Soma_Impostos;
end;

procedure TFentped.Edit17Exit(Sender: TObject);
begin
  Edit17.Text := formatfloat('0.0000', StrToFloat(Edit17.Text));
  Soma_Impostos;
end;

procedure TFentped.Edit20Exit(Sender: TObject);
begin
  Edit20.Text := formatfloat('0.0000', StrToFloat(Edit20.Text));
  Soma_Impostos;
end;

procedure TFentped.Edit21Exit(Sender: TObject);
begin
  Edit21.Text := formatfloat('0.0000', StrToFloat(Edit21.Text));
  Soma_Impostos;
end;

procedure TFentped.Edit22Exit(Sender: TObject);
begin
  Edit22.Text := formatfloat('0.0000', StrToFloat(Edit22.Text));
  Soma_Impostos;
end;

procedure TFentped.Edit24Exit(Sender: TObject);
begin
  Edit24.Text := formatfloat('0.0000', StrToFloat(Edit24.Text));
end;

procedure TFentped.Edit8Exit(Sender: TObject);
begin
  Edit8.Text := formatfloat('0.0000', StrToFloat(Edit8.Text));
end;

procedure TFentped.Edit27Exit(Sender: TObject);
begin
  Edit27.Text := formatfloat('0.0000', StrToFloat(Edit27.Text));
end;

procedure TFentped.Soma_Impostos;
begin
  soma_imposto := 0;

  soma_imposto := StrToFloat(Edit14.Text) + StrToFloat(Edit15.Text) + StrToFloat(Edit16.Text) + StrToFloat(Edit17.Text) + StrToFloat(Edit20.Text) + StrToFloat(Edit21.Text) + StrToFloat(Edit22.Text) + StrToFloat(Edit44.Text) - StrToFloat(Edit57.Text);

  margem_custo;
end;

procedure TFentped.Soma_Impostos2;
begin
  soma_imposto := 0;

  soma_imposto := (StrToFloat(Edit31.Text) * StrToFloat(Edit30.Text)) + StrToFloat(Edit32.Text) + StrToFloat(Edit33.Text) + StrToFloat(Edit34.Text) + StrToFloat(Edit35.Text) + StrToFloat(Edit36.Text) + StrToFloat(Edit37.Text) + StrToFloat(Edit38.Text) + StrToFloat(Edit45.Text) + StrToFloat(Edit57.Text);
  // edit41.Text := FloatToStr('###,##0.00', soma_impostos);
  Edit41.Text := FloatToStr(soma_imposto);
end;

procedure TFentped.BitBtn5Click(Sender: TObject);
var
  Index: Integer;
  Findex : Integer;
  item : Integer;
begin

//  Findex := DM1.StartTransaction;
//  try
//    if codigo_alteracao <> 0 then
//    begin
//        findex := dm1.StartTransaction;
//        try
//          qryExecutar_del.Close;
//          qryExecutar_del.SQL.Clear;
//          qryExecutar_del.SQL.add(' delete from itecompras where codigo = :codigo and item = :item and nota = :nota');
//          qryExecutar_del.ParamByName('codigo').AsInteger := codigo_alteracao;
//          qryExecutar_del.ParamByName('item').AsInteger := StrToInt(Label56.Caption);
//          qryExecutar_del.ParamByName('nota').AsString := Edit1.Text;
//          qryExecutar_del.Transaction := DM1.GetTransaction(findex);
//          qryExecutar_del.ExecSQL;
//          dm1.Commit(findex);
//          //qryExecutar.Transaction := DM1.TRANS2;
//        except
//            dm1.Rollback(findex);
//        end;
//    end;

//    qryconsulta.Close;
//    qryConsulta.SQL.Clear;
//    qryconsulta.SQL.Add(' select max(item)as item from itecompras where nota = :nota');
//    qryconsulta.ParamByName('nota').AsString := edit1.Text;
//    qryConsulta.Open;
//    item := qryconsulta.FieldByName('item').AsInteger + 1;

//    qryExecutar.Close;
//    qryExecutar.SQL.Clear;
////    qryExecutar.SQL.add(' insert into itecompras (codigo, barras, saida, desconto, acrescimo, qtd, preco, total, tot_icms_sub, icms, ipi, tot_pis, tot_cofins, margem, frete, cf, preco_venda, OUTRAS_DESP_ACRE, codcar, sinalm ,item, nota, cest, un_medida,emissao,fornecedor) values ');
////    qryExecutar.SQL.add(' (:D0, :d1, :d2, :D3,:D4, :d5, :d6, :D7, :D8, :d9, :d10, :D11, :D12, :d13, :d14, :D15, :D16, :D17, :D18, :SINALM, :ITEM, :NOTA, :cest,:un_medida, :emissao,:fornecedor) ');
//    qryExecutar.SQL.add(' update itecompras set codigo=:d0, barras=:d1, saida=:d2, desconto=:d3, acrescimo=:d4, qtd=:d5, preco=:d6, total=:d7, tot_icms_sub=:d8, icms=:d9, ipi=:d10, tot_pis=:d11, tot_cofins=:d12, margem=:d13, frete=:d14, cf = :d15, ');
//    qryExecutar.SQL.Add(' preco_venda=:d16, OUTRAS_DESP_ACRE = :d17, codcar = :d18, cest = :cest , un_medida = :un_medida, sinalm = 1, emissao =:emissao, fornecedor = :fornecedor where item = :item and nota = :nota' );
//    qryExecutar.Params[0].AsInteger := StrToInt(Edit28.Text);
//    qryExecutar.Params[1].AsString := '';
//    qryExecutar.Params[2].AsDate := DateTimePicker2.Date;
//    qryExecutar.Params[3].AsFloat := 0;
//    qryExecutar.Params[4].AsFloat := 0;
//    qryExecutar.Params[5].AsFloat := StrToFloat(Edit31.Text);
//    qryExecutar.Params[6].AsFloat := StrToFloat(Edit30.Text);
//    qryExecutar.Params[7].AsFloat := StrToFloat(Edit41.Text);
//    qryExecutar.Params[8].AsFloat := StrToFloat(Edit33.Text);
//    qryExecutar.Params[9].AsFloat := StrToFloat(Edit32.Text);
//    qryExecutar.Params[10].AsFloat := StrToFloat(Edit36.Text);
//    qryExecutar.Params[11].AsFloat := StrToFloat(Edit34.Text);
//    qryExecutar.Params[12].AsFloat := StrToFloat(Edit35.Text);
//    qryExecutar.Params[13].AsFloat := StrToFloat(Edit39.Text);
//    qryExecutar.Params[14].AsFloat := StrToFloat(Edit37.Text);
//    qryExecutar.Params[15].AsString := Edit38.Text;
//    qryExecutar.Params[16].AsFloat := StrToFloat(Edit43.Text);
//    qryExecutar.Params[17].AsFloat := StrToFloat(Edit45.Text);
//    qryExecutar.Params[18].AsInteger := 0;
//    //qryExecutar.ParamByName('SINALM').AsInteger := 1;
//    qryExecutar.ParamByName('item').AsInteger := StrToInt(Label56.Caption);
//    qryExecutar.ParamByName('nota').AsString := Edit1.Text;
//    qryExecutar.ParamByName('cest').AsString := '0000000';
//    qryExecutar.ParamByName('un_medida').AsString := 'UN';
//    qryExecutar.ParamByName('emissao').AsDate := DateTimePicker2.Date;
//    qryExecutar.ParamByName('fornecedor').AsInteger := StrToInt(Edit2.Text);
////    qryExecutar.Transaction := DM1.GetTransaction(Findex);
//    qryExecutar.ExecSQL;
//
//    //qryExecutar.Transaction := DM1.TRANS2;
//
////    DM1.Commit(Findex);
//  except
//    on e: exception do
//    begin
////      DM1.Rollback(Findex);
//      messagedlgPT('Erro ao Editar Item' + #10#13 + 'Erro: ' + e.Message, mtError, [mbOK], 0);
//    end;
//  end;
  Alterar_itens(Index);

  Panel4.Visible := False;

  Atualiza_Valores;

  Limpa_Valores;

  if Edit4.Visible = true then
    begin
      if edit4.CanFocus then Edit4.SetFocus
      else
      if edit4.CanFocus then Edit4.SetFocus

    end;
end;

procedure TFentped.Edit28Exit(Sender: TObject);
begin
  try
    DM1.Q16.Close;
    DM1.Q16.SQL.Clear;
    DM1.Q16.SQL.Text := 'select p1.id, p3.codigointerno, p1.codigobarra, p2.quantidade, p3.descricao, p3.un_medida, p4.precocusto, p4.precovenda,p4.precodolar,p3.cfop,p3.csosn,p3.cest,p4.percentual from produto p1, PRODUTOEMPRESA p2, PRODUTOESERVICO p3, ';
    DM1.Q16.SQL.Text := DM1.Q16.SQL.Text + 'PRODUTOESERVICOEMPRESA p4 where p1.id = p2.id and p1.id = p3.id and p1.id = p4.id and p1.id = :d0 order by p3.descricao';
    DM1.Q16.ParamByName('d0').AsInteger := StrToInt(Edit4.Text);
    DM1.Q16.Open;

    Edit28.Text := DM1.Q16.FieldByName('id').AsString;
    Edit29.Text := DM1.Q16.FieldByName('descricao').AsString;
    Edit39.Text := formatfloat('0.0000', DM1.Q16.FieldByName('percentual').AsFloat);
    Edit42.Text := formatfloat('0.0000', DM1.Q16.FieldByName('precovenda').AsFloat);
    Edit43.Text := formatfloat('0.0000', DM1.Q16.FieldByName('precovenda').AsFloat);

    Edit30.Text := formatfloat('0.0000', DM1.Q16.FieldByName('precodolar').AsFloat);

    if not Parametro.DOLAR then
      Edit30.Text := formatfloat('0.0000', DM1.Q16.FieldByName('precocusto').AsFloat);

    Edit38.Text := '0,0000';
    if DM1.Q16.FieldByName('precocusto').AsFloat > 0 then
      Edit38.Text := formatfloat('0.0000', ((DM1.Q16.FieldByName('precocusto').AsFloat / 100) * Parametro.cf));

    Edit31.SetFocus;
  except
    on e: exception do
      messagedlgPT('Erro ao chamar Edicao do Produto' + #10#13 + 'Erro: ' + e.Message, mtError, [mbOK], 0);
  end;
end;

procedure TFentped.BitBtn6Click(Sender: TObject);
begin
  Panel4.Visible := False;
  Edit4.SetFocus;
end;

procedure TFentped.Editar1Click(Sender: TObject);
begin
  try
    codigo_alteracao := 0;
    qtd_alteracao := 0;

    Panel4.Visible := true;

    Edit31.SetFocus;

    Edit40.Text := '0,0000';
    Edit45.Text := '0,0000';

    Edit28.Text := qryConDBgrid.FieldByName('codigo').AsString;
    Edit29.Text := qryConDBgrid.FieldByName('descricao').AsString;
    Label56.Caption := qryConDBgrid.FieldByName('item').AsString;
    Edit31.Text := formatfloat('0.0000', qryConDBgrid.FieldByName('qtd').AsFloat);
    Edit30.Text := formatfloat('0.0000', qryConDBgrid.FieldByName('preco').AsFloat);
    Edit32.Text := formatfloat('0.0000', qryConDBgrid.FieldByName('icms').AsFloat);
    Edit33.Text := formatfloat('0.0000', qryConDBgrid.FieldByName('tot_icms_sub').AsFloat);
    Edit34.Text := formatfloat('0.0000', qryConDBgrid.FieldByName('tot_pis').AsFloat);
    Edit35.Text := formatfloat('0.0000', qryConDBgrid.FieldByName('tot_cofins').AsFloat);
    Edit36.Text := formatfloat('0.0000', qryConDBgrid.FieldByName('ipi').AsFloat);
    Edit37.Text := formatfloat('0.0000', qryConDBgrid.FieldByName('frete').AsFloat);
    if qryConDBgrid.FieldByName('cf').AsString = '' then
    Edit38.Text := '0,0000' else
    Edit38.Text := qryConDBgrid.FieldByName('cf').AsString;
    Edit39.Text := formatfloat('0.0000', qryConDBgrid.FieldByName('margem').AsFloat);
    Edit41.Text := formatfloat('0.0000', qryConDBgrid.FieldByName('total').AsFloat);
    Edit42.Text := formatfloat('0.0000', qryConDBgrid.FieldByName('preco_venda').AsFloat);
    Edit43.Text := formatfloat('0.0000', qryConDBgrid.FieldByName('preco_venda').AsFloat);
    Edit45.Text := formatfloat('0.0000', qryConDBgrid.FieldByName('OUTRAS_DESP_ACRE').AsFloat);
  except
    on e: exception do
      messagedlgPT('Erro ao Editar Pedido' + #10#13 + 'Erro: ' + e.Message, mtError, [mbOK], 0);
  end;
end;

procedure TFentped.edtAtacadoEnter(Sender: TObject);
begin
  edtAtacado.Color := CLred;
end;

procedure TFentped.edtAtacadoExit(Sender: TObject);
begin
  edtAtacado.Color := clNavy;
  edtAtacado.Text := formatfloat('0.0000', StrToFloat(edtAtacado.Text));
  BitBtn3.SetFocus;
end;

procedure TFentped.edtBarrasExit(Sender: TObject);
begin
  try
    if edtBarras.Text = '' then
    begin
      if fim = False then
      begin
        messagedlgPT('Favor inserir o C�digo de Barras.', mtError, [mbOK], 0);
//        edtBarras.SetFocus;
      end;
    end
    else
    begin
      Edit13.Text := 'UN';
      Edit19.Text := '0000';
      Edit26.Text := '000';
      Edit18.Text := '0000';
      Edit23.Text := '40,0000';
      Edit22.Text := '0,0000';
      Edit6.Text := '0000';
      Edit8.Text := '0,0000';
      Edit57.Text := '0,0000';
      Edit14.Text := '0,0000';
      Edit15.Text := '0,0000';
      Edit16.Text := '0,0000';
      Edit20.Text := '0,0000';
      Edit21.Text := '0,0000';
      Edit27.Text := '0,0000';
      Edit25.Text := '0,0000';
      Edit44.Text := '0,0000';
      Edtatacado.Text := '0,0000';

      DM1.Q16.Close;
      DM1.Q16.SQL.Clear;
      DM1.Q16.SQL.Add('select p1.id, p3.codigointerno, p1.codigobarra, p2.quantidade, p3.descricao, p3.un_medida, p4.precocusto, p4.precovenda,p4.precodolar,p3.cfop,p3.csosn,p3.cest,p4.percentual,p4.atacado from produto p1, PRODUTOEMPRESA p2, PRODUTOESERVICO p3, ');
      DM1.Q16.SQL.Add('PRODUTOESERVICOEMPRESA p4 where p1.id = p2.id and p1.id = p3.id and p1.id = p4.id and codigobarra = :d0 order by p3.descricao');
      DM1.Q16.ParamByName('d0').AsString := trim(edtBarras.Text);
      DM1.Q16.Open;

      if not DM1.Q16.IsEmpty then
      begin
        Edit4.Text := DM1.Q16.FieldByName('id').AsString;

        Edit5.Text := DM1.Q16.FieldByName('descricao').AsString;

        Edit13.Text := DM1.Q16.FieldByName('un_medida').AsString;

        Edit19.Text := DM1.Q16.FieldByName('cfop').AsString;

        Edit26.Text := DM1.Q16.FieldByName('csosn').AsString;

        Edit18.Text := DM1.Q16.FieldByName('cest').AsString;

        Edit23.Text := formatfloat('0.0000', DM1.Q16.FieldByName('percentual').AsFloat);

        Edit24.Text := formatfloat('0.0000', DM1.Q16.FieldByName('precovenda').AsFloat);

        Edit7.Text := formatfloat('0.0000', DM1.Q16.FieldByName('precodolar').AsFloat);

        edtAtacado.Text := formatfloat('0.0000', DM1.Q16.FieldByName('atacado').AsFloat);

        if not Parametro.DOLAR then
          Edit7.Text := formatfloat('0.0000', DM1.Q16.FieldByName('precocusto').AsFloat);

        if Edit6.CanFocus then
          Edit6.SetFocus;
      end
      else
      begin
        messagedlgPT('Produto n�o encontrado', mtError, [mbOK], 0);
        edtBarras.Clear;
        if edtBarras.CanFocus then edtBarras.SetFocus;
      end;
    end;
  except
    on e: exception do
      messagedlgPT('Erro ao Inserir Dados Produto' + #10#13 + 'Erro:' + e.Message, mtError, [mbOK], 0);
  end;

end;

procedure TFentped.edtBarrasKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
{  if Key = vk_escape then
  begin
    Edit4.Clear;
    Edit13.Clear;
    Edit6.Clear;
    Edit18.Clear;
    Edit19.Clear;
    Edit26.Clear;
    Edit7.Clear;
    Edit44.Clear;
    Edit57.Clear;
    Edit14.Clear;
    Edit15.Clear;
    Edit16.Clear;
    Edit20.Clear;
    Edit21.Clear;
    Edit22.Clear;
    Edit23.Clear;
    Edit27.Clear;
    Edit8.Clear;
    Edit24.Clear;
    Edit25.Clear;
    edtBarras.Clear;
    if edtBarras.Visible then
    begin
      if edtBarras.CanFocus then
        edtBarras.SetFocus;
    end
    else
    begin
      if Edit4.CanFocus then
        Edit4.SetFocus;
    end;
  end;  }
end;

procedure TFentped.Edit32Exit(Sender: TObject);
begin
  Edit32.Text := formatfloat('0.0000', StrToFloat(Edit32.Text));
  Soma_Impostos2;
end;

procedure TFentped.Edit33Exit(Sender: TObject);
begin
  Edit33.Text := formatfloat('0.0000', StrToFloat(Edit33.Text));
  Soma_Impostos2;
end;

procedure TFentped.Edit34Exit(Sender: TObject);
begin
  Edit34.Text := formatfloat('0.0000', StrToFloat(Edit34.Text));
  Soma_Impostos2;
end;

procedure TFentped.Edit35Exit(Sender: TObject);
begin
  Edit35.Text := formatfloat('0.0000', StrToFloat(Edit35.Text));
  Soma_Impostos2;
end;

procedure TFentped.Edit36Exit(Sender: TObject);
begin
  Edit36.Text := formatfloat('0.0000', StrToFloat(Edit36.Text));
  Soma_Impostos2;
end;

procedure TFentped.Edit37Exit(Sender: TObject);
begin
  Edit37.Text := formatfloat('0.0000', StrToFloat(Edit37.Text));
  Soma_Impostos2;
end;

procedure TFentped.Edit38Exit(Sender: TObject);
begin
  Edit38.Text := formatfloat('0.0000', StrToFloat(Edit38.Text));
  Soma_Impostos2;
end;

procedure TFentped.Edit39Exit(Sender: TObject);
var
  v1, v2, v3: real;
begin
  v1 := 0;
  v2 := 0;
  v3 := 0;

  v1 := StrToFloat(Edit30.Text); // VAL COMPRA
  v2 := StrToFloat(Edit39.Text); // VAL MARGEM

  v3 := ((((soma_imposto) / 100) * v2) + v1);

  Edit39.Text := formatfloat('0.0000', StrToFloat(Edit39.Text));

  Edit40.Text := formatfloat('0.0000', v3);

  //Edit43.Text := formatfloat('0.0000', v3);

  Edit41.Text := formatfloat('0.0000', soma_imposto);

  Edit43.SetFocus;
end;

procedure TFentped.Edit30Exit(Sender: TObject);
var
  v1, v2, v3: real;

begin
  v1 := 0;
  v2 := 0;
  v3 := 0;

  if (Edit30.Text = '') or (Edit30.Text = '0') or (Edit30.Text = '0,00') or (Edit30.Text = '0,000') or (Edit30.Text = '0,0000') then
  begin
    ShowMessage('Valor n�o pode ser 0 ou em branco');
    Edit30.SetFocus;
  end
  else
  begin
    v1 := StrToFloat(Edit31.Text);
    v2 := StrToFloat(Edit30.Text);
    v3 := v1 * v2;
    Edit30.Text := formatfloat('0.0000', StrToFloat(Edit30.Text));
    Edit41.Text := formatfloat('0.0000', v3);
    Edit32.SetFocus;
  end;
end;

procedure TFentped.Limpa_Valores;
begin
  Edit4.Clear;
  edtBarras.Clear;
  Edit5.Clear;
  Edit13.Clear;
  Edit6.Clear;
  Edit18.Clear;
  Edit19.Clear;
  Edit26.Clear;
  Edit7.Text := '0,0000';
  Edit14.Text := '0,0000';
  Edit15.Text := '0,0000';
  Edit16.Text := '0,0000';
  Edit17.Text := '0,0000';
  Edit20.Text := '0,0000';
  Edit21.Text := '0,0000';
  Edit22.Text := '0,0000';
  Edit23.Text := '0,0000';
  Edit27.Text := '0,0000';
  Edit8.Text := '0,0000';
  Edit24.Text := '0,0000';
  Edit25.Text := '0,0000';
  LB_ST.Caption := '0,00';
  Edit28.Clear;
  Edit29.Clear;
  Edit30.Text := '0,0000';
  Edit31.Text := '0,0000';
  Edit32.Text := '0,0000';
  Edit33.Text := '0,0000';
  Edit34.Text := '0,0000';
  Edit35.Text := '0,0000';
  Edit36.Text := '0,0000';
  Edit37.Text := '0,0000';
  Edit38.Text := '0,0000';
  Edit39.Text := '0,0000';
  Edit40.Text := '0,0000';
  Edit41.Text := '0,0000';
  Edit42.Text := '0,0000';
  Edit43.Text := '0,0000';
  Edit45.Text := '0,0000';
end;

procedure TFentped.Edit43Enter(Sender: TObject);
begin
  Edit43.Color := CLred;
end;

procedure TFentped.Edit43Exit(Sender: TObject);
begin
  Edit43.Color := clNavy;
  Edit43.Text := formatfloat('0.00', StrToFloat(Edit43.Text));
  BitBtn5.SetFocus;
end;

procedure TFentped.Edit31Exit(Sender: TObject);
begin
  Edit31.Text := formatfloat('0.00', StrToFloat(Edit31.Text));
  Edit30.SetFocus;
end;

procedure TFentped.Edit6Exit(Sender: TObject);
begin
  if limpa_ivenda = '0' then
  begin
    if (Edit6.Text = '') or (Edit6.Text = '0') or (Edit6.Text = '00') or (Edit6.Text = '000') or (Edit6.Text = '0000') then
    begin
      ShowMessage('Campo QUANTIDADE n�o pode ser vazio ou com 0');
      Edit6.Text := '1,00';
      Edit7.SetFocus;
    end
    else
    begin
      Edit6.Text := formatfloat('0.0000', StrToFloat(Edit6.Text));
      Edit7.SetFocus;
    end;
  end;
end;

procedure TFentped.btnNotaClick(Sender: TObject);
var
  pessoaid: Integer;
  Index: Integer;
begin
  pessoaid := 0;
  DM1.q1.Close;
  DM1.q1.SQL.Clear;
  DM1.q1.SQL.Text := 'select * from movimentacao where numero = :d0 and origem = ''Compra'' ';
  DM1.q1.Params[0].AsInteger := StrToInt(Edit1.Text);
  DM1.q1.Open;
  if not DM1.q1.IsEmpty then
  begin
    DateTimePicker1.Date := DM1.q1.FieldByName('datahoraemissao').AsDateTime;
    DateTimePicker2.Date := DM1.q1.FieldByName('datahoraefetivacao').AsDateTime;

    DM1.q2.Close;
    DM1.q2.SQL.Clear;
    DM1.q2.SQL.Text := 'select pessoaid from movimentacaofornecedor where id = :d0';
    DM1.q2.Params[0].AsInteger := DM1.q1.FieldByName('movimentacaofornecedorid').AsInteger;
    DM1.q2.Open;

    pessoaid := DM1.q2.FieldByName('pessoaid').AsInteger;

    DM1.q2.Close;
    DM1.q2.SQL.Clear;
    DM1.q2.SQL.Text := 'select * from pessoa where id = :d0';
    DM1.q2.Params[0].AsInteger := pessoaid;
    DM1.q2.Open;

    Edit2.Text := DM1.q2.FieldByName('id').AsString;
    Edit3.Text := DM1.q2.FieldByName('nome').AsString;

    DM1.q2.Close;
    DM1.q2.SQL.Clear;
    DM1.q2.SQL.Text := 'select MOVIMENTACAOTOTALIZACAO.TOTALICMSSUBSTITUICAO, MOVIMENTACAOTOTALIZACAO.TOTALPRODUTOS, MOVIMENTACAOTOTALIZACAO.TOTAL from movimentacaototalizacao, movimentacao where MOVIMENTACAO.MOVIMENTACAOTOTALIZACAOID = ';
    DM1.q2.SQL.Text := DM1.q2.SQL.Text + 'MOVIMENTACAOTOTALIZACAO.id and movimentacao.numero = :d0';
    DM1.q2.Params[0].AsInteger := StrToInt(Edit1.Text);
    DM1.q2.Open;
    tot_icms_sub := 0;
    tot_produtos := 0;
    totalc := 0;

    tot_icms_sub := DM1.q2.FieldByName('TOTALICMSSUBSTITUICAO').AsFloat;
    tot_produtos := DM1.q2.FieldByName('TOTALPRODUTOS').AsFloat;
    totalc := DM1.q2.FieldByName('TOTAL').AsFloat;

    Edit10.Text := formatfloat('0.0000', DM1.q2.FieldByName('total').AsFloat); // FormatFloat('0.00', totalc);

    // itecompras

    DM1.q3.Close;
    DM1.q3.SQL.Clear;
    DM1.q3.SQL.Text := 'select movimentacaoitem.item,MOVIMENTACAO.DATAHORAEMISSAO,movimentacaoitem.codigo,produtoeservico.DESCRICAO,movimentacaoitem.quantidade,movimentacaoitem.preco,PRODUTOESERVICOEMPRESA.PRECOVENDA,movimentacaoitem.UNIDADEMEDIDAID, ';
    DM1.q3.SQL.Text := DM1.q3.SQL.Text + ' (cfop.CODIGO)as cfop,movimentacaoitem.movimentacaoitemtotalizacaoid,movimentacaoitem.MOVIMENTACAOID,movimentacaoitemtotalizacao.TOTALBRUTO,movimentacaoitemtotalizacao.TOTAL from movimentacaoitem , movimentacao, ';
    DM1.q3.SQL.Text := DM1.q3.SQL.Text + ' movimentacaoitemtotalizacao, produtoeservico, CFOP, PRODUTOESERVICOEMPRESA where movimentacao.id = movimentacaoitem.MOVIMENTACAOID and movimentacaoitem.MOVIMENTACAOITEMTOTALIZACAOID = movimentacaoitemtotalizacao.';
    DM1.q3.SQL.Text := DM1.q3.SQL.Text + 'MOVIMENTACAOITEMICMSID and MOVIMENTACAOITEM.codigo = produtoeservico.id  and MOVIMENTACAOITEM.codigo = PRODUTOESERVICOEMPRESA.id and MOVIMENTACAOITEM.CFOPID = cfop.id and movimentacao.numero = :d0 order by ';
    DM1.q3.SQL.Text := DM1.q3.SQL.Text + ' movimentacaoitem.item';
    DM1.q3.Params[0].AsInteger := StrToInt(Edit1.Text);
    DM1.q3.Open;
    DM1.q3.First;
    while not DM1.q3.Eof do
    begin
      try
//        if not DM1.TRANS2.InTransaction then
//          DM1.TRANS2.StartTransaction;
//        index := DM1.StartTransaction;
        DM1.q12.Close;
        DM1.q12.SQL.Clear;
        DM1.q12.SQL.add( 'insert into itecompras (nota, emissao, fornecedor, item, codigo, barras, cfop, st, cf, saida, desconto, acrescimo, qtd, preco, total, tot_icms_sub, icms, ipi, tot_pis, tot_cofins, csosn, cest, margem, frete, preco_venda, un_medida, sinalm) values (' );
        DM1.q12.SQL.Add( ' :d0,:d1,:d2,:d3,:d4,:d5,:d6,:d7,:d8,:d9,:d10,:d11,:d12,:d13,:d14,:d15,:d16,:d17,:d18,:d19,:d20,:d21,:d22,:d23,:d24,:d25, :sinalm )' );
        DM1.q12.Params[0].AsString := Edit1.Text;
        DM1.q12.Params[1].AsDate := DateTimePicker1.Date;
        DM1.q12.Params[2].AsInteger := StrToInt(Edit2.Text);
        DM1.q12.Params[3].AsInteger := DM1.q3.FieldByName('item').AsInteger;
        DM1.q12.Params[4].AsInteger := DM1.q3.FieldByName('codigo').AsInteger;
        DM1.q12.Params[5].AsString := '';
        DM1.q12.Params[6].AsInteger := DM1.q3.FieldByName('cfop').AsInteger;
        DM1.q12.Params[7].AsString := '0000';
        DM1.q12.Params[8].AsString := FloatToStr((DM1.q3.FieldByName('preco').AsFloat / 100) * Parametro.cf);
        DM1.q12.Params[9].AsDate := DateTimePicker2.Date;
        DM1.q12.Params[10].AsFloat := 0;
        DM1.q12.Params[11].AsFloat := 0;
        DM1.q12.Params[12].AsFloat := DM1.q3.FieldByName('quantidade').AsFloat;
        DM1.q12.Params[13].AsFloat := DM1.q3.FieldByName('preco').AsFloat;
        DM1.q12.Params[14].AsFloat := DM1.q3.FieldByName('totalbruto').AsFloat;
        DM1.q12.Params[15].AsFloat := 0;
        DM1.q12.Params[16].AsFloat := 0;
        DM1.q12.Params[17].AsFloat := 0;
        DM1.q12.Params[18].AsFloat := 0;
        DM1.q12.Params[19].AsFloat := 0;
        DM1.q12.Params[20].AsString := '000';
        DM1.q12.Params[21].AsString := '0000';
        DM1.q12.Params[22].AsFloat := 35;
        DM1.q12.Params[23].AsFloat := 0;
        DM1.q12.Params[24].AsFloat := DM1.q3.FieldByName('precovenda').AsFloat;
        if DM1.q3.FieldByName('unidademedidaid').AsInteger = 1 then
          DM1.q12.Params[25].AsString := 'UN'
        else
          DM1.q12.Params[25].AsString := 'UN';
        DM1.q12.ParamByName('sinalm').AsInteger := 1;
//        DM1.q12.Transaction := DM1.GetTransaction(Index);
        DM1.q12.ExecSQL;

        DM1.q3.Next;

        if DM1.Q12.Transaction.Active then
          DM1.Q12.Transaction.Commit;

//        DM1.Commit(index);
//        DM1.TRANS2.CommitRetaining;
      except
          if DM1.Q12.Transaction.Active then
            DM1.Q12.Transaction.Rollback;

//        DM1.Rollback(index);
//        DM1.TRANS2.RollbackRetaining;
      end;
      Atualiza_Valores;
    end;
  end
  else
  begin
    ShowMessage('NOTA n�o encontrada.');
  end;
end;

procedure TFentped.Edit44Exit(Sender: TObject);
begin
  Edit44.Text := formatfloat('0.0000', StrToFloat(Edit44.Text));
  Soma_Impostos;
  // edit57.SetFocus;
end;

procedure TFentped.BitBtn7Click(Sender: TObject);
begin
  Edit46.Clear;
  Edit47.Clear;
  Edit48.Clear;
  Label60.Caption := '';
  Label65.Caption := '0,0000';
  cb1.ItemIndex := -1;
  cb2.ItemIndex := -1;
  cb3.ItemIndex := -1;
  cb4.ItemIndex := -1;
  cb5.ItemIndex := -1;
  cb6.ItemIndex := -1;
  Edit49.Text := '0,0000';
  Edit50.Text := '0,0000';
  Edit51.Text := '0,0000';
  Edit52.Text := '0,0000';
  Edit53.Text := '0,0000';
  Edit54.Text := '0,0000';
  Panel6.Visible := False;
end;

procedure TFentped.BitBtn8Click(Sender: TObject);
begin
  if Edit49.Text <> '0,00' then
  begin
    DM1.Q16.Close;
    DM1.Q16.SQL.Clear;
    DM1.Q16.SQL.Text := 'insert into despesasf (nota, emissao , id_forn, nome, valor ) values (:d0,:d1,:d2,:d3,:d4) ';
    DM1.Q16.Params[0].AsString := Edit46.Text;
    DM1.Q16.Params[1].AsDate := StrToDate(Edit48.Text);
    DM1.Q16.Params[2].AsInteger := StrToInt(Edit47.Text);
    DM1.Q16.Params[3].AsString := cb1.Text;
    DM1.Q16.Params[4].AsFloat := StrToFloat(Edit49.Text);
    DM1.Q16.ExecSQL;
  end;

  if Edit50.Text <> '0,00' then
  begin
    DM1.Q16.Close;
    DM1.Q16.SQL.Clear;
    DM1.Q16.SQL.Text := 'insert into despesasf (nota, emissao , id_forn, nome, valor ) values (:d0,:d1,:d2,:d3,:d4) ';
    DM1.Q16.Params[0].AsString := Edit46.Text;
    DM1.Q16.Params[1].AsDate := StrToDate(Edit48.Text);
    DM1.Q16.Params[2].AsInteger := StrToInt(Edit47.Text);
    DM1.Q16.Params[3].AsString := cb2.Text;
    DM1.Q16.Params[4].AsFloat := StrToFloat(Edit50.Text);
    DM1.Q16.ExecSQL;
  end;

  if Edit51.Text <> '0,00' then
  begin
    DM1.Q16.Close;
    DM1.Q16.SQL.Clear;
    DM1.Q16.SQL.Text := 'insert into despesasf (nota, emissao , id_forn, nome, valor ) values (:d0,:d1,:d2,:d3,:d4) ';
    DM1.Q16.Params[0].AsString := Edit46.Text;
    DM1.Q16.Params[1].AsDate := StrToDate(Edit48.Text);
    DM1.Q16.Params[2].AsInteger := StrToInt(Edit47.Text);
    DM1.Q16.Params[3].AsString := cb3.Text;
    DM1.Q16.Params[4].AsFloat := StrToFloat(Edit51.Text);
    DM1.Q16.ExecSQL;
  end;

  if Edit52.Text <> '0,00' then
  begin
    DM1.Q16.Close;
    DM1.Q16.SQL.Clear;
    DM1.Q16.SQL.Text := 'insert into despesasf (nota, emissao , id_forn, nome, valor ) values (:d0,:d1,:d2,:d3,:d4) ';
    DM1.Q16.Params[0].AsString := Edit46.Text;
    DM1.Q16.Params[1].AsDate := StrToDate(Edit48.Text);
    DM1.Q16.Params[2].AsInteger := StrToInt(Edit47.Text);
    DM1.Q16.Params[3].AsString := cb4.Text;
    DM1.Q16.Params[4].AsFloat := StrToFloat(Edit52.Text);
    DM1.Q16.ExecSQL;
  end;

  if Edit53.Text <> '0,00' then
  begin
    DM1.Q16.Close;
    DM1.Q16.SQL.Clear;
    DM1.Q16.SQL.Text := 'insert into despesasf (nota, emissao , id_forn, nome, valor ) values (:d0,:d1,:d2,:d3,:d4) ';
    DM1.Q16.Params[0].AsString := Edit46.Text;
    DM1.Q16.Params[1].AsDate := StrToDate(Edit48.Text);
    DM1.Q16.Params[2].AsInteger := StrToInt(Edit47.Text);
    DM1.Q16.Params[3].AsString := cb5.Text;
    DM1.Q16.Params[4].AsFloat := StrToFloat(Edit53.Text);
    DM1.Q16.ExecSQL;
  end;

  if Edit54.Text <> '0,00' then
  begin
    DM1.Q16.Close;
    DM1.Q16.SQL.Clear;
    DM1.Q16.SQL.Text := 'insert into despesasf (nota, emissao , id_forn, nome, valor ) values (:d0,:d1,:d2,:d3,:d4) ';
    DM1.Q16.Params[0].AsString := Edit46.Text;
    DM1.Q16.Params[1].AsDate := StrToDate(Edit48.Text);
    DM1.Q16.Params[2].AsInteger := StrToInt(Edit47.Text);
    DM1.Q16.Params[3].AsString := cb6.Text;
    DM1.Q16.Params[4].AsFloat := StrToFloat(Edit54.Text);
    DM1.Q16.ExecSQL;
  end;

  Panel6.Visible := False;

  if ComboBox1.ItemIndex = 0 then
  begin
    pgto := '0';
  end
  else
  begin
    if ComboBox1.ItemIndex = 1 then
    begin
      pgto := '1';
    end
    else
    begin
      if ComboBox1.ItemIndex = 2 then
      begin
        pgto := '2';
      end
    end;
  end;
  numero := Edit1.Text;
  SalvarRascunho;  // nota em aberto: efetivar depois
end;

procedure TFentped.Calculo_Despesa;
begin
  Label65.Caption := FloatToStr(StrToFloat(Edit49.Text) + StrToFloat(Edit50.Text) + StrToFloat(Edit51.Text) + StrToFloat(Edit52.Text) + StrToFloat(Edit53.Text) + StrToFloat(Edit54.Text));

  Label65.Caption := formatfloat('0.0000', StrToFloat(Label65.Caption));
end;

procedure TFentped.ckBarrasClick(Sender: TObject);
begin
  if ckBarras.Checked then
  begin
    edtBarras.Visible := true;
    Edit4.Visible := False;
    BitBtn2.Visible := False;
    edtBarras.Clear;
    Edit4.Clear;
    if edtBarras.CanFocus then
      edtBarras.SetFocus;
  end
  else
  begin
    edtBarras.Visible := False;
    Edit4.Visible := true;
    BitBtn2.Visible := true;
    edtBarras.Clear;
    Edit4.Clear;
    if Edit4.CanFocus then
      Edit4.SetFocus;
  end;
end;

procedure TFentped.Edit49Exit(Sender: TObject);
begin
  Edit49.Text := formatfloat('0.0000', StrToFloat(Edit49.Text));
  Calculo_Despesa;
end;

procedure TFentped.Edit50Exit(Sender: TObject);
begin
  Edit50.Text := formatfloat('0.0000', StrToFloat(Edit50.Text));
  Calculo_Despesa;
end;

procedure TFentped.Edit51Exit(Sender: TObject);
begin
  Edit51.Text := formatfloat('0.0000', StrToFloat(Edit51.Text));
  Calculo_Despesa;
end;

procedure TFentped.Edit52Exit(Sender: TObject);
begin
  Edit52.Text := formatfloat('0.0000', StrToFloat(Edit52.Text));
  Calculo_Despesa;
end;

procedure TFentped.Edit53Exit(Sender: TObject);
begin
  Edit53.Text := formatfloat('0.0000', StrToFloat(Edit53.Text));
  Calculo_Despesa;
end;

procedure TFentped.Edit54Exit(Sender: TObject);
begin
  Edit54.Text := formatfloat('0.0000', StrToFloat(Edit54.Text));
  Calculo_Despesa;
  BitBtn8.SetFocus;
end;

procedure TFentped.Imprimir;
begin
  try
    ppLabel3.Caption := Edit1.Text;
  except
  end;

  try
    ppLabel5.Caption := DateToStr(DateTimePicker1.Date);
  except
  end;

  try
    ppLabel7.Caption := Edit12.Text;
  except
  end;

  try
    ppLabel9.Caption := Edit2.Text + ' ' + Edit3.Text;
  except
  end;

  try
    ppLabel11.Caption := ComboBox1.Text;
  except
  end;

  // adiantamento
  if not cb1.ItemIndex = -1 then
  begin
    ppLabel22.Caption := cb1.Text;
    ppLabel28.Caption := 'R$ ' + Edit49.Text;
  end
  else
  begin
    ppLabel22.Caption := '';
    ppLabel28.Caption := '';
  end;

  // comissao
  if cb2.ItemIndex = -1 then
  begin
    ppLabel23.Caption := '';
    ppLabel29.Caption := '';
  end
  else
  begin
    ppLabel23.Caption := cb2.Text;
    ppLabel29.Caption := 'R$ ' + Edit50.Text;
  end;

  // DESCARGA
  if cb3.ItemIndex = -1 then
  begin
    ppLabel24.Caption := '';
    ppLabel30.Caption := '';
  end
  else
  begin
    ppLabel24.Caption := cb3.Text;
    ppLabel30.Caption := 'R$ ' + Edit51.Text;
  end;

  // DIFEREN�A
  if cb4.ItemIndex = -1 then
  begin
    ppLabel25.Caption := '';
    ppLabel31.Caption := '';
  end
  else
  begin
    ppLabel25.Caption := cb4.Text;
    ppLabel31.Caption := 'R$ ' + Edit52.Text;
  end;

  // FRETE
  if cb5.ItemIndex = -1 then
  begin
    ppLabel26.Caption := '';
    ppLabel32.Caption := '';
  end
  else
  begin
    ppLabel26.Caption := cb5.Text;
    ppLabel32.Caption := 'R$ ' + Edit53.Text;
  end;

  // OUTRAS DESPESAS
  if cb6.ItemIndex = -1 then
  begin
    ppLabel27.Caption := '';
    ppLabel33.Caption := '';
  end
  else
  begin
    ppLabel27.Caption := cb6.Text;
    ppLabel33.Caption := 'R$ ' + Edit54.Text;
  end;

  try
    ppLabel34.Caption := Label65.Caption;
  except
    ppLabel34.Caption := 'R$ 0,0000';
  end;

  ppReport1.PrintReport;
end;

procedure TFentped.Imprimir1;
var
  PDF, PASTA: string;
  data: string[10];
begin
  if fimp = nil then
    fimp := TFimp.create(Application);

  try
    fimp.rllabel239.Caption := Edit1.Text;
  except
    fimp.rllabel239.Caption := '';
  end;

  try
    fimp.rllabel249.Caption := DateToStr(DateTimePicker1.Date);
  except
    fimp.rllabel249.Caption := '';
  end;

  try
    fimp.rllabel251.Caption := Edit12.Text;
  except
    fimp.rllabel251.Caption := '';
  end;

  try
    fimp.rllabel253.Caption := Edit3.Text;
  except
    fimp.rllabel253.Caption := '';
  end;

  /// //gerar pdf////////////          // romildo

  data := DateToStr(now);

  data := copy(data, 1, 2) + copy(data, 4, 2) + copy(data, 7, 4);

  PASTA := 'C:\DIGISAT\SUITEG5\PEDIDOS\PDF\' + data;

  if not DirectoryExists(PASTA) then
    ForceDirectories(PASTA);

  PDF := PASTA + '\' + Label1.Caption + '.PDF';

  fimp.RLReport2.SaveToFile(PDF);

  fimp.RLReport2.Prepare;

  fimp.RLPDFFilter1.FilterPages(fimp.RLReport2.Pages);

  fimp.release;
  fimp := nil;
end;

procedure TFentped.Edit55Exit(Sender: TObject);
begin
  Edit55.Text := formatfloat('0.0000', StrToFloat(Edit55.Text));

  Atualiza_Valores;
end;

procedure TFentped.Edit57Exit(Sender: TObject);
begin
  Edit57.Text := formatfloat('0.0000', StrToFloat(Edit57.Text));
  Soma_Impostos;
  // edit14.SetFocus;
end;

procedure TFentped.Soma_Descontos;
begin
  try
    soma_desconto := 0;

    qryConsulta.Close;
    qryConsulta.SQL.Clear;
    qryConsulta.SQL.Text := 'select sum(desconto)as desconto from itecompras where nota = :d0 and cancelado = 0 and emissao = :emissao and fornecedor = :fornecedor';
    qryConsulta.ParamByName('d0').AsString := Edit1.Text;
    qryConsulta.ParamByName('fornecedor').AsInteger := StrToInt(edit2.Text);
    qryconsulta.ParamByName('emissao').AsDate := DateTimePicker1.Date;
    qryConsulta.Open;

    if (not qryConsulta.IsEmpty) then
      soma_desconto := qryConsulta.FieldByName('desconto').AsFloat;

    Edit56.Text := formatfloat('0.0000', soma_desconto);

  except
    on e: exception do
      messagedlgPT('Erro ao somar o desconto' + #10#13 + 'Erro: ' + e.Message, mtError, [mbOK], 0);
  end;
end;

procedure TFentped.b5Click(Sender: TObject);
var
  nSinalm: Integer;
begin
  fconent := Tfconent.create(Application);
  try
    Fconent.sit := '1';
    fconent.showmodal;
  except
    FreeAndNil(fconent);
  end;

  Soma_Totais;

  Atualiza_Valores;

  DBGrid1.Enabled := False;

  DM1.SetTransactions;

  // Verifica se a nota carregada possui itens ainda nao efetivados (SINALM=0)
  // Se sim, habilita o botao EFETIVAR NOTA
  nSinalm := 0;
  if (Trim(Edit1.Text) <> '') and (StrToIntDef(Edit2.Text, 0) > 0) then
  begin
    try
      qryConsulta.Close;
      qryConsulta.SQL.Clear;
      qryConsulta.SQL.Text :=
        'SELECT COUNT(*) AS QTD FROM ITECOMPRAS ' +
        'WHERE NOTA=:nota AND FORNECEDOR=:forn AND CANCELADO=0 AND SINALM=0';
      qryConsulta.ParamByName('nota').AsString := Edit1.Text;
      qryConsulta.ParamByName('forn').AsInteger := StrToIntDef(Edit2.Text, 0);
      qryConsulta.Open;
      nSinalm := qryConsulta.FieldByName('QTD').AsInteger;
      qryConsulta.Close;
    except
      nSinalm := 0;
    end;
  end;
  btnEfetivar.Enabled := nSinalm > 0;
end;

procedure TFentped.Soma_Fretes;
begin
  try
    soma_frete := 0;

    qryConsulta.Close;
    qryConsulta.SQL.Clear;
    qryConsulta.SQL.Text := 'select sum(frete)as frete from itecompras where nota = :d0 and cancelado = 0 and fornecedor =:fornecedor and emissao = :emissao';
    qryConsulta.Params[0].AsString := Edit1.Text;
    qryConsulta.ParamByName('fornecedor').AsInteger := StrToInt(edit2.Text);
    qryconsulta.ParamByName('emissao').AsDate := DateTimePicker1.Date;
    qryConsulta.Open;

    if not qryConsulta.IsEmpty then
      soma_frete := qryConsulta.FieldByName('frete').AsFloat;

    Edit11.Text := formatfloat('0.00', soma_frete);
  except
    on e: exception do
      messagedlgPT('Erro no M�todo de Soma de FRETES' + #10#13 + 'Erro: ' + e.Message, mtError, [mbOK], 0);
  end;
end;

procedure TFentped.Soma_Totais;
begin
  try
    soma_total := 0;

    qryConsulta.Close;
    qryConsulta.SQL.Clear;
    if edit2.Text <> '' then
      begin
        qryConsulta.SQL.Text := 'select sum(total)as total from itecompras where nota = :nota and cancelado = 0 and fornecedor = :fornecedor and emissao = :emissao';
        qryConsulta.ParamByName('fornecedor').AsInteger := StrToInt(edit2.Text);
        qryconsulta.ParamByName('emissao').AsDate := DateTimePicker1.Date;
      end
      else
      begin
        qryConsulta.SQL.Text := 'select sum(total)as total from itecompras where nota = :nota and cancelado = 0 ';
      end;

    if Fnumero_nota = 0 then
    qryConsulta.ParamByName('nota').AsString := AjustaStr_zero_esq(Edit1.Text, 9)
    else
    qryConsulta.ParamByName('nota').AsString := IntToStr(fnumero_nota);
    qryConsulta.Open;

    if not qryConsulta.IsEmpty then
      soma_total := qryConsulta.FieldByName('total').AsFloat;

    Edit10.Text := formatfloat('0.00', soma_total);
  except
    on e: exception do
      messagedlgPT('Erro no M�todo de Soma de TOTAIS ' + #10#13 + 'Erro: ' + e.Message, mtError, [mbOK], 0);
  end
end;

procedure TFentped.btnCarClick(Sender: TObject);
begin
  if fbuscar = nil then
    fbuscar := Tfbuscar.create(Application);
  fbuscar.sit := '2';
  fbuscar.showmodal;
  fbuscar.release;
  fbuscar := nil;
  Fentped.SetFocus;

  Lanca_Produto_Carro;
end;

procedure TFentped.btnImportaClick(Sender: TObject);
var
index : Integer;
valor : Real;
begin
  importaXML := 1;
//  xml_novo := false;

  if frmImportarXML = nil then
    frmImportarXML := TfrmImportarXML.create(Application);
  try
    frmImportarXML.showmodal;
  finally
    FreeAndNil(frmImportarXML);

    qrynota.Close;
    qrynota.SQL.Clear;
    qrynota.SQL.Add('select * from compras where nota = :nota and cancelado = 0 and fornecedor = :fornecedor and emissao = :emissao ');
    qrynota.ParamByName('nota').AsString := IntToStr(Fnumero_nota);
    qrynota.ParamByName('fornecedor').AsInteger := StrToInt(edit2.Text);
    qrynota.ParamByName('emissao').AsDate := DateTimePicker1.Date;
    qrynota.Open;

    QryFornecedor.Close;
    qryfornecedor.SQL.Clear;
    QryFornecedor.SQL.Add('select id, nome from fornecedor where id = :id ');
    qryfornecedor.ParamByName('id').AsInteger := StrToInt(edit2.Text); //qrynota.FieldByName('fornecedor').AsInteger;
    QryFornecedor.Open;

    edit1.text := qrynota.FieldByName('nota').AsString;
    DateTimePicker1.Date := qrynota.FieldByName('emissao').AsDateTime;
    DateTimePicker2.Date := qrynota.FieldByName('emissao').Asdatetime;
    Edit12.Text := qrynota.FieldByName('cfops').AsString;
    edit11.Text := formatfloat('0.00', qrynota.FieldByName('tot_frete').AsFloat);
    Label21.Caption := 'Frete R$: '+formatfloat('0.00', qrynota.FieldByName('tot_frete').AsFloat);
    Edit2.Text := QryFornecedor.FieldByName('id').AsString;
    Edit3.Text := QryFornecedor.FieldByName('nome').AsString;
    edit9.Text := FormatFloat('0.00', qrynota.FieldByName('tot_dolar').AsFloat);
    edit55.Text := FormatFloat('0.00', qrynota.FieldByName('pis_valor_bc').AsFloat);
    edit56.Text := FormatFloat('0.00', qrynota.FieldByName('desconto').AsFloat);
    edit10.Text := FormatFloat('0.00', qrynota.FieldByName('total').AsFloat);
    Memo1.Text := qrynota.FieldByName('obs').AsString;
    label2.caption:='Valor Total R$:'+ FormatFloat('0.00', qrynota.FieldByName('total').AsFloat + StrToFloat(Edit55.Text));
    if qrynota.FieldByName('comercializacao').AsInteger = 0 then
    ComboBox1.ItemIndex :=0 else ComboBox1.ItemIndex :=1;
    cbtipo.ItemIndex := 0;

    qryproduto.Close;
    qryproduto.SQL.Clear;
    qryproduto.SQL.Add('select * from itecompras where nota = :nota and fornecedor = :fornecedor and cancelado = 0 and emissao = :data');
    qryproduto.ParamByName('nota').AsString := IntToStr(Fnumero_nota);
    qryproduto.ParamByName('fornecedor').AsInteger := qryNota.FieldByName('fornecedor').Asinteger;
    qryproduto.ParamByName('data').AsDate := DateTimePicker1.Date;  //qryNota.FieldByName('emissao').AsDateTime;
    qryproduto.Open;
    if qryproduto.IsEmpty then
      begin
//        index := DM1.StartTransaction;
        try
        qryproduto.Close;
        qryproduto.sql.Clear;
        qryproduto.SQL.Add('select * from cabite where nronota = :nota');
        qryproduto.ParamByName('nota').AsInteger := Fnumero_nota;
        qryproduto.Open;
        qryproduto.First;
        while not qryproduto.eof do
          begin
            xml_novo := true;

            valor := 0;

            qrycodigo.close;
            qrycodigo.SQL.Clear;
            qrycodigo.SQL.Add('select id,descricao from produtoeservico where descricao = :descricao ');
            qrycodigo.ParamByName('descricao').AsString := qryproduto.FieldByName('descricao').AsString;
            qrycodigo.Open;

            qryIteCompra_IMP.Close;
            qryIteCompra_IMP.SQL.Clear;
            qryIteCompra_IMP.SQL.Add( ' insert into itecompras (nota, emissao, fornecedor, item, codigo, barras, cfop, st, cf, saida, desconto, acrescimo, qtd, preco, total, tot_icms_sub, icms, ipi, tot_pis, tot_cofins, csosn, cest, margem, frete, preco_venda, un_medida,' );
            qryIteCompra_IMP.SQL.Add( '                         OUTRAS_DESP_ACRE,codcar,ATACADO,nfe, sinalm,cancelado ) ');
            qryIteCompra_IMP.SQL.Add( ' values ' );
            qryIteCompra_IMP.SQL.Add( ' (:nota, :emissao, :fornecedor, :item, :codigo, :barras, :cfop, :st, :cf, :saida, :desconto, :acrescimo, :qtd, :preco, :total, :tot_icms_sub, :icms, :ipi, :tot_pis, :tot_cofins, :csosn, :cest, :margem, :frete, :preco_venda,  ');
            qryIteCompra_IMP.SQL.Add( '                        :un_medida,:OUTRAS_DESP_ACRE,:codcar,:ATACADO, :nfe, :sinalm, :cancelado ) ');
            qryIteCompra_IMP.ParamByName('nota').AsString := inttostr(Fnumero_nota);
            qryIteCompra_IMP.ParamByName('emissao').AsDate := DateTimePicker1.Date;
            qryIteCompra_IMP.ParamByName('fornecedor').AsInteger := qrynota.FieldByName('fornecedor').AsInteger;
            qryIteCompra_IMP.ParamByName('item').AsInteger := qryproduto.FieldByName('item').AsInteger;

            if Parametro.USAR_IDPRO_IMPORTA then
            qryIteCompra_IMP.ParamByName('codigo').AsInteger := qryproduto.FieldByName('IDPRO').AsInteger else
            qryIteCompra_IMP.ParamByName('codigo').AsInteger := qryproduto.FieldByName('codprod').AsInteger;

            //qryIteCompra_IMP.ParamByName('codigo').AsInteger := qrycodigo.FieldByName('id').AsInteger;

            if qryproduto.FieldByName('barras').AsString = qryproduto.FieldByName('barras1').AsString then
            qryIteCompra_IMP.ParamByName('barras').AsString := qryproduto.FieldByName('barras').AsString else
            qryIteCompra_IMP.ParamByName('barras').AsString := qryproduto.FieldByName('barras1').AsString;

            qryIteCompra_IMP.ParamByName('cfop').AsString := qryproduto.FieldByName('cfop').AsString;
            qryIteCompra_IMP.ParamByName('st').AsString := '0000';
            qryIteCompra_IMP.ParamByName('cf').AsString := '';
            qryIteCompra_IMP.ParamByName('saida').AsDate := DateTimePicker2.Date;
            qryIteCompra_IMP.ParamByName('desconto').AsFloat := qryproduto.FieldByName('desconto').Asfloat;
            qryIteCompra_IMP.ParamByName('acrescimo').AsFloat := 0;

            if not Parametro.USAR_IDPRO_IMPORTA then
            begin
              qryvalor.Close;
              qryvalor.SQL.Clear;
              qryvalor.SQL.Add('select precocusto, precovenda, atacado from produtoeservicoempresa where id = :codigo');
              qryvalor.ParamByName('codigo').AsInteger := qryproduto.FieldByName('CODPROD').AsInteger;
              qryvalor.Open;
            end
            else
            begin
              qryvalor.Close;
              qryvalor.SQL.Clear;
              qryvalor.SQL.Add('select precocusto, precovenda, atacado from produtoeservicoempresa where id = :codigo');
              qryvalor.ParamByName('codigo').AsInteger := qryproduto.FieldByName('idpro').AsInteger;
              //qryvalor.ParamByName('codigo').AsInteger := qryproduto.FieldByName('codprod').AsInteger;//qryproduto.FieldByName('codigo').AsInteger;
              qryvalor.Open;
            end;

            if qryproduto.FieldByName('quantidade').asfloat = qryproduto.FieldByName('qtrib').asfloat then
            begin
              qryIteCompra_IMP.ParamByName('qtd').AsFloat := qryproduto.FieldByName('quantidade').Asfloat;
              qryIteCompra_IMP.ParamByName('preco').AsFloat := qryproduto.FieldByName('valuni').Asfloat;
              qryIteCompra_IMP.ParamByName('total').AsFloat := qryproduto.FieldByName('totalitem').Asfloat;
              if parametro.IMPORTA_XML_SEMVALOR then
                qryIteCompra_IMP.ParamByName('preco_venda').AsFloat := ( ( ( (qryproduto.FieldByName('valuni').Asfloat / 100 ) * parametro.PERCENTUAL_PRECO_VENDA) + qryproduto.FieldByName('valuni').Asfloat)) else
                qryIteCompra_IMP.ParamByName('preco_venda').AsFloat := qryvalor.FieldByName('precovenda').AsFloat;
            end
            else
            begin
              qryIteCompra_IMP.ParamByName('qtd').AsFloat := qryproduto.FieldByName('qtrib').Asfloat;
              qryIteCompra_IMP.ParamByName('preco').AsFloat := ( ( qryproduto.FieldByName('valuni').Asfloat / qryproduto.FieldByName('qtrib').Asfloat) * qryproduto.FieldByName('quantidade').Asfloat);
              qryIteCompra_IMP.ParamByName('total').AsFloat := qryproduto.FieldByName('totalitem').Asfloat;
              if parametro.IMPORTA_XML_SEMVALOR then
                qryIteCompra_IMP.ParamByName('preco_venda').AsFloat := ( ( ( ( ( ( qryproduto.FieldByName('valuni').Asfloat / qryproduto.FieldByName('qtrib').Asfloat) / 100 ) * parametro.PERCENTUAL_PRECO_VENDA) + ( qryproduto.FieldByName('valuni').Asfloat / qryproduto.FieldByName('qtrib').Asfloat))) * qryproduto.FieldByName('quantidade').Asfloat) else
                qryIteCompra_IMP.ParamByName('preco_venda').AsFloat := qryvalor.FieldByName('precovenda').AsFloat;
            end;

            qryIteCompra_IMP.ParamByName('tot_icms_sub').AsFloat := qryproduto.FieldByName('ICMSST_VAL').Asfloat;  //StrToFloatdef(Edit15.Text, 0);
            qryIteCompra_IMP.ParamByName('icms').AsFloat := StrToFloatdef(Edit14.Text, 0);
            qryIteCompra_IMP.ParamByName('ipi').AsFloat := StrToFloatdef(Edit20.Text, 0);
            qryIteCompra_IMP.ParamByName('tot_pis').AsFloat := StrToFloatdef(Edit16.Text, 0);
            qryIteCompra_IMP.ParamByName('tot_cofins').AsFloat := StrToFloatdef(Edit17.Text, 0);
            qryIteCompra_IMP.ParamByName('csosn').AsString := qryproduto.FieldByName('icms_csosn').AsString;;
            qryIteCompra_IMP.ParamByName('cest').AsString := '0000000';
            qryIteCompra_IMP.ParamByName('margem').AsFloat := Parametro.PERCENTUAL_PRECO_VENDA;
            qryIteCompra_IMP.ParamByName('frete').AsFloat := 0;
            qryIteCompra_IMP.ParamByName('un_medida').AsString := qryproduto.FieldByName('unidade').AsString;
            qryIteCompra_IMP.ParamByName('OUTRAS_DESP_ACRE').AsFloat := 0;
            qryIteCompra_IMP.ParamByName('codcar').AsInteger := 0;
            qryIteCompra_IMP.ParamByName('atacado').AsFloat := 0;   ///aqui
            qryIteCompra_IMP.ParamByName('nfe').AsInteger := 1;

//            if parametro.IMPORTAR_COM_ESTOQUE then           //alterado em 24/07/2023
//            qryIteCompra_IMP.ParamByName('sinalm').AsInteger := 1 else
            qryIteCompra_IMP.ParamByName('sinalm').AsInteger := 0;

            qryIteCompra_IMP.ParamByName('cancelado').AsInteger := 0;
//            qryIteCompra_IMP.Transaction := DM1.DATA2.Transactions[index];
            qryIteCompra_IMP.ExecSQL;

            qryproduto.Next;
          end;
//          DM1.Commit(index);
          if qryIteCompras.Transaction.Active then
            qryIteCompras.Transaction.Commit;
        except
//          DM1.Rollback(index);
          if qryIteCompras.Transaction.Active then
            qryIteCompras.Transaction.Rollback;
          messagedlgPT('Erro ao gerar produtos na Importa��o do XML!',TMsgDlgType.mtError,[mbOk],0);
        end;
      end
      else
      begin
        xml_novo := false;
      end;
  Soma_Totais;

  Atualiza_Valores;

  DBGrid1.Enabled := true;

  novo_xml;
  end;
end;

procedure TFentped.btnImprimirClick(Sender: TObject);
begin
  If  messagedlgPT('DESEJA GERAR A IMPRESS�O EM FOLHA A4?',mtConfirmation,[mbyes,mbno],0)=mryes
  then
  Imprimir ELSE
  Imprimir_40_New;
end;

procedure TFentped.Lanca_Produto_Carro;
var
  Index: Integer;
begin
  index := DM1.StartTransaction;
  try
    item := 1;

    qryConsulta.Close;
    qryConsulta.SQL.Clear;
    qryConsulta.SQL.Text := 'select p1.id, p3.codigointerno, p1.codigobarra, p2.quantidade, p3.descricao, p3.un_medida, p4.precocusto, p4.precovenda,p4.precodolar,p3.cfop,p3.csosn,p3.cest,p4.percentual from produto p1, PRODUTOEMPRESA p2, PRODUTOESERVICO p3, ';
    qryConsulta.SQL.Text := qryConsulta.SQL.Text + 'PRODUTOESERVICOEMPRESA p4 where p1.id = p2.id and p1.id = p3.id and p1.id = p4.id and p1.id = :id order by p3.id';
    qryConsulta.ParamByName('id').AsInteger := StrToInt(Edit4.Text);
    qryConsulta.Open;
    qryConsulta.First;
    while not qryConsulta.Eof do
    begin
      qryIteCompras.Close;
      qryIteCompras.SQL.Clear;
      qryIteCompras.SQL.Add( ' insert into itecompras (nota, emissao, fornecedor, item, codigo, barras, cfop, st, cf, saida, desconto, acrescimo, qtd, preco, total, tot_icms_sub, icms, ipi, tot_pis, tot_cofins, csosn, cest, margem, frete, preco_venda, un_medida, ' );
      qryIteCompras.SQL.Add( ' OUTRAS_DESP_ACRE, sinalm,cancelado) values (:d0,:d1,:d2,:d3,:d4,:d5,:d6,:d7,:d8,:d9,:d10,:d11,:d12,:d13,:d14,:d15,:d16,:d17,:d18,:d19,:d20,:d21,:d22,:d23,:d24,:d25,:D26,:sinalm,:cancelado ) ');
      qryIteCompras.Params[0].AsString := Edit1.Text;
      qryIteCompras.Params[1].AsDate := DateTimePicker1.Date;
      qryIteCompras.Params[2].AsInteger := StrToInt(Edit2.Text);
      qryIteCompras.Params[3].AsInteger := item;
      qryIteCompras.Params[4].AsInteger := qryConsulta.FieldByName('id').AsInteger; // StrToInt(edit4.Text);
      qryIteCompras.Params[5].AsString := copy(qryConsulta.FieldByName('codigobarra').AsString, 1, 14);
      qryIteCompras.Params[6].AsString := Edit12.Text;
      qryIteCompras.Params[7].AsString := '0000';
      qryIteCompras.Params[8].AsString := Edit22.Text;
      qryIteCompras.Params[9].AsDate := DateTimePicker2.Date;
      qryIteCompras.Params[10].AsFloat := StrToFloat(Edit57.Text);
      qryIteCompras.Params[11].AsFloat := 0;
      qryIteCompras.Params[12].AsFloat := 1; // StrToFloat(edit6.Text);
      qryIteCompras.Params[13].AsFloat := qryConsulta.FieldByName('precocusto').AsFloat; // StrToFloat(edit7.Text);
      qryIteCompras.Params[14].AsFloat := qryConsulta.FieldByName('precocusto').AsFloat; // StrToFloat(edit8.Text);
      qryIteCompras.Params[15].AsFloat := 0; // StrToFloat(edit15.Text);
      qryIteCompras.Params[16].AsFloat := 0; // StrToFloat(edit14.Text);
      qryIteCompras.Params[17].AsFloat := 0; // StrToFloat(edit20.Text);
      qryIteCompras.Params[18].AsFloat := 0; // StrToFloat(edit16.Text);
      qryIteCompras.Params[19].AsFloat := 0; // StrToFloat(edit17.Text);
      qryIteCompras.Params[20].AsString := '0500';
      qryIteCompras.Params[21].AsString := '25.001.00';
      qryIteCompras.Params[22].AsFloat := 0; // StrToFloat(edit23.Text);
      qryIteCompras.Params[23].AsFloat := 0; // StrToFloat(edit21.Text);
      qryIteCompras.Params[24].AsFloat := qryConsulta.FieldByName('precovenda').AsFloat; // StrToFloat(edit25.Text);   // preco venda
      qryIteCompras.Params[25].AsString := 'UN'; // edit13.Text;
      qryIteCompras.Params[26].AsFloat := 0;
      qryIteCompras.ParamByName('sinalm').AsInteger := 1;
      qryIteCompras.ParamByName('cancelado').AsInteger := 0;
//      qryIteCompras.Transaction := DM1.GetTransaction(index);
      qryIteCompras.ExecSQL;

      item := item + 1;

      qryConsulta.Next;

    end;
//    DM1.Commit(index);
    if qryIteCompras.Transaction.Active then
      qryIteCompras.Transaction.Commit;

    Soma_Descontos;

    Soma_Fretes;

    Soma_Totais;

    Atualiza_Valores;

    Edit4.SetFocus;
  except
    on e: exception do
    begin
//      DM1.Rollback(index);
      if qryIteCompras.Transaction.Active then
        qryIteCompras.Transaction.Rollback;

      messagedlgPT('Erro ao Lan�ar Produto Carro' + #10#13 + 'Erro: ' + e.Message, mtError, [mbOK], 0);
    end;
  end;
end;

procedure TFentped.IncluirLote1Click(Sender: TObject);
begin
  if fcadlote = nil then
    fcadlote := TFcadlote.create(Application);

  fcadlote.sit := '1';

  fcadlote.showmodal;

  { fcadlote.edit1.Text := dm1.Q18.FieldByName('codigo');
    fcadlote.edit2.Text := dm1.q18.FieldByName('descricao');

    fcadlote.edit3.Text := edit58.Text;
    fcadlote.edit4.Text := edit59.Text;
    fcadlote.edit5.Text := edit60.Text;
    fcadlote.edit6.Text := edit61.Text;

    fcadlote.MaskEdit1.Text := DateToStr(now);
    fcadlote.Edit7.Clear;

    fcadlote.Edit7.SetFocus;

    fcadlote.busca_lotes; }

  fcadlote.release;
  fcadlote := nil;
  Fentped.SetFocus;
end;

procedure TFentped.BitBtn12Click(Sender: TObject);
begin
  if ComboBox2.Text = 'R$' then
  begin
    desconto := StrToFloat(MaskEdit23.Text);
  end
  else
  begin
    desconto := StrToFloat(MaskEdit25.Text) - StrToFloat(MaskEdit26.Text);
  end;

  try
    Edit56.Text := formatfloat('0.0000', desconto);
  except
    Edit56.Text := '0,0000';
  end;

  Salva_Temp_Desconto;

  Atualiza_Vendas;

  Panel8.Visible := False;
end;

procedure TFentped.Salva_Temp_Desconto;
var
  Index: Integer;
  v1: real;
  v2: real;
  v3: real;
  v4: real;
begin
  v1 := 0;
  v2 := 0;
  v3 := 0;
  v4 := 0;
//  index := DM1.StartTransaction;
  try

    v2 := StrToFloat(MaskEdit25.Text);

    v3 := StrToFloat(MaskEdit26.Text);

    v4 := v2 - v3;

    qryConsulta.Close;
    qryConsulta.SQL.Clear;
    qryConsulta.SQL.Text := 'select count(qtd)as qtd from itecompras where nota = :d0 and cancelado = 0 and emissao = :emissao and fornecedor = :fornecedor';
    qryConsulta.ParamByName('d0').AsString := AjustaStr_zero_esq(Edit1.Text, 9);
    qryConsulta.ParamByName('fornecedor').AsInteger := StrToInt(edit2.Text);
    qryconsulta.ParamByName('emissao').AsDate := DateTimePicker1.Date;
    qryConsulta.Open;

    if desconto > 0 then
      v1 := desconto / qryConsulta.FieldByName('qtd').AsFloat;

    qryConsulta.Close;
    qryConsulta.SQL.Clear;
    qryConsulta.SQL.Text := 'select * from itecompras where nota = :d0 and cancelado = 0 and emissao =:emissao and fornecedor = :fornecedor';
    qryConsulta.ParamByName('d0').AsString := AjustaStr_zero_esq(Edit1.Text, 9);
    qryConsulta.ParamByName('fornecedor').AsInteger := StrToInt(edit2.Text);
    qryconsulta.ParamByName('emissao').AsDate := DateTimePicker1.Date;
    qryConsulta.Open;

    qryConsulta.First;
    while not qryConsulta.Eof do
    begin
      qryIteCompras.Close;
      qryIteCompras.SQL.Clear;
      qryIteCompras.SQL.Text := 'update itecompras set desconto = :d0, total = :d1 where item = :d2 and nota = :d3 and fornecedor =:fornecedor and emissao =:emissao';
      if ComboBox2.Text = 'R$' then
      begin
        qryIteCompras.Params[0].AsFloat := v1;
        qryIteCompras.Params[1].AsFloat := qryConsulta.FieldByName('total').AsFloat - v1;
      end
      else
      begin
        qryIteCompras.Params[0].AsFloat := v1; // v4;
        qryIteCompras.Params[1].AsFloat := qryConsulta.FieldByName('total').AsFloat - v1; // v3;//dm1.Q11.FieldByName('total')-v4;
      end;
      qryIteCompras.Params[2].AsInteger := qryConsulta.FieldByName('item').AsInteger;

      qryIteCompras.Params[3].AsString := qryConsulta.FieldByName('nota').AsString;
      qryIteCompras.ParamByName('fornecedor').AsInteger := StrToInt(edit2.Text);
      qryIteCompras.ParamByName('emissao').AsDate := DateTimePicker1.Date;
//      qryIteCompras.Transaction := DM1.GetTransaction(index);
      qryIteCompras.ExecSQL;

      qryConsulta.Next;
    end;

    if qryIteCompras.Transaction.Active then
      qryIteCompras.Transaction.Commit;

  except
    on e: exception do
    begin
    if qryIteCompras.Transaction.Active then
      qryIteCompras.Transaction.Rollback;

      messagedlgPT('Erro ao Salvar Temp_Desconto' + #10#13 + 'Erro: ' + e.Message, mtError, [mbOK], 0);
    end;
  end;
end;

procedure TFentped.Atualiza_Vendas;
var
  Mask: string;
  MaskFormat: string;
begin
  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Text := 'select sum(qtd)as qtd, sum(total)as total, sum(desconto)as desconto from itecompras where nota = :d0 and cancelado = 0 and emissao = :emissao and fornecedor = :fornecedor';
  qryConsulta.Params[0].AsString := Edit1.Text;
  qryConsulta.ParamByName('fornecedor').AsInteger := StrToInt(edit2.Text);
  qryconsulta.ParamByName('emissao').AsDate := DateTimePicker1.Date;
  qryConsulta.Open;

  Label1.Caption := 'QTD. ITENS: ' + '0000';

  Label1.Caption := 'QTD. ITENS: ' + AjustaStr_zero_esq(qryConsulta.FieldByName('qtd').AsString, 4);

  Mask := '0,00';
  MaskFormat := '0.00';
  if Parametro.DIGITO = 3 then
  begin
    Mask := '0,000';
    MaskFormat := '0.000';
  end;

  // Label14.Caption := Mask;
  Label20.Caption := Mask;
  Label18.Caption := Mask;
  // Label12.Caption := Mask;
  Label21.Caption := Mask;
  Label74.Caption := Mask;

  // Label14.Caption := formatfloat(MaskFormat, qryConsulta.FieldByName('total').AsFloat);
  Label20.Caption := formatfloat(MaskFormat, qryConsulta.FieldByName('desconto').AsFloat);
  Label18.Caption := formatfloat(MaskFormat, qryConsulta.FieldByName('total').AsFloat + qryConsulta.FieldByName('desconto').AsFloat);
  Label2.Caption := 'VALOR TOTAL R$: ' + formatfloat(MaskFormat, qryConsulta.FieldByName('total').AsFloat + strtofloat(edit55.Text));
  Label21.Caption := 'DESCONTO: ' + formatfloat(MaskFormat, qryConsulta.FieldByName('desconto').AsFloat);
  Label74.Caption := 'TOTAL R$: ' + formatfloat(MaskFormat, qryConsulta.FieldByName('total').AsFloat + qryConsulta.FieldByName('desconto').AsFloat);

  qryConsulta.Close; // q12
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Text := 'select * from itecompras where nota = :d0 and cancelado = 0 and fornecedor = :fornecedor and emissao = :emissao';
  qryConsulta.Params[0].AsString := Edit1.Text;
  qryConsulta.ParamByName('fornecedor').AsInteger := StrToInt(edit2.Text);
  qryconsulta.ParamByName('emissao').AsDate := DateTimePicker1.Date;
  qryConsulta.Open;
  TNumericField(qryConsulta.FieldByName('preco')).DisplayFormat := ',0.0000;-,0.0000';
  TNumericField(qryConsulta.FieldByName('desconto')).DisplayFormat := ',0.0000;-,0.0000';
  TNumericField(qryConsulta.FieldByName('acrescimo')).DisplayFormat := ',0.0000;-,0.0000';
  TNumericField(qryConsulta.FieldByName('total')).DisplayFormat := ',0.0000;-,0.0000';

  qryConDBgrid.Close;
  qryConDBgrid.SQL.Clear;
  qryConDBgrid.SQL.Text := 'select i.nota,i.emissao,i.fornecedor,i.item,i.codigo,i.barras,i.cfop,i.st,i.cf,i.qtd,i.preco,i.total,p.descricao,I.DESCONTO,acrescimo,i.tot_icms_sub, i.icms, i.ipi, i.tot_pis, i.tot_cofins, i.csosn, i.cest, i.margem, i.frete, ';
  qryConDBgrid.SQL.Text := qryConDBgrid.SQL.Text + 'i.preco_venda, i.un_medida,i.outras_desp_acre from itecompras i,produtoeservico p where i.codigo = p.id and i.nota = :d0 and i.emissao = :d1 and i.cancelado = 0 and fornecedor =:fornecedor and emissao = :emissao ORDER BY I.ITEM';
  qryConDBgrid.Params[0].AsString := Edit1.Text;
  qryConDBgrid.Params[1].AsDate := DateTimePicker1.Date;
  qrycondbgrid.ParamByName('fornecedor').AsInteger := StrToInt(edit2.Text);
  qrycondbgrid.ParamByName('emissao').AsDate := DateTimePicker1.Date;
  qryConDBgrid.Open;

  TNumericField(qryConDBgrid.FieldByName('PRECO')).DisplayFormat := ',0.0000;-,0.0000';
  TNumericField(qryConDBgrid.FieldByName('DESCONTO')).DisplayFormat := ',0.0000;-,0.0000';
  TNumericField(qryConDBgrid.FieldByName('total')).DisplayFormat := ',0.0000;-,0.0000';
  TNumericField(qryConDBgrid.FieldByName('PRECO_VENDA')).DisplayFormat := ',0.0000;-,0.0000';
end;

procedure TFentped.MaskEdit23Exit(Sender: TObject);
var
  v1, v2, v3: real;
begin
  v1 := StrToFloat(MaskEdit25.Text);
  v2 := StrToFloat(MaskEdit23.Text);
  // v3:=v1-v2;

  if Parametro.DIGITO = 3 then
  begin
    if ComboBox2.ItemIndex = 0 then
    begin
      v3 := v1 - v2;
      MaskEdit26.Text := formatfloat('0.0000', v3);
      MaskEdit23.Text := formatfloat('0.0000', v2);
    end
    else
    begin
      v3 := v1 - ((v1 / 100) * v2);
      MaskEdit26.Text := formatfloat('0.0000', v3);
      MaskEdit23.Text := formatfloat('0.0000', v2);
    end;
  end
  else
  begin
    if ComboBox2.ItemIndex = 0 then
    begin
      v3 := v1 - v2;
      MaskEdit26.Text := formatfloat('0.0000', v3);
      MaskEdit23.Text := formatfloat('0.0000', v2);
    end
    else
    begin
      v3 := v1 - ((v1 / 100) * v2);
      MaskEdit26.Text := formatfloat('0.0000', v3);
      MaskEdit23.Text := formatfloat('0.0000', v2);
    end;
  end;

  BitBtn12.SetFocus;
end;

procedure TFentped.monta_cabeca_compra;
begin
qryCompra_IMP.Close;
qryCompra_IMP.SQL.Clear;
qryCompra_IMP.SQL.Add(' select * from cabnfe WHERE nronfe = :nota ');
qryCompra_IMP.ParamByName('nota').AsString := nota_imp;
qryCompra_IMP.Open;

qryFat_IMP.Close;
qryFat_IMP.SQL.Clear;
qryFat_IMP.SQL.Add(' select  ');

edit1.Text := qryCompra_IMP.FieldByName('nronfe').AsString;
DateTimePicker1.Date := qryCompra_IMP.FieldByName('emissao').AsDateTime;
DateTimePicker1.Date := qryCompra_IMP.FieldByName('emissao').AsDateTime;
Edit11.Text := '1102'; //cfop

Edit9.Text := '0,00'; //dolar
Edit10.Text := '0,00'; //total
Edit11.Text := '0,00'; //frete
Edit55.Text := '0,00'; //despesa
Edit56.Text := '0,00'; //desconto

qryForn_IMP.Close;
qryForn_IMP.SQL.Clear;
qryForn_IMP.SQL.Add(' select id, nome from fornecedor where cpfcnpj = :cnpj ');
qryForn_IMP.ParamByName('cnpj').AsString := qryCompra_IMP.FieldByName('emi_cnpj').AsString;
qryForn_IMP.Open;

edit2.Text := qryForn_IMP.FieldByName('id').AsString;
Edit3.Text := qryForn_IMP.FieldByName('nome').AsString;

qryIteCompra_IMP.Close;
qryIteCompra_IMP.SQL.Clear;
qryIteCompra_IMP.SQL.Add(' select * from cabite where nronota = :nota order by item ');
qryIteCompra_IMP.ParamByName('nota').AsString := qryCompra_IMP.FieldByName('nronfe').AsString;
qryIteCompra_IMP.Open;

end;

procedure TFentped.BitBtn11Click(Sender: TObject);
begin
  Panel8.Visible := False;
end;

procedure TFentped.ComboBox2Exit(Sender: TObject);
begin
  MaskEdit23.SetFocus;
end;

procedure TFentped.b9Click(Sender: TObject);
begin
  if not Parametro.BLOQUEIA_PEDIDO then
  begin
    if not Parametro.NFE then
    begin
      fcadprorap := Tfcadprorap.create(Application);
      try
        fcadprorap.showmodal;
      except
        FreeAndNil(fcadprorap);
      end;
    end
    else
    begin
      fcadpro := Tfcadpro.create(Application);
      try
        fcadpro.showmodal;
      except
        FreeAndNil(Fcadpro);
      end;
    end;

    if Fentped.Edit4.CanFocus then fentped.Edit4.SetFocus;

    if edit1.Text <> '' then
    begin
      DM1.q12.Close;
      DM1.q12.SQL.Clear;
      DM1.q12.SQL.Text := 'select * from itecompras where nota = :D0 and cancelado = 0 and emissao = :emissao and fornecedor = :fornecedor';
      DM1.q12.ParamByName('d0').AsString := Edit1.Text;
      dm1.q12.ParamByName('fornecedor').AsInteger := StrToInt(edit2.Text);
      dm1.q12.ParamByName('emissao').AsDate := DateTimePicker1.Date;
      DM1.q12.Open;
    end;
  end
  else
  begin
    ShowMessage('Acesso Bloqueado');
  end;

end;

procedure TFentped.BitBtn9Click(Sender: TObject);
begin
  Panel11.Visible := False;
end;

procedure TFentped.BitBtn10Click(Sender: TObject);
begin
  fpedido := Tfpedido.create(Application);
  try
    fpedido.showmodal;
  finally
    FreeAndNil(fpedido);
  end;

  Fentped.SetFocus;

  if Edit1.Text <> '' then
    Atualiza_Valores;

  if Fentped.CanFocus then
    Fentped.SetFocus;
end;

procedure TFentped.Lote(AIndexTrans: Integer);
var
  value: string;
begin
  value := inputbox('Digite abaixo:', 'Digitar in�cio C�digo de Barras Lote:', '');

  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.add( 'select * from itecompras where cancelado = 0 and nota = :nota and item < 50 and emissao = :emissao and fornecedor =:fornecedor order by item' );
  qryConsulta.ParamByName('nota').AsString := Edit1.Text;
  qryConsulta.ParamByName('fornecedor').AsInteger := StrToInt(edit2.Text);
  qryconsulta.ParamByName('emissao').AsDate := DateTimePicker1.Date;
  qryConsulta.Open;
  qryConsulta.First;
  while not qryConsulta.Eof do
  begin
    qryExecutar.Close;
    qryExecutar.SQL.Clear;
    qryExecutar.SQL.add( 'insert into lote (id_pro, id_car, barras, entrada, saida, nf_entrada) values (:d0, :d1, :d2, :d3,:d4, :d5)' );
    qryExecutar.Params[0].AsInteger := qryConsulta.FieldByName('codigo').AsInteger;
    qryExecutar.Params[1].AsInteger := StrToInt(Edit58.Text);
    qryExecutar.Params[2].AsString := value + AjustaStr_zero_esq(qryConsulta.FieldByName('item').AsString, 2);
    qryExecutar.Params[3].AsDate := DateTimePicker1.Date;
    qryExecutar.Params[4].Clear;
    qryExecutar.Params[5].AsString := Edit1.Text;
    qryExecutar.Transaction := DM1.GetTransaction(AIndexTrans);
    qryExecutar.ExecSQL;

    qryConsulta.Next;
  end;
end;

procedure TFentped.DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
  if Parametro.VEICULO then
  begin
    if qryConDBgrid.FieldByName('qtd').AsFloat = 0 then // condi��o
      DBGrid1.Canvas.Font.Color := CLred; // coloque aqui a cor desejada
    DBGrid1.DefaultDrawDataCell(Rect, DBGrid1.columns[DataCol].field, State);
  end
  else
  begin
    if DBGrid1.DataSource.DataSet.State in [dsEdit, dsInsert, dsBrowse] then // Cor da linha selecionada
      if Rect.Top = TStringGrid(DBGrid1).CellRect(0, TStringGrid(DBGrid1).Row).Top then
        DBGrid1.Options := DBGrid1.Options + [dgRowSelect] - [dgEditing];

    if not odd(qryConDBgrid.RecNo) then
      if not(gdSelected in State) then
      begin
        DBGrid1.Canvas.Brush.Color := $00FBE3DD;
        DBGrid1.Canvas.FillRect(Rect);
        DBGrid1.DefaultDrawDataCell(Rect, Column.field, State);
      end;
  end;
end;

procedure TFentped.DBGrid1Exit(Sender: TObject);
begin
if Edit4.Visible then
  begin
    if edit4.CanFocus then edit4.SetFocus;
  end
  else
  begin
    if edtBarras.CanFocus then edtBarras.SetFocus;
  end;
end;

procedure TFentped.defensivo;
var
  TransActive: Boolean;
begin
  try
    // Preparar query principal
    qryConDBgrid.Close;
    qryConDBgrid.SQL.Clear;
    qryConDBgrid.SQL.Add(
      ' SELECT i.nota, i.emissao, i.fornecedor, i.item, i.codigo, i.barras, i.cfop, ' +
      ' i.st, i.cf, i.qtd, i.preco, i.total, p.descricao, i.desconto, i.acrescimo, ' +
      ' i.tot_icms_sub, i.icms, i.ipi, i.tot_pis, i.tot_cofins, i.csosn, i.cest, ' +
      ' i.margem, i.frete, i.preco_venda, i.un_medida, i.outras_desp_acre, ' +
      ' (((i.preco_venda/i.preco)*100)-100) AS perc ' +
      ' FROM itecompras i ' +
      ' JOIN produtoeservico p ON i.codigo = p.id ' +
      ' WHERE i.cancelado = 0 ' +
      '   AND i.nota = :nota ' +
      '   AND i.emissao = :data ' +
      ' ORDER BY i.item '
    );

    // Configurar par�metros
    if Fnumero_nota = 0 then
      qryConDBgrid.ParamByName('nota').AsString := Edit1.Text
    else
      qryConDBgrid.ParamByName('nota').AsString := IntToStr(Fnumero_nota);
    qryConDBgrid.ParamByName('data').AsDate := DateTimePicker1.Date;
    qryConDBgrid.Open;

    qryConDBgrid.First;

    // Abrir transa��o
    if not qryDefensivo.Transaction.Active then
      qryDefensivo.Transaction.StartTransaction;
    TransActive := True;

    // Loop de inser��o
    while not qryConDBgrid.Eof do
    begin
      // Verificar se produto existe
      qryConDefensivo.Close;
      qryConDefensivo.SQL.Text := 'SELECT * FROM produtoeservico WHERE id = :id';
      qryConDefensivo.ParamByName('id').AsInteger := qryConDBgrid.FieldByName('codigo').AsInteger;
      qryConDefensivo.Open;

      if not qryConDefensivo.IsEmpty then
      begin
        qryDefensivo.Close;
        qryDefensivo.SQL.Text :=
          ' INSERT INTO defensivos (nota, codpro, datent, codfor, qtdent, datsai, codcli, qtdsai) ' +
          ' VALUES (:nota, :codpro, :datent, :codfor, :qtdent, :datsai, :codcli, :qtdsai) ';

        qryDefensivo.ParamByName('nota').AsString := Edit1.Text;
        qryDefensivo.ParamByName('datent').AsDate := DateTimePicker1.Date;
        qryDefensivo.ParamByName('codfor').AsInteger := StrToIntDef(Edit2.Text, 0);
        qryDefensivo.ParamByName('codpro').AsInteger := qryConDBgrid.FieldByName('codigo').AsInteger;
        qryDefensivo.ParamByName('qtdent').AsFloat := qryConDBgrid.FieldByName('qtd').AsFloat;
        qryDefensivo.ParamByName('datsai').AsDate := StrToDate('01/01/2000');
        qryDefensivo.ParamByName('codcli').AsInteger := 0;
        qryDefensivo.ParamByName('qtdsai').AsFloat := 0;
        qryDefensivo.ExecSQL;
      end;

      qryConDBgrid.Next;
    end;

    // Commitar transa��o
    if TransActive then
      qryDefensivo.Transaction.Commit;

  except
    on E: Exception do
    begin
      if TransActive and qryDefensivo.Transaction.Active then
        qryDefensivo.Transaction.Rollback;
      messagedlgPT('Erro ao gerar cadastro do Defensivo' + #10#13 + 'Erro: ' + E.Message, mtError, [mbOK], 0);
    end;
  end;
end;


procedure TFentped.Edit6KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = vk_escape then
  begin
    Edit4.Clear;
    Edit13.Clear;
    Edit6.Clear;
    Edit18.Clear;
    Edit19.Clear;
    Edit26.Clear;
    Edit7.Clear;
    Edit44.Clear;
    Edit57.Clear;
    Edit14.Clear;
    Edit15.Clear;
    Edit16.Clear;
    Edit20.Clear;
    Edit21.Clear;
    Edit22.Clear;
    Edit23.Clear;
    Edit27.Clear;
    Edit8.Clear;
    Edit24.Clear;
    Edit25.Clear;
    edtBarras.Clear;
    edtAtacado.Clear;
    if Edit4.Visible then
    if edit4.CanFocus then Edit4.SetFocus
    else
    if edtBarras.CanFocus then edtBarras.SetFocus;
  end;
end;

procedure TFentped.Edit7KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = vk_escape then
  begin
    Edit4.Clear;
    Edit13.Clear;
    Edit6.Clear;
    Edit18.Clear;
    Edit19.Clear;
    Edit26.Clear;
    Edit7.Clear;
    Edit44.Clear;
    Edit57.Clear;
    Edit14.Clear;
    Edit15.Clear;
    Edit16.Clear;
    Edit20.Clear;
    Edit21.Clear;
    Edit22.Clear;
    Edit23.Clear;
    Edit27.Clear;
    Edit8.Clear;
    Edit24.Clear;
    Edit25.Clear;
    Edit4.SetFocus;
  end;
end;

procedure TFentped.Edit4KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = vk_escape then
  begin
    Edit4.Clear;
    Edit13.Clear;
    Edit6.Clear;
    Edit18.Clear;
    Edit19.Clear;
    Edit26.Clear;
    Edit7.Clear;
    Edit44.Clear;
    Edit57.Clear;
    Edit14.Clear;
    Edit15.Clear;
    Edit16.Clear;
    Edit20.Clear;
    Edit21.Clear;
    Edit22.Clear;
    Edit23.Clear;
    Edit27.Clear;
    Edit8.Clear;
    Edit24.Clear;
    Edit25.Clear;
    edtBarras.Clear;
    if ckBarras.Checked then
      edtBarras.SetFocus
    else
      Edit4.SetFocus;
  end;
end;

procedure TFentped.DBGrid1CellClick(Column: TColumn);
var
  Linha, Coluna: Integer;
begin
  linha1 := 0;
  coluna1 := 0;

  Linha := TStringGrid(DBGrid1).Row;
  Coluna := DBGrid1.SelectedIndex;

  linha1 := Linha;
  coluna1 := Coluna;
end;

procedure TFentped.DBGrid1DblClick(Sender: TObject);
//var
//  item: Integer;
//  Index: Integer;
//  sSQL: string;
begin
//  if Parametro.VEICULO then
//  begin
//    index := DM1.StartTransaction;
//
//    try
//
//      item := 0;
//
//      sSQL := 'update itecompras set qtd = 1 where item = :d0 and nota = :d1';
//      if qryConDBgrid.FieldByName('qtd').AsFloat = 1 then
//        sSQL := 'update itecompras set qtd = 0 where item = :d0 and nota = :d1';
//
//      item := qryConDBgrid.FieldByName('item').AsInteger;
//
//      qryIteCompras.Close;
//      qryIteCompras.SQL.Clear;
//      qryIteCompras.SQL.Text := sSQL;
//      qryIteCompras.Params[0].AsInteger := qryConDBgrid.FieldByName('item').AsInteger;
//      qryIteCompras.Params[1].AsString := Edit1.Text;
//      qryIteCompras.Transaction := DM1.GetTransaction(index);
//      qryIteCompras.ExecSQL;
//
//      DM1.Commit(index);
//      Soma_Totais;
//
//      Atualiza_Valores;
//    except
//      on e: exception do
//      begin
//        DM1.Rollback(index);
//        messagedlgPT('Erro ao Alterar Quantidade Pe�as Carro' + #10#13 + 'Erro: ' + e.Message, mtError, [mbOK], 0);
//      end;
//    end;
//  end;
end;

procedure TFentped.Est_Carro(AIndexTrans: Integer);
begin
  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Text := 'select * from itecompras where nota = :d0 and qtd > 0 and cancelado = 0 and emissao = :emissao and fornecedor = :fornecedor order by item';
  qryConsulta.Params[0].AsString := Edit1.Text;
  qryConsulta.ParamByName('emissao').AsDate := DateTimePicker1.Date;
  qryConsulta.ParamByName('fornecedor').AsInteger := StrToInt(Edit2.Text);
  qryConsulta.Open;
  qryConsulta.First;
  while not qryConsulta.Eof do
  begin
    qryExecutar.Close;
    qryExecutar.SQL.Clear;
    qryExecutar.SQL.Text := 'insert into EST_CARROS (codcar, codpro, dtentrada, nfentrada, dtsaida, nfsaida, qtd) values (:d0, :d1, :d2, :d3,:d4, :d5, :d6)';
    qryExecutar.Params[0].AsInteger := StrToInt(Edit58.Text);
    qryExecutar.Params[1].AsInteger := DM1.Q16.FieldByName('codigo').AsInteger;
    qryExecutar.Params[2].AsDate := DateTimePicker1.Date;
    qryExecutar.Params[3].AsString := Edit1.Text;
    qryExecutar.Params[4].Clear;
    qryExecutar.Params[5].AsString := '';
    qryExecutar.Params[6].AsFloat := DM1.Q16.FieldByName('qtd').AsFloat;
    qryExecutar.Transaction := DM1.GetTransaction(AIndexTrans);
    qryExecutar.ExecSQL;

    qryConsulta.Next;
  end;
end;

procedure TFentped.Qtd_Tempor;
var
  Index: Integer;
begin
//  index := DM1.StartTransaction;
  try
    qryConsulta.Close;
    qryConsulta.SQL.Clear;
    qryConsulta.SQL.Text := 'select max(item)as item from itecompras where nota = :nota and cancelado = 0 and fornecedor =:fornecedor and emissao = :emissao';
    qryConsulta.ParamByName('nota').AsString := Edit1.Text;
    qryConsulta.ParamByName('fornecedor').AsInteger := StrToInt(edit2.Text);
    qryconsulta.ParamByName('emissao').AsDate := DateTimePicker1.Date;
    qryConsulta.Open;

    item := qryConsulta.FieldByName('item').AsInteger + 1;

    qryConDBgrid.First;

    while not qryConDBgrid.Eof do
    begin
      qryIteCompras.Close;
      qryIteCompras.SQL.Clear;
      qryIteCompras.SQL.Text := ' insert into temp_entrada ( nota , codpro , qtd) values ( :d0 , :d1, :d2)';
      qryIteCompras.Params[0].AsString := Edit1.Text;
      qryIteCompras.Params[1].AsInteger := qryConDBgrid.FieldByName('codigo').AsInteger;
      qryIteCompras.Params[2].AsFloat := qryConDBgrid.FieldByName('qtd').AsFloat;
//      qryIteCompras.Transaction := DM1.DATA2.Transactions[index];
      qryIteCompras.ExecSQL;

      qryConDBgrid.Next;
    end;
    qryConDBgrid.First;

    if qryIteCompras.Transaction.Active then
      qryIteCompras.Transaction.Commit;
  except
    on e: exception do
    begin
    if qryIteCompras.Transaction.Active then
      qryIteCompras.Transaction.Rollback;

      messagedlgPT('Erro ao Criar Tabela Temporaria' + #10#13 + 'Erro: ' + e.Message, mtError, [mbOK], 0);
    end;
  end;
end;

procedure TFentped.recalcula_item;
var
Lindex : Integer;
Itemx : Integer;
begin
Itemx := 0;

qryConsulta01.Close;
qryconsulta01.SQL.Clear;
qryConsulta01.SQL.Add('select * from itecompras where nota = :nota and emissao = :emissao and cancelado = 0 and fornecedor = :fornecedor');
qryConsulta01.ParamByName('nota').AsString := Trim(Edit1.Text);
qryConsulta01.ParamByName('emissao').AsDate := DateTimePicker1.Date;
qryconsulta01.ParamByName('fornecedor').AsInteger := StrToInt(edit2.Text);
qryconsulta01.Open;
qryConsulta01.First;

  try
  while not qryconsulta01.eof do
    begin
      itemx := itemx + 1;

      qryExecutar.Close;
      qryexecutar.SQL.Clear;
      qryexecutar.SQL.Add('update itecompras set item = :item where nota = :nota and emissao = :emissao and cancelado = 0 and fornecedor = :fornecedor and item = :item_ant');
      qryExecutar.ParamByName('item').AsInteger := itemx;
      qryexecutar.ParamByName('nota').AsString := Trim(Edit1.Text);
      qryexecutar.ParamByName('emissao').AsDate := DateTimePicker1.Date;
      qryexecutar.ParamByName('fornecedor').AsInteger := StrToInt(edit2.Text);
      qryExecutar.ParamByName('item_ant').AsInteger := qryConsulta01.FieldByName('item').AsInteger;
      qryExecutar.ExecSQL;

      qryconsulta01.Next;
    end;

    if qryExecutar.Transaction.Active then
    qryExecutar.Transaction.Commit;

    except
      on E: exception do
      begin
        if qryExecutar.Transaction.Active then
        qryExecutar.Transaction.Rollback;

        messagedlgPT('Erro : RECALCULAR ITEM.' + #10#13 + 'Erro: ' + E.Message, mtError, [mbOK], 0);
      end;
  end;
end;

//procedure TFentped.recalcula_nitem;
//var
//nitem : Integer;
//begin
//  qryConsulta.Close;
//  qryConsulta.SQL.Clear;
//  qryConsulta.SQL.Text := ' select * from itecompras where nota = :nota and fornecedor = :fornecedor';
//  qryconsulta.ParamByName('nota').AsString := edit1.Text ;
//  qryconsulta.ParamByName('fornecedor').Asinteger := StrToInt(edit2.Text) ;
//  qryConsulta.Open;
//
//  nitem := 1;
//
//  qryconsulta.First;
//  while not qryConsulta.eof do
//    begin
//      try
////      qrySomaQtd.Close;
////      qrySomaQtd.SQL.Clear;
////      qrySomaQtd.SQL.Add(' select sum(qtd)as qtd from itecompras where codigo = :codigo and nota = :nota and fornecedor = :fornecedor ');
////      qrySomaQtd.ParamByName('nota').AsString := edit1.Text;
////      qrySomaQtd.ParamByName('fornecedor').AsInteger := StrToInt(Edit2.Text);
////      qrySomaQtd.ParamByName('codigo').AsInteger := qryconsulta.FieldByName('codigo').AsInteger;
////      qrySomaQtd.Open;
//
//      qryExecutar.Close;
//      qryExecutar.SQL.Clear;
////      qryExecutar.SQL.Add(' update itecompras set item = :nitem, qtd = :qtd where nota = :nota and fornecedor = :fornecedor and codigo = :codigo ');
//      qryExecutar.SQL.Add(' update itecompras set item = :nitem where nota = :nota and fornecedor = :fornecedor and codigo = :codigo ');
//      qryExecutar.ParamByName('nitem').AsInteger := nitem;
//      qryexecutar.ParamByName('nota').AsString := edit1.Text;
//      qryExecutar.ParamByName('fornecedor').AsInteger := StrToInt(Edit2.Text);
////      qryExecutar.ParamByName('qtd').AsFloat := qrySomaQtd.FieldByName('qtd').AsFloat;
//      qryExecutar.ParamByName('codigo').AsInteger := qryconsulta.FieldByName('codigo').AsInteger;
//      qryExecutar.execsql;
//
//      nitem := nitem + 1;
//
//      qryConsulta.Next;
//
//      if qryExecutar.Transaction.Active then
//        qryExecutar.Transaction.Commit;
//      except
//        on E: exception do
//        begin
//          if qryExecutar.Transaction.Active then
//          qryExecutar.Transaction.Rollback;
//
//          messagedlgPT('Erro : RECALCULAR ITEM.' + #10#13 + 'Erro: ' + E.Message, mtError, [mbOK], 0);
//        end;
//      end;
//    end;
//end;



procedure TFentped.recalcula_nitem;
var
  nitem: Integer;
begin
  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Text := 'SELECT * FROM itecompras WHERE nota = :nota AND fornecedor = :fornecedor ORDER BY item';
  qryConsulta.ParamByName('nota').AsString := edit1.Text;
  qryConsulta.ParamByName('fornecedor').AsInteger := StrToInt(edit2.Text);
  qryConsulta.Open;

  if qryConsulta.IsEmpty then
  begin
    messagedlgPT('Nenhum registro encontrado.', mtInformation, [mbOK], 0);
    Exit;
  end;

  nitem := 1;  // Inicializa o n�mero do item como 1

  // Verifica se a transa��o j� est� ativa
  if not qryExecutar.Transaction.Active then
    qryExecutar.Transaction.StartTransaction;

  try
    while not qryConsulta.Eof do
    begin
      qryExecutar.Close;
      qryExecutar.SQL.Clear;
      qryExecutar.SQL.Add('UPDATE itecompras SET item = :nitem WHERE nota = :nota AND fornecedor = :fornecedor AND codigo = :codigo AND item = :item');
      qryExecutar.ParamByName('nitem').AsInteger := nitem;  // Atribui o n�mero do item atual
      qryExecutar.ParamByName('nota').AsString := edit1.Text;
      qryExecutar.ParamByName('fornecedor').AsInteger := StrToInt(Edit2.Text);
      qryExecutar.ParamByName('codigo').AsInteger := qryConsulta.FieldByName('codigo').AsInteger;
      qryExecutar.ParamByName('item').AsInteger := qryConsulta.FieldByName('item').AsInteger;
      qryExecutar.ExecSQL;

      nitem := nitem + 1;  // Incrementa o n�mero do item para o pr�ximo registro

      qryConsulta.Next;
    end;

    qryExecutar.Transaction.Commit;
//    messagedlgPT('Renumera��o conclu�da com sucesso.', mtInformation, [mbOK], 0);
  except
    on E: Exception do
    begin
      if qryExecutar.Transaction.Active then
        qryExecutar.Transaction.Rollback;
      messagedlgPT('Erro: RECALCULAR ITEM.' + #10#13 + 'Erro: ' + E.Message, mtError, [mbOK], 0);
    end;
  end;
end;








procedure TFentped.Criar_Codbarras(AIndexTrans: Integer);
var
  codbar: Integer;
begin
  codbar := 0;

  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsulta.SQL.Text := ' select codbarcar from emitente where id = 1';
  qryConsulta.Open;

  codbar := qryConsulta.FieldByName('codbarcar').AsInteger + 1;

  qryConDBgrid.First;
  while not qryConDBgrid.Eof do
  begin
    qryIteCompras.Close;
    qryIteCompras.SQL.Clear;
    qryIteCompras.SQL.Text := 'insert into carro_barras (emissao, nfentrada, codcar, codpro, barras) values (:d0, :d1, :d2, :d3, :d4)';
    qryIteCompras.Params[0].AsDate := DateTimePicker1.Date;
    qryIteCompras.Params[1].AsString := Edit1.Text;
    qryIteCompras.Params[2].AsInteger := StrToInt(Edit58.Text);
    qryIteCompras.Params[3].AsInteger := DM1.Q18.FieldByName('codigo').AsInteger;
    qryIteCompras.Params[4].AsString := '1' + AjustaStr_zero_esq(IntToStr(codbar), 12);
//    qryIteCompras.Transaction := DM1.GetTransaction(AIndexTrans);
    qryIteCompras.ExecSQL;

    codbar := codbar + 1;

    qryConDBgrid.Next;
  end;

  if qryIteCompras.Transaction.Active then
  qryIteCompras.Transaction.Commit;

  try
  qryExecutar.Close;
  qryExecutar.SQL.Clear;
  qryExecutar.SQL.Text := 'update emitente set codbarcar = :codigo WHERE id = 1';
  qryExecutar.ParamByName('codigo').AsInteger := codbar;
//  qryExecutar.Transaction := DM1.GetTransaction(AIndexTrans);
  qryExecutar.ExecSQL;

  if qryExecutar.Transaction.Active then
  qryExecutar.Transaction.Commit;
  except
    on e: exception do
    begin
    if qryExecutar.Transaction.Active then
    qryExecutar.Transaction.Rollback;
    messagedlgPT('Erro ao Criar Codigo Barras' + #10#13 + ' Erro: ' + e.Message, mtError, [mbOK], 0);
    end;
  end;
end;

procedure TFentped.Imprimir_40_New;
var
  cidade, sigla: string[40];
  compl, cep: string;
  tel, ende, bairro, num, Fantasia: string;
  codemitente: Integer;
  PDF, PASTA: string;
  datapdf: string;
begin
  ende := '';
  num := '';
  bairro := '';
  cidade := '';
  sigla := '';
  compl := '';
  cep := '';

    if edit2.Text <> '0' then
    begin
      qryConsulta.Close;
      qryConsulta.SQL.Clear;
      qryConsulta.SQL.Add('SELECT * FROM FORNECEDOR WHERE ID = :D0');
      qryConsulta.ParamByName('d0').AsInteger := StrToInt(edit2.Text);
      qryConsulta.Open;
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

  if Fimp = nil then
    Fimp := tfimp.Create(Application);
  Fimp.RLReport3.DataSource := DSConDBGrid;
  Fimp.RLDBText22.DataSource := DSConDBGrid;
  Fimp.RLDBText23.DataSource := DSConDBGrid;
  Fimp.RLDBText24.DataSource := DSConDBGrid;
  Fimp.RLDBText25.DataSource := DSConDBGrid;
  Fimp.RLDBText26.DataSource := DSConDBGrid;
  Fimp.RLDBText27.DataSource := DSConDBGrid;
  Fimp.RLDBText28.DataSource := DSConDBGrid;
  Fimp.RLDBText63.DataSource := DSConDBGrid;
  Fimp.RLDBText63.DataSource := DSConDBGrid;
  Fimp.RLDBText64.DataSource := DSConDBGrid;
  Fimp.RLDBText65.DataSource := DSConDBGrid;
  Fimp.RLDBText66.DataSource := DSConDBGrid;
  Fimp.RLDBText67.DataSource := DSConDBGrid;
  Fimp.RLDBText68.DataSource := DSConDBGrid;
  Fimp.RLDBText69.DataSource := DSConDBGrid;
  Fimp.RLDBText70.DataSource := DSConDBGrid;
  Fimp.RLDBText71.DataSource := DSConDBGrid;
  Fimp.RLDBText72.DataSource := DSConDBGrid;
  Fimp.RLDBText73.DataSource := DSConDBGrid;
  Fimp.RLDBText75.DataSource := DSConDBGrid;

  Fimp.RLSubDetail3.DataSource := DSqryConsulta;
  Fimp.RLDBText29.DataSource := DSqryConsulta;
  Fimp.RLDBText30.DataSource := DSqryConsulta;
  Fimp.RLDBText31.DataSource := DSqryConsulta;

 { Fimp.RLSubDetail6.DataSource := DSqryConsulta01;
  Fimp.RLDBText80.DataSource := DSqryConsulta01;
  Fimp.RLDBText81.DataSource := DSqryConsulta01;
  Fimp.RLDBText82.DataSource := DSqryConsulta01;    }

  RLPrinter.Copies := 1;
  if not Parametro.printdialog then
  begin
    RLPrinter.PrinterName := '';
    Fimp.RLReport3.printdialog := true;
  end
  else
  begin
    Fimp.RLReport3.printdialog := False;
    RLPrinter.PrinterName := Parametro.impressora;
  end;
  Fimp.RLLabel83.Caption := GEmitente.Fantasia;
  Fimp.RLLabel84.Caption := DateToStr(DateTimePicker1.Date) + '              ' + TimeToStr(now) + '              ' + 'No.: ' + edit1.Text;
  Fimp.RLLabel85.Caption := 'Tipo: ' + ComboBox1.Text;

  if Label9.Caption = '1' then
  begin
    Fimp.RLLabel85.Caption := 'Cliente: ' + copy(edit3.Text, 1, 22);
  end
  else
  begin
    Fimp.RLLabel86.Caption := 'Cliente: ' + copy(edit3.Text, 1, 22) + '  Tel.: ' + tel;
    Fimp.RLLabel87.Caption := 'End.: ' + ende + ', No.: ' + num;
    Fimp.RLLabel88.Caption := 'Bairro: ' + bairro + '     Cidade: ' + cidade + '   ' + sigla;
  end;

  Fimp.RLLabel116.Visible := False;

  Chama_Temp;

  Fimp.RLLabel313.Caption := FormatFloat(MaskFloat, v5);

  Fimp.RLLabel315.Caption := FormatFloat('0.00', ValorValido(Edit10.Text, 0));

  Fimp.RLLabel316.Caption := FormatFloat('0.00', ValorValido(Edit56.Text, 0));

  Fimp.RLLabel317.Caption := FormatFloat('0.00', ValorValido(Edit10.Text, 0));

  Fimp.RLLabel323.Caption := FormatFloat('0.00', ValorValido(Edit10.Text, 0));

  Fimp.RLLabel318.Caption := '0,00';

  Fimp.RLLabel329.Caption := '0,00';

  if ComboBox1.ItemIndex = 1 then
  begin
  qryConsulta.Close;
  qryConsulta.SQL.Text := 'select numero, ordem, vencimento, valor, ESPECIE from pagar where numero = :numero';
  qryConsulta.ParamByName('numero').AsString := edit1.text;
  qryConsulta.Open;
  end;

  if qryConsulta.IsEmpty then
  begin
    Fimp.RLSubDetail3.Visible := False;
    Fimp.RLBand19.Visible := true;
  end
  else
  begin
    Fimp.RLSubDetail3.Visible := true;
    Fimp.RLBand19.Visible := False;
  end;

  if not Parametro.PARCELA then
  begin
    Fimp.RLBand15.Visible := False;
    Fimp.RLBand17.Visible := False;
    Fimp.RLBand18.Visible := False;
  end
  else
  begin
    Fimp.RLBand15.Visible := true;
    Fimp.RLBand17.Visible := true;
    Fimp.RLBand18.Visible := true;
  end;

  if Memo1.Text = '' then
  begin
    Fimp.RLBand23.Visible := False;
  end
  else
  begin
    Fimp.RLBand23.Visible := true;
    Fimp.RLMemo2.Visible := true;
    Fimp.RLLabel112.Caption := copy(Memo1.Text, 1, 55);
    Fimp.RLLabel113.Caption := copy(Memo1.Text, 56, 55);
  end;

  if not Parametro.VEICULO then
  begin
    Fimp.RLMemo2.Visible := False;
  end
  else
  begin
    Fimp.RLMemo2.Visible := true;
    Fimp.RLBand23.Visible := true;
  end;

  Fimp.RLReport3.Margins.RightMargin := ValorValido(dm1.MARGEMDIREITA, 0);
  Fimp.RLReport3.Margins.LeftMargin := ValorValido(dm1.MARGEMESQUERDA, 0);
  Fimp.RLLabel117.Caption := GEmitente.Telefone;
  Fimp.RLLabel118.Caption := GEmitente.Endereco + ' ' + GEmitente.Numero + ' ' + GEmitente.cidade + ' ' + GEmitente.UF;
  fimp.RLLabel330.Caption := 'COMPRA DE PRODUTOS';

//  Fimp.RLReport3.Print;
  Fimp.RLReport3.PreviewModal;

  FreeAndNil(Fimp);

  if Fentped.CanFocus then
    Fentped.SetFocus;

end;

procedure TFentped.Chama_Temp;
begin
  if not Parametro.VEICULO then
  begin
    if Parametro.CONTABILIDADE = False then
    begin
      qryConDBgrid.Close;
      qryConDBgrid.SQL.Clear;
      qryConDBgrid.SQL.Add('select i.codigo, i.item, (i.un_medida)as und, p.descricao , (p.codigointerno) as serial , i.qtd, i.preco, i.acrescimo, i.desconto, i.total from produtoeservico p, itecompras i where i.nota = :nota and p.id = i.codigo and i.cancelado = 0 order by i.item');
      qryConDBgrid.ParamByName('nota').AsString := Edit1.Text;
      qryConDBgrid.Open;
    end
    else
    begin
      qryConDBgrid.Close;
      qryConDBgrid.SQL.Clear;
      qryConDBgrid.SQL.Add('select f.cupom, f.operador, f.item, f.codigo, f.barras, (f.descricao || '' '' || f.competencia)as descricao, f.qtd, f.preco, f.tributacao,f.icms, f.iss, f.und, f.serial, f.desconto, f.acrescimo, f.total, ');
      qryConDBgrid.SQL.Add('       f.cancelado, f.operador_sup, f.lote, f.tabela_preco, f.grupo, f.custo');
      qryConDBgrid.SQL.Add('  from frente_tmpitvendas f ');
      qryConDBgrid.SQL.Add('  where f.cupom = :d0 order by f.item');
      qryConDBgrid.ParamByName('d0').AsString := edit1.Text;
      qryConDBgrid.Open;
    end;

    if Parametro.laser = 3 then
    begin
      Fimp.RLBand14.Visible := true;
      Fimp.RLBand46.Visible := False;
    end;
  end;
end;

procedure TFentped.Dados_Estoque(AIndexTrans: Integer);
begin

end;

procedure TFentped.Dados_Estoque_old(AIndexTrans: Integer);
begin
  qryConIte.Close;
  qryConIte.SQL.Clear;
  qryConIte.SQL.Text := 'select * from itecompras where nota = :nota and cancelado = 0 and emissao =:emissao and fornecedor = :fornecedor ';
  if numero_nota = 0 then
  qryConIte.ParamByName('nota').AsString := numero
  else
  qryConIte.ParamByName('nota').AsString := IntToStr(numero_nota);
  qryConIte.ParamByName('fornecedor').AsInteger := StrToInt(edit2.Text);
  qryConIte.ParamByName('emissao').AsDate := DateTimePicker1.Date;
  qryConIte.Open;

//  qryConIte.First;
  while not qryConIte.Eof do
  begin
    COD := qryConIte.FieldByName('codigo').AsInteger;

//    Log_Inclusao(AIndexTrans);
//
//    customedio(AIndexTrans);

    if importaXML = 0 then
    begin
    if Parametro.PRECO_VENDA then
      begin
        try
          begin
            qryConIte.First;

            qryExec.Close;
            qryExec.SQL.Clear;
            qryExec.SQL.Text := 'update produtoeservicoempresa set precocustomedio = :d0 where id = :d1';
            qryExec.ParamByName('d0').AsFloat := rescustomedio; // dm1.Q16.FieldByName('preco'];
            qryExec.ParamByName('d1').AsInteger := qryConIte.FieldByName('codigo').AsInteger;
            qryExec.ExecSQL;

            qryExecutar.Close;
            qryExecutar.SQL.Clear;
            qryExecutar.SQL.Text := 'update produtoeservico set despesas = :despesas , tot_custo = :tot_custo, ipi = :ipi , frete = :frete, icms_st = :icms_st where id = :id';
            qryExecutar.ParamByName('despesas').AsFloat := qryConIte.FieldByName('OUTRAS_DESP_ACRE').AsFloat;
            qryExecutar.ParamByName('tot_custo').AsFloat := qryConIte.FieldByName('preco').AsFloat;
            qryExecutar.ParamByName('ipi').AsFloat := qryConIte.FieldByName('ipi').AsFloat;
            qryExecutar.ParamByName('frete').AsFloat := qryConIte.FieldByName('frete').AsFloat;
            qryExecutar.ParamByName('icms_st').AsFloat := qryConIte.FieldByName('TOT_ICMS_SUB').AsFloat;
            qryExecutar.ParamByName('id').AsInteger := qryConIte.FieldByName('codigo').AsInteger;
            qryExecutar.ExecSQL;

            qryConIte.Next;
          end;

        if qryExec.Transaction.Active then
        qryExec.Transaction.commit;

        if qryExecutar.Transaction.Active then
        qryExecutar.Transaction.commit;

        except
          on e: exception do
          begin
          if qryExec.Transaction.Active then
          qryExec.Transaction.Rollback;

          if qryExecutar.Transaction.Active then
          qryExecutar.Transaction.Rollback;
          messagedlgPT('Erro ao alterar Custo M�dio' + #10#13 + ' Erro: ' + e.Message, mtError, [mbOK], 0);
          end;
        end;
      end;
    end;

    if not parametro.IMPORTA_XML_SEMVALOR then
    begin
      if importaXML = 1 then
        begin
          try
          if PARAMETRO.ALTERAR_PRECO_ATACADO then
            begin
              qryExecutar.Close;
              qryExecutar.SQL.Clear;
              qryExecutar.SQL.Add( 'update produtoeservicoempresa set precocustomedio = :precocustomedio,precocusto = :precocusto, precovenda = :precovenda,  percentual = :percentual, custo_seguranca = :custo_seguranca, atacado = :atacado where id = :id ');
              qryExecutar.ParamByName('precocustomedio').AsFloat := rescustomedio; // dm1.Q16.FieldByName('preco'];
              qryExecutar.ParamByName('precocusto').AsFloat := qryConIte.FieldByName('preco').AsFloat;
              if Parametro.PERCENTUAL_PRECO_VENDA = 0 then
              qryExecutar.ParamByName('precovenda').AsFloat := qryConIte.FieldByName('preco_venda').AsFloat else
              qryExecutar.ParamByName('precovenda').AsFloat := qryConIte.FieldByName('preco').AsFloat + ( (qryConIte.FieldByName('preco').AsFloat /100) * parametro.PERCENTUAL_PRECO_VENDA );
              if Parametro.PERCENTUAL_PRECO_VENDA = 0 then
              qryExecutar.ParamByName('percentual').AsFloat := qryConIte.FieldByName('margem').AsFloat else
              qryExecutar.ParamByName('percentual').AsFloat := qryConIte.FieldByName('margem').AsFloat;
              qryExecutar.ParamByName('atacado').AsFloat := qryConIte.FieldByName('atacado').AsFloat;
              qryExecutar.ParamByName('custoseguranca').AsFloat := qryConIte.FieldByName('preco').AsFloat;
              qryExecutar.ParamByName('id').AsInteger := qryConIte.FieldByName('codigo').AsInteger;
              qryExecutar.ExecSQL;
            end
            else
            begin
              qryExecutar.Close;
              qryExecutar.SQL.Clear;
              qryExecutar.SQL.Add( 'update produtoeservicoempresa set precocustomedio = :precocustomedio,precocusto = :precocusto, precovenda = :precovenda,  percentual = :percentual, custo_seguranca = :custo_seguranca where id = :id ');
              qryExecutar.ParamByName('precocustomedio').AsFloat := rescustomedio; // dm1.Q16.FieldByName('preco'];
              qryExecutar.ParamByName('precocusto').AsFloat := qryConIte.FieldByName('preco').AsFloat;
              if Parametro.PERCENTUAL_PRECO_VENDA = 0 then
              qryExecutar.ParamByName('precovenda').AsFloat := qryConIte.FieldByName('preco_venda').AsFloat else
              qryExecutar.ParamByName('precovenda').AsFloat := qryConIte.FieldByName('preco').AsFloat + ( (qryConIte.FieldByName('preco').AsFloat /100) * parametro.PERCENTUAL_PRECO_VENDA );
              if Parametro.PERCENTUAL_PRECO_VENDA = 0 then
              qryExecutar.ParamByName('percentual').AsFloat := qryConIte.FieldByName('margem').AsFloat else
              qryExecutar.ParamByName('percentual').AsFloat := qryConIte.FieldByName('margem').AsFloat;
              qryExecutar.ParamByName('custoseguranca').AsFloat := qryConIte.FieldByName('preco').AsFloat;
              qryExecutar.ParamByName('id').AsInteger := qryConIte.FieldByName('codigo').AsInteger;
              qryExecutar.ExecSQL;
            end;

          qryExecutar.Close;
          qryExecutar.SQL.Clear;
          qryExecutar.SQL.Text := 'update produtoeservico set despesas = :despesas , tot_custo = :tot_custo, ipi = :ipi , frete = :frete, icms_st = :icms_st where id = :id';
          qryExecutar.ParamByName('despesas').AsFloat := qryConIte.FieldByName('OUTRAS_DESP_ACRE').AsFloat;
          qryExecutar.ParamByName('tot_custo').AsFloat := qryConIte.FieldByName('preco').AsFloat; //qryConIte.FieldByName('TOT_CUSTO').AsFloat;
          qryExecutar.ParamByName('ipi').AsFloat := qryConIte.FieldByName('ipi').AsFloat;
          qryExecutar.ParamByName('frete').AsFloat := qryConIte.FieldByName('frete').AsFloat;
          qryExecutar.ParamByName('icms_st').AsFloat := qryConIte.FieldByName('TOT_ICMS_SUB').AsFloat;
          qryExecutar.ParamByName('id').AsInteger := qryConIte.FieldByName('codigo').AsInteger;
          qryExecutar.ExecSQL;

          qryConIte.Next;

          if qryExecutar.Transaction.Active then
          qryExecutar.Transaction.Commit;
          except
            on e: exception do
            begin
            if qryExecutar.Transaction.Active then
            qryExecutar.Transaction.Rollback;
            messagedlgPT('Erro ao alterar Custo M�dio/Custo/Venda/Percentual' + #10#13 + ' Erro: ' + e.Message, mtError, [mbOK], 0);
            end;
          end;
        end;
    end;
  end;
end;

procedure TFentped.Dados_Estoque_Importa(AIndexTrans: Integer);
begin
  qryConIte.Close;
  qryConIte.SQL.Clear;
  qryConIte.SQL.Text := 'select * from itecompras where nota = :nota and cancelado = 0 and emissao =:emissao and fornecedor = :fornecedor ';
  if numero_nota = 0 then
  qryConIte.ParamByName('nota').AsString := numero
  else
  qryConIte.ParamByName('nota').AsString := IntToStr(numero_nota);
  qryConIte.ParamByName('fornecedor').AsInteger := StrToInt(edit2.Text);
  qryConIte.ParamByName('emissao').AsDate := DateTimePicker1.Date;
  qryConIte.Open;

  qryConIte.First;

  while not qryConIte.Eof do
  begin
    COD := qryConIte.FieldByName('codigo').AsInteger;

    try
      qryLog.Close;
      qryLog.SQL.Clear;
      qryLog.SQL.Text := 'insert into log ( tipo, data, hora, operador, codpro, qtd, situacao, nota, status, cnpj_loja) values (:d0, :d1, :d2, :d3, :d4, :d5, :d6, :d7, :d8, :d9)';
      qryLog.Params[0].AsString := trim(copy(Fentped.Caption, 1, 150));
      qryLog.Params[1].AsDate := now;
      qryLog.Params[2].AsTime := now;
      qryLog.Params[3].AsInteger := GUsuario.Operador;
      qryLog.Params[4].AsInteger := qryConIte.FieldByName('Codigo').AsInteger;  //qryConsulta.FieldByName('codigo').AsInteger;
      qryLog.Params[5].AsFloat := qryConIte.FieldByName('qtd').AsFloat;  //qryConsulta.FieldByName('QTD').AsFloat;
      qryLog.Params[6].AsString := 'INCLUSAO';
      qryLog.Params[7].AsString := trim(Edit1.Text);
      qryLog.Params[8].AsString := 'E';
      qryLog.Params[9].AsString := GEmitente.CPFCNPJ;
      qryLog.ExecSQL;

      rescustomedio := 0;
      estoqueatual := 0;
      customedioatual := 0;
      qtdcomprada := 0;
      precocompra := 0;

      qryEstoque.Close;
      qryEstoque.SQL.Clear;
      qryEstoque.SQL.Text := 'select produtoeservicoempresa.precocustomedio, produtoempresa.quantidade from produtoeservicoempresa, produtoempresa where produtoempresa.id = produtoeservicoempresa.id and produtoempresa.id = :d0';
      qryEstoque.Params[0].AsInteger := COD;
      if AIndexTrans > 0 then
        qryEstoque.Transaction := DM1.GetTransaction(AIndexTrans);
      qryEstoque.Open;

      customedioatual := qryEstoque.FieldByName('precocustomedio').AsFloat; // Values['precocustomedio'];

      estoqueatual := qryEstoque.FieldByName('quantidade').AsFloat; // .FieldByName('quantidade'];

      qtdcomprada := qryConIte.FieldByName('qtd').AsFloat;

      precocompra := qryConIte.FieldByName('preco').AsFloat; //qryConsulta.FieldByName('preco').AsFloat; // .FieldByName('preco'];

      if (estoqueatual + qtdcomprada) > 0 then
        rescustomedio := ((estoqueatual * customedioatual) + (qtdcomprada * precocompra)) / (estoqueatual + qtdcomprada);

    if not parametro.IMPORTA_XML_SEMVALOR then
      begin
        if parametro.ALTERAR_PRECO_ATACADO then
          begin
            qryExecutar.Close;
            qryExecutar.SQL.Clear;
            qryExecutar.SQL.Text := 'update produtoeservicoempresa set precocustomedio = :precocustomedio,precocusto = :precocusto, precovenda = :precovenda,  percentual = :percentual, custo_seguranca = :custo_seguranca, atacado = :atacado where id = :id';
            qryExecutar.ParamByName('precocustomedio').AsFloat := rescustomedio; // dm1.Q16.FieldByName('preco'];
            qryExecutar.ParamByName('precocusto').AsFloat := qryConIte.FieldByName('preco').AsFloat;
            if Parametro.PERCENTUAL_PRECO_VENDA = 0 then
            qryExecutar.ParamByName('precovenda').AsFloat := qryConIte.FieldByName('preco_venda').AsFloat else
            qryExecutar.ParamByName('precovenda').AsFloat := qryConIte.FieldByName('preco').AsFloat + ( (qryConIte.FieldByName('preco').AsFloat /100) * parametro.PERCENTUAL_PRECO_VENDA );
            if Parametro.PERCENTUAL_PRECO_VENDA = 0 then
            qryExecutar.ParamByName('percentual').AsFloat := qryConIte.FieldByName('margem').AsFloat else
            qryExecutar.ParamByName('percentual').AsFloat := qryConIte.FieldByName('margem').AsFloat;
            qryExecutar.ParamByName('atacado').AsFloat := qryConIte.FieldByName('atacado').AsFloat;
            qryExecutar.ParamByName('custo_seguranca').AsFloat := qryConIte.FieldByName('preco').AsFloat;
            qryExecutar.ParamByName('id').AsInteger := qryConIte.FieldByName('codigo').AsInteger;
            qryExecutar.ExecSQL;
          end
          else
          begin
            qryExecutar.Close;
            qryExecutar.SQL.Clear;
            qryExecutar.SQL.Text := 'update produtoeservicoempresa set precocustomedio = :precocustomedio,precocusto = :precocusto, precovenda = :precovenda,  percentual = :percentual, custo_seguranca = :custo_seguranca where id = :id';
            qryExecutar.ParamByName('precocustomedio').AsFloat := rescustomedio;
            qryExecutar.ParamByName('precocusto').AsFloat := qryConIte.FieldByName('preco').AsFloat;
            if Parametro.PERCENTUAL_PRECO_VENDA = 0 then
            qryExecutar.ParamByName('precovenda').AsFloat := qryConIte.FieldByName('preco_venda').AsFloat else
            qryExecutar.ParamByName('precovenda').AsFloat := qryConIte.FieldByName('preco').AsFloat + ( (qryConIte.FieldByName('preco').AsFloat /100) * parametro.PERCENTUAL_PRECO_VENDA );
            if Parametro.PERCENTUAL_PRECO_VENDA = 0 then
            qryExecutar.ParamByName('percentual').AsFloat := qryConIte.FieldByName('margem').AsFloat else
            qryExecutar.ParamByName('percentual').AsFloat := qryConIte.FieldByName('margem').AsFloat;
            qryExecutar.ParamByName('custo_seguranca').AsFloat := qryConIte.FieldByName('preco').AsFloat;
            qryExecutar.ParamByName('id').AsInteger := qryConIte.FieldByName('codigo').AsInteger;
            qryExecutar.ExecSQL;          
          end;
      end;

    qryExecutar.Close;
    qryExecutar.SQL.Clear;
    qryExecutar.SQL.Text := 'update produtoeservicoempresa set precocustomedio = :d0 where id = :d1';
    qryExecutar.ParamByName('d0').AsFloat := rescustomedio;
    qryExecutar.ParamByName('d1').AsInteger := qryConIte.FieldByName('codigo').AsInteger;
    qryExecutar.ExecSQL;

    qryExecutar.Close;
    qryExecutar.SQL.Clear;
    qryExecutar.SQL.Text := 'update produtoeservico set despesas = :despesas , tot_custo = :tot_custo, ipi = :ipi , frete = :frete, icms_st = :icms_st where id = :id';
    qryExecutar.ParamByName('despesas').AsFloat := qryConIte.FieldByName('OUTRAS_DESP_ACRE').AsFloat;
    qryExecutar.ParamByName('tot_custo').AsFloat := qryConIte.FieldByName('preco').AsFloat;
    qryExecutar.ParamByName('ipi').AsFloat := qryConIte.FieldByName('ipi').AsFloat;
    qryExecutar.ParamByName('frete').AsFloat := qryConIte.FieldByName('frete').AsFloat;
    qryExecutar.ParamByName('icms_st').AsFloat := qryConIte.FieldByName('TOT_ICMS_SUB').AsFloat;
    qryExecutar.ParamByName('id').AsInteger := qryConIte.FieldByName('codigo').AsInteger;
    qryExecutar.ExecSQL;

    qryConIte.Next;

    if qryExecutar.Transaction.Active then
    qryExecutar.Transaction.Commit;

    if qryLOG.Transaction.Active then
    qryLog.Transaction.Commit;
    except
      on e: exception do
      begin
      if qryExecutar.Transaction.Active then
      qryExecutar.Transaction.Rollback;

      if qryLOG.Transaction.Active then
      qryLog.Transaction.Rollback;

      messagedlgPT('Erro ao alterar Custo M�dio/Custo/Venda/Percentual' + #10#13 + ' Erro: ' + e.Message, mtError, [mbOK], 0);
      end;
    end;
  end;
end;


procedure TFentped.Dados_Estoque_Preco(AIndexTrans: Integer);
begin
  qryConIte.Close;
  qryConIte.SQL.Clear;
  qryConIte.SQL.Text := 'select * from itecompras where nota = :nota and cancelado = 0 and emissao =:emissao and fornecedor = :fornecedor ';
  if numero_nota = 0 then
  qryConIte.ParamByName('nota').AsString := numero
  else
  qryConIte.ParamByName('nota').AsString := IntToStr(numero_nota);
  qryConIte.ParamByName('fornecedor').AsInteger := StrToInt(edit2.Text);
  qryConIte.ParamByName('emissao').AsDate := DateTimePicker1.Date;
  qryConIte.Open;

  qryConIte.First;

  COD := qryConIte.FieldByName('codigo').AsInteger;

  try
    while not qryConIte.Eof do
      begin
        qryLog.Close;
        qryLog.SQL.Clear;
        qryLog.SQL.Text := 'insert into log ( tipo, data, hora, operador, codpro, qtd, situacao, nota, status, cnpj_loja) values (:d0, :d1, :d2, :d3, :d4, :d5, :d6, :d7, :d8, :d9)';
        qryLog.Params[0].AsString := trim(copy(Fentped.Caption, 1, 150));
        qryLog.Params[1].AsDate := now;
        qryLog.Params[2].AsTime := now;
        qryLog.Params[3].AsInteger := GUsuario.Operador;
        qryLog.Params[4].AsInteger := qryConIte.FieldByName('Codigo').AsInteger;  //qryConsulta.FieldByName('codigo').AsInteger;
        qryLog.Params[5].AsFloat := qryConIte.FieldByName('qtd').AsFloat;  //qryConsulta.FieldByName('QTD').AsFloat;
        qryLog.Params[6].AsString := 'INCLUSAO';
        qryLog.Params[7].AsString := trim(Edit1.Text);
        qryLog.Params[8].AsString := 'E';
        qryLog.Params[9].AsString := GEmitente.CPFCNPJ;
        qryLog.ExecSQL;

        rescustomedio := 0;
        estoqueatual := 0;
        customedioatual := 0;
        qtdcomprada := 0;
        precocompra := 0;

        qryEstoque.Close;
        qryEstoque.SQL.Clear;
        qryEstoque.SQL.Text := 'select produtoeservicoempresa.precocustomedio, produtoempresa.quantidade from produtoeservicoempresa, produtoempresa where produtoempresa.id = produtoeservicoempresa.id and produtoempresa.id = :d0';
        qryEstoque.Params[0].AsInteger := COD;
        if AIndexTrans > 0 then
          qryEstoque.Transaction := DM1.GetTransaction(AIndexTrans);
        qryEstoque.Open;

        customedioatual := qryEstoque.FieldByName('precocustomedio').AsFloat; // Values['precocustomedio'];

        estoqueatual := qryEstoque.FieldByName('quantidade').AsFloat; // .FieldByName('quantidade'];

        qtdcomprada := qryConIte.FieldByName('qtd').AsFloat;

        precocompra := qryConIte.FieldByName('preco').AsFloat; //qryConsulta.FieldByName('preco').AsFloat; // .FieldByName('preco'];

        if (estoqueatual + qtdcomprada) > 0 then
          rescustomedio := ((estoqueatual * customedioatual) + (qtdcomprada * precocompra)) / (estoqueatual + qtdcomprada);

        qryExecutar.Close;
        qryExecutar.SQL.Clear;
        qryExecutar.SQL.Text := 'update produtoeservicoempresa set precocustomedio = :d0 where id = :d1';
        qryExecutar.ParamByName('d0').AsFloat := rescustomedio; // dm1.Q16.FieldByName('preco'];
        qryExecutar.ParamByName('d1').AsInteger := qryConIte.FieldByName('codigo').AsInteger;
        qryExecutar.ExecSQL;

        qryExecutar.Close;
        qryExecutar.SQL.Clear;
        qryExecutar.SQL.Text := 'update produtoeservico set despesas = :despesas , tot_custo = :tot_custo, ipi = :ipi , frete = :frete, icms_st = :icms_st where id = :id';
        qryExecutar.ParamByName('despesas').AsFloat := qryConIte.FieldByName('OUTRAS_DESP_ACRE').AsFloat;
        qryExecutar.ParamByName('tot_custo').AsFloat := qryConIte.FieldByName('preco').AsFloat;
        qryExecutar.ParamByName('ipi').AsFloat := qryConIte.FieldByName('ipi').AsFloat;
        qryExecutar.ParamByName('frete').AsFloat := qryConIte.FieldByName('frete').AsFloat;
        qryExecutar.ParamByName('icms_st').AsFloat := qryConIte.FieldByName('TOT_ICMS_SUB').AsFloat;
        qryExecutar.ParamByName('id').AsInteger := qryConIte.FieldByName('codigo').AsInteger;
        qryExecutar.ExecSQL;

        if Parametro.PRECO_VENDA then
          begin
            if Parametro.ALTERAR_PRECO_ATACADO then
              begin
                qryExecutar.Close;
                qryExecutar.SQL.Clear;
                qryExecutar.SQL.Text := 'update produtoeservicoempresa set precocustomedio = :precocustomedio,precocusto = :precocusto, precovenda = :precovenda,  percentual = :percentual, atacado = :atacado, custo_seguranca = :custo_seguranca where id = :id';
                qryExecutar.ParamByName('precocustomedio').AsFloat := rescustomedio;
                qryExecutar.ParamByName('precocusto').AsFloat := qryConIte.FieldByName('preco').AsFloat;
                if Parametro.PERCENTUAL_PRECO_VENDA <> 0 then
                qryExecutar.ParamByName('precovenda').AsFloat := qryConIte.FieldByName('preco').AsFloat + ( (qryConIte.FieldByName('preco').AsFloat /100) * parametro.PERCENTUAL_PRECO_VENDA ) else
                qryExecutar.ParamByName('precovenda').AsFloat := qryConIte.FieldByName('preco_venda').AsFloat;
                if Parametro.PERCENTUAL_PRECO_VENDA <> 0 then
                qryExecutar.ParamByName('percentual').AsFloat := ( ( (qryConIte.FieldByName('preco_venda').AsFloat / qryConIte.FieldByName('preco').AsFloat) * 100 ) - 100);
                qryExecutar.ParamByName('atacado').AsFloat := qryConIte.FieldByName('atacado').AsFloat;
                qryExecutar.ParamByName('custo_seguranca').AsFloat := qryConIte.FieldByName('preco').AsFloat;
                qryExecutar.ParamByName('id').AsInteger := qryConIte.FieldByName('codigo').AsInteger;
                qryExecutar.ExecSQL;
              end
              else
              begin
                qryExecutar.Close;
                qryExecutar.SQL.Clear;
                qryExecutar.SQL.Text := 'update produtoeservicoempresa set precocustomedio = :precocustomedio,precocusto = :precocusto, precovenda = :precovenda,  percentual = :percentual, custo_seguranca = :custo_seguranca where id = :id';
                qryExecutar.ParamByName('precocustomedio').AsFloat := rescustomedio;
                qryExecutar.ParamByName('precocusto').AsFloat := qryConIte.FieldByName('preco').AsFloat;
                if Parametro.PERCENTUAL_PRECO_VENDA <> 0 then
                qryExecutar.ParamByName('precovenda').AsFloat := qryConIte.FieldByName('preco').AsFloat + ( (qryConIte.FieldByName('preco').AsFloat /100) * parametro.PERCENTUAL_PRECO_VENDA ) else
                qryExecutar.ParamByName('precovenda').AsFloat := qryConIte.FieldByName('preco_venda').AsFloat;
                if Parametro.PERCENTUAL_PRECO_VENDA <> 0 then
                qryExecutar.ParamByName('percentual').AsFloat := ( ( (qryConIte.FieldByName('preco_venda').AsFloat / qryConIte.FieldByName('preco').AsFloat) * 100 ) - 100);
                qryExecutar.ParamByName('custo_seguranca').AsFloat := qryConIte.FieldByName('preco').AsFloat;
                qryExecutar.ParamByName('id').AsInteger := qryConIte.FieldByName('codigo').AsInteger;
                qryExecutar.ExecSQL;              
              end;

            qryExecutar.Close;
            qryExecutar.SQL.Clear;
            qryExecutar.SQL.Text := 'update produtoeservico set margem = :margem, tot_custo = :tot_custo, ultimacompra = :ultimacompra where id = :id';
            if Parametro.PERCENTUAL_PRECO_VENDA = 0 then
            qryExecutar.ParamByName('margem').AsFloat := qryConIte.FieldByName('margem').AsFloat else
            qryExecutar.ParamByName('margem').AsFloat := ( ( (qryConIte.FieldByName('preco_venda').AsFloat / qryConIte.FieldByName('preco').AsFloat) * 100 ) - 100);
            qryExecutar.ParamByName('tot_custo').AsFloat := qryConIte.FieldByName('preco').AsFloat; //+ ( ( qryConIte.FieldByName('preco').AsFloat / 100) * parametro.MARGEM_SEGURANCA);
            qryExecutar.ParamByName('ultimacompra').AsFloat := qryConIte.FieldByName('preco').AsFloat;
            qryExecutar.ParamByName('id').AsFloat := qryConIte.FieldByName('codigo').AsInteger;
            qryExecutar.ExecSQL;

            qryExecutar.Close;
            qryExecutar.SQL.Clear;
            qryExecutar.SQL.Text := 'update produtoempresa set dataultimacompra = :dataultimacompra where id = :id ';
            qryexecutar.ParamByName('dataultimacompra').AsDateTime := now;
            qryexecutar.ParamByName('id').AsInteger := qryConIte.FieldByName('codigo').AsInteger;
            qryExecutar.ExecSQL;

//            if novo = true then
//              begin
//                qrySinal.Close;
//                qrySinal.SQL.Clear;
//                qrySinal.SQL.Add(' update itecompras set sinalm = 1 where nota = :nota and cancelado = 0 and emissao =:emissao and fornecedor = :fornecedor and codigo = :codigo and item = :item ');
//                qrySinal.ParamByName('nota').AsString := IntToStr(numero_nota);
//                qrySinal.ParamByName('fornecedor').AsInteger := StrToInt(edit2.Text);
//                qrySinal.ParamByName('emissao').AsDate := DateTimePicker1.Date;
//                qrySinal.ParamByName('codigo').AsInteger := qryConIte.FieldByName('codigo').AsInteger;
//                qrySinal.ParamByName('item').AsInteger := qryConIte.FieldByName('item').AsInteger;
//                qrySinal.ExecSQL;
//              end;
          end;

        qryConIte.Next;
      end;

      if qrySinal.Transaction.Active then
      qrySinal.Transaction.commit;

      if qryExecutar.Transaction.Active then
      qryExecutar.Transaction.commit;

      if qryLog.Transaction.Active then
      qryLog.Transaction.commit;
    except
      on e: exception do
      begin
      if qrySinal.Transaction.Active then
      qrySinal.Transaction.Rollback;

      if qryExecutar.Transaction.Active then
      qryExecutar.Transaction.Rollback;

      if qryLOG.Transaction.Active then
      qryLog.Transaction.Rollback;

      messagedlgPT('Erro ao alterar Custo M�dio' + #10#13 + ' Erro: ' + e.Message, mtError, [mbOK], 0);
      end;
  end;
end;

procedure TFentped.Gerar_item(AIndexTrans: Integer);
var
itemx : integer;
begin
itemx := 1;
  try
    while not qryConDBgrid.eof do
      begin
        qryExecutar.Close;
        qryexecutar.SQL.Clear;
        qryexecutar.SQL.Add('update itecompras set item = :item where nota = :nota and emissao = :emissao and cancelado = 0 and fornecedor =:fornecedor ');
        qryExecutar.ParamByName('item').AsInteger := itemx;
        qryexecutar.ParamByName('nota').AsString := Trim(Edit1.Text);
        qryexecutar.ParamByName('emissao').AsDate := DateTimePicker1.Date;
        qryExecutar.ParamByName('fornecedor').AsInteger := StrToInt(edit2.text);
//        qryExecutar.Transaction := DM1.GetTransaction(AIndexTrans);
        qryExecutar.ExecSQL;

        itemx := itemx + 1;

        qryConDBgrid.Next;

        if qryExecutar.Transaction.Active then
        qryExecutar.Transaction.Commit;
      end;
  except
      on e: exception do
      begin
      if qryExecutar.Transaction.Active then
      qryExecutar.Transaction.Rollback;
      messagedlgPT('Erro ao gerar Item' + #10#13 + ' Erro: ' + e.Message, mtError, [mbOK], 0);
      end;
  end;
end;

procedure TFentped.Alterar_itens(AIndexTrans: Integer);
begin
  try
  qryExecutar.Close;
  qryExecutar.SQL.Clear;
  qryExecutar.SQL.add(' update itecompras set codigo=:codigo, barras=:barras, saida=:saida, desconto=:desconto, acrescimo=:acrescimo, qtd=:qtd, preco=:preco, total=:total, tot_icms_sub=:tot_icms_sub, icms=:icms, ipi=:ipi, tot_pis=:tot_pis, tot_cofins=:tot_cofins,  ');
  qryExecutar.SQL.Add(' margem=:margem, frete=:frete, cf = :cf, preco_venda=:preco_venda, OUTRAS_DESP_ACRE = :OUTRAS_DESP_ACRE, codcar = :codcar, cest = :cest , un_medida = :un_medida, emissao =:emissao, fornecedor = :fornecedor ');
  qryExecutar.SQL.Add(' where item = :item and nota = :nota ' );
  qryExecutar.ParamByName('codigo').AsInteger := StrToInt(Edit28.Text);
  qryExecutar.ParamByName('barras').AsString := '';
  qryExecutar.ParamByName('saida').AsDate := DateTimePicker2.Date;
  qryExecutar.ParamByName('desconto').AsFloat := 0;
  qryExecutar.ParamByName('acrescimo').AsFloat := 0;
  qryExecutar.ParamByName('qtd').AsFloat := StrToFloat(Edit31.Text);
  qryExecutar.ParamByName('preco').AsFloat := StrToFloat(Edit30.Text);
  qryExecutar.ParamByName('total').AsFloat := StrToFloat(Edit41.Text);
  qryExecutar.ParamByName('tot_icms_sub').AsFloat := StrToFloat(Edit33.Text);
  qryExecutar.ParamByName('icms').AsFloat := StrToFloat(Edit32.Text);
  qryExecutar.ParamByName('ipi').AsFloat := StrToFloat(Edit36.Text);
  qryExecutar.ParamByName('tot_pis').AsFloat := StrToFloat(Edit34.Text);
  qryExecutar.ParamByName('tot_cofins').AsFloat := StrToFloat(Edit35.Text);
  qryExecutar.ParamByName('margem').AsFloat := StrToFloat(Edit39.Text);
  qryExecutar.ParamByName('frete').AsFloat := StrToFloat(Edit37.Text);
  qryExecutar.ParamByName('cf').AsString := Edit38.Text;
  qryExecutar.ParamByName('preco_venda').AsFloat := StrToFloat(Edit43.Text);
  qryExecutar.ParamByName('OUTRAS_DESP_ACRE').AsFloat := StrToFloat(Edit45.Text);
  qryExecutar.ParamByName('codcar').AsInteger := 0;
  qryExecutar.ParamByName('cest').AsString := '0000000';
  qryExecutar.ParamByName('un_medida').AsString := 'UN';
  qryExecutar.ParamByName('emissao').AsDate := DateTimePicker2.Date;
  qryExecutar.ParamByName('fornecedor').AsInteger := StrToInt(Edit2.Text);
  qryExecutar.ParamByName('item').AsInteger := StrToInt(Label56.Caption);
  qryExecutar.ParamByName('nota').AsString := Edit1.Text;

  qryExecutar.Transaction := DM1.GetTransaction(AIndexTrans);
  qryExecutar.ExecSQL;

  if qryExecutar.Transaction.Active then
  qryExecutar.Transaction.Commit;
  except
    on e: exception do
    begin
    if qryExecutar.Transaction.Active then
    qryExecutar.Transaction.Rollback;
    messagedlgPT('Erro ao alterar Item' + #10#13 + ' Erro: ' + e.Message, mtError, [mbOK], 0);
    end;
  end;
end;

procedure TFentped.margem_custo;
var
res, custo , frete , venda : Real;
begin
custo := 0;
frete := 0;
venda := 0;
res := 0;

custo := StrToFloat(edit7.Text);
frete := StrToFloat(edit21.Text);
if StrToFloat(Edit25.Text) <> 0 then
venda := StrToFloat(edit25.Text) else
venda := StrToFloat(edit24.Text);

res := ( ( ( venda / custo ) -1 ) * 100);

Edit23.Text := FormatFloat('0.00', res);
end;

procedure TFentped.retorna_desconto;
var
  v1, v2, v3: real;
  Index: Integer;
begin
  try
    v1 := 0;
    v2 := 0;
    v3 := 0;

    DM1.Q11.Close;
    DM1.Q11.SQL.Clear;
    DM1.Q11.SQL.Text := 'select * from ITECOMPRAS where NOTA = :d0 and fornecedor = :fornecedor and emissao = :emissao';
    DM1.Q11.ParamByName('d0').AsString := Edit1.Text;
    DM1.Q11.ParamByName('fornecedor').AsInteger := StrToInt(Edit2.Text);
    DM1.Q11.ParamByName('emissao').AsDate := DateTimePicker1.Date;
    DM1.Q11.Open;
    try
      index := DM1.StartTransaction;
      DM1.Q11.First;
      while not DM1.Q11.Eof do
      begin
        v1 := DM1.Q11.FieldByName('preco').AsFloat;

        v2 := DM1.Q11.FieldByName('qtd').AsFloat;

        v3 := v1 * v2;

        DM1.q12.Close;
        DM1.q12.SQL.Clear;
        DM1.q12.SQL.Text := 'update ITECOMPRAS set desconto = 0, acrescimo = :d0, total = :d1 where item = :d2 and NOTA = :d3 and fornecedor = :fornecedor and emissao = :emissao';
        DM1.q12.ParamByName('d0').AsFloat := v1;
        DM1.q12.ParamByName('d1').AsFloat := v3;
        DM1.q12.ParamByName('d2').AsInteger := DM1.Q11.FieldByName('item').AsInteger;
        DM1.q12.ParamByName('d3').AsString := DM1.Q11.FieldByName('NOTA').AsString;
        DM1.q12.ParamByName('fornecedor').AsInteger := StrToInt(Edit2.Text);
        DM1.q12.ParamByName('emissao').AsDate := DateTimePicker1.Date;
        DM1.q12.Transaction := DM1.DATA2.Transactions[index];
        DM1.q12.ExecSQL;

        DM1.Q11.Next;

      end;
      DM1.Commit(index);
    except
      DM1.Rollback(index);
      messagedlgPT('Erro: Erro RETORNO_DESCONTO.', mtError, [mbOK], 0);
    end;
    Label21.Caption := 'DESCONTO R$: 0,00';

    Atualiza_Valores;

    messagedlgPT('Descontos Zerados!', mtInformation, [mbOK], 0);
  finally
    DM1.SetTransactions;
  end;
end;




end.
