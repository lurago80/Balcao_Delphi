unit uMain;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  Winapi.ShellAPI,
  System.SysUtils,
  System.Variants,
  System.Classes,
  System.RegularExpressions,
  System.Math,
  System.DateUtils,
  System.StrUtils,
  System.TypInfo,
  System.Rtti,
  System.IOUtils,
  Registry,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.ComCtrls,
  Vcl.Clipbrd
  {$IFDEF HAS_ACBR}
  , ACBrBAL
  {$ENDIF}
  {$IFDEF HAS_CPORT}
  , CPort
  {$ENDIF}
  ;

type
  ESerialError = class(Exception);

  TSerialScale = class
  private
    FHandle: THandle;
    function GetIsOpen: Boolean;
  public
    constructor Create;
    destructor Destroy; override;
    procedure Open(const APort: string; ABaud, ADataBits: Integer; AParity: Char; AStopBits: Integer);
    procedure Close;
    procedure Purge;
    function ReadAvailable: string;
    procedure WriteText(const AText: string);
    property IsOpen: Boolean read GetIsOpen;
  end;

  TFrmBalancaTeste = class(TForm)
    pnlTop: TPanel;
    lblPorta: TLabel;
    cbPorta: TComboBox;
    lblBaud: TLabel;
    cbBaud: TComboBox;
    lblDataBits: TLabel;
    cbDataBits: TComboBox;
    lblParity: TLabel;
    cbParity: TComboBox;
    lblStopBits: TLabel;
    cbStopBits: TComboBox;
    lblPreset: TLabel;
    cbPreset: TComboBox;
    btnAplicarPreset: TButton;
    btnAtualizarPortas: TButton;
    btnConectar: TButton;
    btnDesconectar: TButton;
    pnlCommand: TPanel;
    lblComando: TLabel;
    edtComando: TEdit;
    btnEnviar: TButton;
    chkCR: TCheckBox;
    chkLF: TCheckBox;
    btnLimparLog: TButton;
    lblPesoAtual: TLabel;
    lblPesoValor: TLabel;
    mmLog: TMemo;
    StatusBar1: TStatusBar;
    TimerLeitura: TTimer;
    btnLerUmaVez: TButton;
    btnDiagnostico: TButton;
    btnExportarLog: TButton;
    btnCopiarLog: TButton;
    btnRelatorio: TButton;
    btnTesteRapido: TButton;
    btnAbrirPasta: TButton;
    SaveDialogLog: TSaveDialog;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnAtualizarPortasClick(Sender: TObject);
    procedure btnConectarClick(Sender: TObject);
    procedure btnDesconectarClick(Sender: TObject);
    procedure btnEnviarClick(Sender: TObject);
    procedure TimerLeituraTimer(Sender: TObject);
    procedure btnLimparLogClick(Sender: TObject);
    procedure btnLerUmaVezClick(Sender: TObject);
    procedure btnDiagnosticoClick(Sender: TObject);
    procedure btnExportarLogClick(Sender: TObject);
    procedure btnCopiarLogClick(Sender: TObject);
    procedure btnAplicarPresetClick(Sender: TObject);
    procedure btnRelatorioClick(Sender: TObject);
    procedure btnTesteRapidoClick(Sender: TObject);
    procedure btnAbrirPastaClick(Sender: TObject);
  private
    FSerial: TSerialScale;
    FLastRxBuffer: string;
    FACBrPanel: TPanel;
    FACBrModeloLabel: TLabel;
    FACBrModeloCombo: TComboBox;
    FACBrAtivarBtn: TButton;
    FACBrDesativarBtn: TButton;
    FACBrLerBtn: TButton;
    FACBrTimer: TTimer;
    FACBrAtivo: Boolean;
    FACBrSemPesoWarned: Boolean;
    FCPortPanel: TPanel;
    FCPortAtivarBtn: TButton;
    FCPortDesativarBtn: TButton;
    FCPortLerBtn: TButton;
    FCPortTimer: TTimer;
    FCPortAtivo: Boolean;
    FLastDiagFound: Boolean;
    FLastDiagBestPort: string;
    FLastDiagBestBaud: Integer;
    FLastDiagBestDataBits: Integer;
    FLastDiagBestParity: Char;
    FLastDiagBestStopBits: Integer;
    FLastDiagTryCount: Integer;
    FLastDiagHitCount: Integer;
    FLastDiagAt: TDateTime;
    FLastReadingMode: string;
    FLastReadingAt: TDateTime;
    FLastReadingPort: string;
    {$IFDEF HAS_ACBR}
    FACBrBal: TACBrBAL;
    {$ENDIF}
    {$IFDEF HAS_CPORT}
    FCPort: TComPort;
    {$ENDIF}
    procedure AddLog(const AText: string);
    procedure UpdateStatus(const AText: string);
    procedure RefreshComPorts;
    function BuildCommandText: string;
    procedure ProcessIncoming(const ARaw: string; const ASource: string = 'Serial WinAPI');
    function TryExtractWeight(const AText: string; out AWeight: Double): Boolean;
    procedure SetConnectedUI(AConnected: Boolean);
    procedure RunAutoDiagnostic(AAutoSaveFiles: Boolean = False);
    function ReadResponseWindow(AMaxMs: Integer): string;
    procedure ApplyPreset(const APresetName: string);
    function BuildTechnicalReportText(AIncludeLog: Boolean): string;
    function AutoSaveDiagnosticFiles: string;
    function GetCurrentActiveMode: string;
    procedure BuildCPortUI;
    procedure CPortAtivarClick(Sender: TObject);
    procedure CPortDesativarClick(Sender: TObject);
    procedure CPortLerPesoClick(Sender: TObject);
    procedure CPortTimerTimer(Sender: TObject);
    procedure SetCPortUI(AAtivo: Boolean);
    {$IFDEF HAS_CPORT}
    function CPortTrySetEnumProp(const APropName, AValue: string): Boolean;
    function CPortReadAvailable: string;
    {$ENDIF}
    procedure BuildACBrUI;
    procedure ACBrTimerTimer(Sender: TObject);
    procedure ACBrAtivarClick(Sender: TObject);
    procedure ACBrDesativarClick(Sender: TObject);
    procedure ACBrLerPesoClick(Sender: TObject);
    procedure SetACBrUI(AAtivo: Boolean);
    {$IFDEF HAS_ACBR}
    function ACBrTrySetStringProp(const APropName, AValue: string): Boolean;
    function ACBrTrySetEnumProp(const APropName, AValue: string): Boolean;
    function ACBrTrySetIntegerProp(const APropName: string; AValue: Integer): Boolean;
    function ACBrTryGetFloatProp(const APropName: string; out AValue: Double): Boolean;
    function ACBrTryGetStringProp(const APropName: string; out AValue: string): Boolean;
    function ACBrTryInvokePesoMethod(out AValue: Double; out AText: string): Boolean;
    procedure ReadWeightFromACBr;
    {$ENDIF}
  end;

var
  FrmBalancaTeste: TFrmBalancaTeste;

implementation

{$R *.dfm}

const
  C_ACBR_BAL_ENABLED = False;

{ TSerialScale }

constructor TSerialScale.Create;
begin
  inherited Create;
  FHandle := INVALID_HANDLE_VALUE;
end;

destructor TSerialScale.Destroy;
begin
  Close;
  inherited;
end;

function TSerialScale.GetIsOpen: Boolean;
begin
  Result := FHandle <> INVALID_HANDLE_VALUE;
end;

procedure TSerialScale.Open(const APort: string; ABaud, ADataBits: Integer; AParity: Char; AStopBits: Integer);
var
  DCB: TDCB;
  Timeouts: TCommTimeouts;
  PortName: string;
begin
  Close;

  PortName := '\\.\' + Trim(APort);
  FHandle := CreateFile(
    PChar(PortName),
    GENERIC_READ or GENERIC_WRITE,
    0,
    nil,
    OPEN_EXISTING,
    FILE_ATTRIBUTE_NORMAL,
    0
  );

  if FHandle = INVALID_HANDLE_VALUE then
    raise ESerialError.CreateFmt('Falha ao abrir %s. Erro %d: %s', [APort, GetLastError, SysErrorMessage(GetLastError)]);

  FillChar(DCB, SizeOf(DCB), 0);
  DCB.DCBlength := SizeOf(DCB);
  if not GetCommState(FHandle, DCB) then
    raise ESerialError.CreateFmt('GetCommState falhou. Erro %d: %s', [GetLastError, SysErrorMessage(GetLastError)]);

  DCB.BaudRate := ABaud;
  DCB.ByteSize := ADataBits;
  case UpCase(AParity) of
    'E': DCB.Parity := EVENPARITY;
    'O': DCB.Parity := ODDPARITY;
  else
    DCB.Parity := NOPARITY;
  end;

  case AStopBits of
    2: DCB.StopBits := TWOSTOPBITS;
  else
    DCB.StopBits := ONESTOPBIT;
  end;

  if not SetCommState(FHandle, DCB) then
    raise ESerialError.CreateFmt('SetCommState falhou. Erro %d: %s', [GetLastError, SysErrorMessage(GetLastError)]);

  if not SetupComm(FHandle, 4096, 4096) then
    raise ESerialError.CreateFmt('SetupComm falhou. Erro %d: %s', [GetLastError, SysErrorMessage(GetLastError)]);

  FillChar(Timeouts, SizeOf(Timeouts), 0);
  Timeouts.ReadIntervalTimeout := 30;
  Timeouts.ReadTotalTimeoutConstant := 30;
  Timeouts.ReadTotalTimeoutMultiplier := 0;
  Timeouts.WriteTotalTimeoutConstant := 200;
  Timeouts.WriteTotalTimeoutMultiplier := 5;

  if not SetCommTimeouts(FHandle, Timeouts) then
    raise ESerialError.CreateFmt('SetCommTimeouts falhou. Erro %d: %s', [GetLastError, SysErrorMessage(GetLastError)]);

  Purge;
end;

procedure TSerialScale.Close;
begin
  if IsOpen then
  begin
    CloseHandle(FHandle);
    FHandle := INVALID_HANDLE_VALUE;
  end;
end;

procedure TSerialScale.Purge;
begin
  if IsOpen then
    PurgeComm(FHandle, PURGE_RXABORT or PURGE_TXABORT or PURGE_RXCLEAR or PURGE_TXCLEAR);
end;

function TSerialScale.ReadAvailable: string;
var
  Errors: DWORD;
  Stat: TComStat;
  ToRead, ReadBytes: DWORD;
  Buffer: TBytes;
  Chunk: AnsiString;
begin
  Result := '';
  if not IsOpen then
    Exit;

  if not ClearCommError(FHandle, Errors, @Stat) then
    Exit;

  if Stat.cbInQue = 0 then
    Exit;

  repeat
    ToRead := Min(Stat.cbInQue, 1024);
    SetLength(Buffer, ToRead);

    if not ReadFile(FHandle, Buffer[0], ToRead, ReadBytes, nil) then
      raise ESerialError.CreateFmt('ReadFile falhou. Erro %d: %s', [GetLastError, SysErrorMessage(GetLastError)]);

    if ReadBytes = 0 then
      Break;

    SetString(Chunk, PAnsiChar(@Buffer[0]), ReadBytes);
    Result := Result + string(Chunk);

    if not ClearCommError(FHandle, Errors, @Stat) then
      Break;
  until Stat.cbInQue = 0;
end;

procedure TSerialScale.WriteText(const AText: string);
var
  Payload: AnsiString;
  Written: DWORD;
begin
  if not IsOpen then
    raise ESerialError.Create('Porta não está aberta.');

  Payload := AnsiString(AText);
  if Length(Payload) = 0 then
    Exit;

  if not WriteFile(FHandle, Payload[1], Length(Payload), Written, nil) then
    raise ESerialError.CreateFmt('WriteFile falhou. Erro %d: %s', [GetLastError, SysErrorMessage(GetLastError)]);
end;

{ TFrmBalancaTeste }

procedure TFrmBalancaTeste.FormCreate(Sender: TObject);
begin
  FSerial := TSerialScale.Create;
  {$IFDEF HAS_ACBR}
  if C_ACBR_BAL_ENABLED then
    FACBrBal := TACBrBAL.Create(Self)
  else
    FACBrBal := nil;
  {$ENDIF}
  {$IFDEF HAS_CPORT}
  FCPort := TComPort.Create(Self);
  {$ENDIF}

  cbBaud.Items.CommaText := '1200,2400,4800,9600,19200,38400,57600,115200';
  cbDataBits.Items.CommaText := '7,8';
  cbParity.Items.CommaText := 'N,E,O';
  cbStopBits.Items.CommaText := '1,2';

  cbBaud.ItemIndex := cbBaud.Items.IndexOf('9600');
  cbDataBits.ItemIndex := cbDataBits.Items.IndexOf('8');
  cbParity.ItemIndex := cbParity.Items.IndexOf('N');
  cbStopBits.ItemIndex := cbStopBits.Items.IndexOf('1');

  chkCR.Checked := True;
  chkLF.Checked := True;

  cbPreset.Items.CommaText :=
    'Toledo 8217 (9600,8,N,1,P,CRLF),' +
    'Toledo legado (4800,7,E,1,P,CRLF),' +
    'Filizola (9600,8,N,1,S,CRLF),' +
    'Urano (9600,8,N,1,P,CRLF),' +
    'Genérico (9600,8,N,1,P,CRLF)';
  cbPreset.ItemIndex := 0;
  ApplyPreset(cbPreset.Text);

  RefreshComPorts;
  SetConnectedUI(False);
  BuildCPortUI;
  SetCPortUI(False);
  BuildACBrUI;
  SetACBrUI(False);
  FLastReadingMode := 'Nenhum';
  FLastReadingAt := 0;
  FLastReadingPort := '';
  FACBrSemPesoWarned := False;
  lblPesoValor.Caption := '---';
  UpdateStatus('Pronto para teste');
end;

procedure TFrmBalancaTeste.FormDestroy(Sender: TObject);
begin
  TimerLeitura.Enabled := False;
  if Assigned(FCPortTimer) then
    FCPortTimer.Enabled := False;
  if Assigned(FACBrTimer) then
    FACBrTimer.Enabled := False;
  {$IFDEF HAS_CPORT}
  if Assigned(FCPort) and FCPort.Connected then
    FCPort.Close;
  FreeAndNil(FCPort);
  {$ENDIF}
  {$IFDEF HAS_ACBR}
  FreeAndNil(FACBrBal);
  {$ENDIF}
  FreeAndNil(FSerial);
end;

procedure TFrmBalancaTeste.btnAtualizarPortasClick(Sender: TObject);
begin
  RefreshComPorts;
end;

procedure TFrmBalancaTeste.btnConectarClick(Sender: TObject);
var
  Baud, DataBits, StopBits: Integer;
  Parity: Char;
begin
  try
    if Trim(cbPorta.Text) = '' then
      raise Exception.Create('Selecione uma porta COM.');

    if FCPortAtivo then
      raise Exception.Create('Desative o modo CPort antes de conectar no modo serial bruto.');

    if FACBrAtivo then
      raise Exception.Create('Desative o modo ACBr antes de conectar no modo serial bruto.');

    Baud := StrToIntDef(cbBaud.Text, 9600);
    DataBits := StrToIntDef(cbDataBits.Text, 8);
    StopBits := StrToIntDef(cbStopBits.Text, 1);

    if cbParity.Text = '' then
      Parity := 'N'
    else
      Parity := UpCase(cbParity.Text[1]);

    FSerial.Open(cbPorta.Text, Baud, DataBits, Parity, StopBits);
    AddLog(Format('Conectado em %s (%d,%d,%s,%d).', [cbPorta.Text, Baud, DataBits, Parity, StopBits]));

    TimerLeitura.Enabled := True;
    SetConnectedUI(True);
    UpdateStatus('Conectado');
  except
    on E: Exception do
    begin
      FSerial.Close;
      AddLog('Falha ao conectar: ' + E.Message);
      UpdateStatus('Falha ao conectar');
      SetConnectedUI(False);
      raise;
    end;
  end;
end;

procedure TFrmBalancaTeste.btnDesconectarClick(Sender: TObject);
begin
  TimerLeitura.Enabled := False;
  FSerial.Close;
  SetConnectedUI(False);
  AddLog('Porta desconectada.');
  UpdateStatus('Desconectado');
end;

procedure TFrmBalancaTeste.btnEnviarClick(Sender: TObject);
var
  Cmd: string;
  LogCmd: string;
begin
  Cmd := BuildCommandText;
  if FCPortAtivo then
    FCPort.WriteStr(Cmd)
  else
    FSerial.WriteText(Cmd);
  LogCmd := StringReplace(Cmd, #13, '<CR>', [rfReplaceAll]);
  LogCmd := StringReplace(LogCmd, #10, '<LF>', [rfReplaceAll]);
  if FCPortAtivo then
    AddLog('TX CPort > ' + LogCmd)
  else
    AddLog('TX > ' + LogCmd);
end;

procedure TFrmBalancaTeste.btnLerUmaVezClick(Sender: TObject);
var
  Raw: string;
begin
  if FCPortAtivo then
  begin
    CPortLerPesoClick(Sender);
    Exit;
  end;

  Raw := FSerial.ReadAvailable;
  if Raw <> '' then
    ProcessIncoming(Raw, 'Serial WinAPI')
  else
    AddLog('Sem dados disponíveis no momento.');
end;

procedure TFrmBalancaTeste.btnDiagnosticoClick(Sender: TObject);
begin
  RunAutoDiagnostic(False);
end;

procedure TFrmBalancaTeste.btnExportarLogClick(Sender: TObject);
var
  FileName: string;
begin
  if mmLog.Lines.Count = 0 then
  begin
    ShowMessage('Não há log para exportar.');
    Exit;
  end;

  SaveDialogLog.Filter := 'Arquivo de texto (*.txt)|*.txt|Todos os arquivos (*.*)|*.*';
  SaveDialogLog.DefaultExt := 'txt';
  SaveDialogLog.FileName := 'balanca_log_' + FormatDateTime('yyyymmdd_hhnnss', Now) + '.txt';

  if not SaveDialogLog.Execute then
    Exit;

  FileName := SaveDialogLog.FileName;
  mmLog.Lines.SaveToFile(FileName, TEncoding.UTF8);
  AddLog('Log exportado para: ' + FileName);
  UpdateStatus('Log exportado');
end;

procedure TFrmBalancaTeste.btnCopiarLogClick(Sender: TObject);
begin
  if mmLog.Lines.Count = 0 then
  begin
    ShowMessage('Não há log para copiar.');
    Exit;
  end;

  Clipboard.AsText := mmLog.Text;
  AddLog('Log copiado para área de transferência.');
  UpdateStatus('Log copiado');
end;

procedure TFrmBalancaTeste.btnAplicarPresetClick(Sender: TObject);
begin
  ApplyPreset(cbPreset.Text);
end;

procedure TFrmBalancaTeste.btnRelatorioClick(Sender: TObject);
var
  ReportText: string;
  FileName: string;
begin
  ReportText := BuildTechnicalReportText(True);

  SaveDialogLog.Filter := 'Relatório técnico (*.txt)|*.txt|Todos os arquivos (*.*)|*.*';
  SaveDialogLog.DefaultExt := 'txt';
  SaveDialogLog.FileName := 'balanca_relatorio_' + FormatDateTime('yyyymmdd_hhnnss', Now) + '.txt';

  if not SaveDialogLog.Execute then
    Exit;

  FileName := SaveDialogLog.FileName;
  TFile.WriteAllText(FileName, ReportText, TEncoding.UTF8);
  AddLog('Relatório salvo em: ' + FileName);
  UpdateStatus('Relatório exportado');
end;

procedure TFrmBalancaTeste.btnTesteRapidoClick(Sender: TObject);
begin
  RunAutoDiagnostic(True);
end;

procedure TFrmBalancaTeste.btnAbrirPastaClick(Sender: TObject);
var
  BaseDir: string;
begin
  BaseDir := TPath.Combine(TPath.GetDocumentsPath, 'BalancaTester');
  ForceDirectories(BaseDir);

  ShellExecute(Handle, 'open', PChar(BaseDir), nil, nil, SW_SHOWNORMAL);
  AddLog('Pasta de autosave aberta: ' + BaseDir);
  UpdateStatus('Pasta de autosave aberta');
end;

procedure TFrmBalancaTeste.TimerLeituraTimer(Sender: TObject);
var
  Raw: string;
begin
  try
    Raw := FSerial.ReadAvailable;
    if Raw <> '' then
      ProcessIncoming(Raw, 'Serial WinAPI');
  except
    on E: Exception do
    begin
      TimerLeitura.Enabled := False;
      FSerial.Close;
      AddLog('Erro na leitura: ' + E.Message);
      UpdateStatus('Erro de comunicação');
      SetConnectedUI(False);
    end;
  end;
end;

procedure TFrmBalancaTeste.btnLimparLogClick(Sender: TObject);
begin
  mmLog.Clear;
end;

procedure TFrmBalancaTeste.AddLog(const AText: string);
begin
  mmLog.Lines.Add(FormatDateTime('hh:nn:ss.zzz', Now) + ' | ' + AText);
  mmLog.SelStart := Length(mmLog.Text);
end;

procedure TFrmBalancaTeste.UpdateStatus(const AText: string);
begin
  StatusBar1.SimpleText := AText;
end;

procedure TFrmBalancaTeste.RefreshComPorts;
var
  Reg: TRegistry;
  Names: TStringList;
  I: Integer;
  CurrentPort: string;
begin
  CurrentPort := cbPorta.Text;
  cbPorta.Items.BeginUpdate;
  try
    cbPorta.Clear;
    Names := TStringList.Create;
    Reg := TRegistry.Create(KEY_READ);
    try
      Reg.RootKey := HKEY_LOCAL_MACHINE;
      if Reg.OpenKeyReadOnly('HARDWARE\DEVICEMAP\SERIALCOMM') then
      begin
        Reg.GetValueNames(Names);
        for I := 0 to Names.Count - 1 do
          cbPorta.Items.Add(Reg.ReadString(Names[I]));
      end;
    finally
      Reg.Free;
      Names.Free;
    end;

    if CurrentPort <> '' then
      cbPorta.ItemIndex := cbPorta.Items.IndexOf(CurrentPort);

    if (cbPorta.ItemIndex < 0) and (cbPorta.Items.Count > 0) then
      cbPorta.ItemIndex := 0;
  finally
    cbPorta.Items.EndUpdate;
  end;

  AddLog(Format('Portas encontradas: %s', [cbPorta.Items.CommaText]));
end;

function TFrmBalancaTeste.BuildCommandText: string;
begin
  Result := edtComando.Text;
  if chkCR.Checked then
    Result := Result + #13;
  if chkLF.Checked then
    Result := Result + #10;
end;

procedure TFrmBalancaTeste.ProcessIncoming(const ARaw: string; const ASource: string = 'Serial WinAPI');
var
  DisplayRaw: string;
  W: Double;
  P: Integer;
  Frame: string;
begin
  DisplayRaw := StringReplace(ARaw, #13, '<CR>', [rfReplaceAll]);
  DisplayRaw := StringReplace(DisplayRaw, #10, '<LF>', [rfReplaceAll]);
  AddLog('RX < ' + DisplayRaw);

  FLastRxBuffer := FLastRxBuffer + ARaw;
  if Length(FLastRxBuffer) > 8192 then
    FLastRxBuffer := Copy(FLastRxBuffer, Length(FLastRxBuffer) - 4096, 4096);

  // Processa somente frames COMPLETOS (terminados por CR).
  // Sem isso, um chunk fragmentado como '00' (sem o '.325' ainda) faz o
  // regex casar '00' → peso zero, sobrescrevendo o display incorretamente.
  while Pos(#13, FLastRxBuffer) > 0 do
  begin
    P := Pos(#13, FLastRxBuffer);
    Frame := Copy(FLastRxBuffer, 1, P - 1);
    Delete(FLastRxBuffer, 1, P);
    // Descarta LF opcional que segue o CR
    if (Length(FLastRxBuffer) > 0) and (FLastRxBuffer[1] = #10) then
      Delete(FLastRxBuffer, 1, 1);

    Frame := Trim(Frame);
    if Frame = '' then
      Continue;

    if TryExtractWeight(Frame, W) then
    begin
      lblPesoValor.Caption := FormatFloat('0.000', W);
      FLastReadingMode := ASource;
      FLastReadingAt := Now;
      FLastReadingPort := cbPorta.Text;
    end;
  end;
  // FLastRxBuffer contém agora apenas o fragmento incompleto ainda sem CR.
end;

function TFrmBalancaTeste.TryExtractWeight(const AText: string; out AWeight: Double): Boolean;
var
  M: TMatch;
  Token: string;
  FS: TFormatSettings;

  function TokenToFloat(const S: string; out V: Double): Boolean;
  begin
    FS.DecimalSeparator := ',';
    Result := TryStrToFloat(StringReplace(S, '.', ',', [rfReplaceAll]), V, FS);
    if not Result then
    begin
      FS.DecimalSeparator := '.';
      Result := TryStrToFloat(StringReplace(S, ',', '.', [rfReplaceAll]), V, FS);
    end;
  end;

begin
  Result := False;
  AWeight := 0;
  FS := TFormatSettings.Create;

  // Tentativa 1: exige parte decimal — evita casar inteiros parciais como '00'
  // que aparecem quando um frame Toledo '00.325' chega fragmentado.
  // Exemplo Toledo: '  00.325' → casa '00.325' → 0,325 kg
  M := TRegEx.Match(AText, '[-+]?\s*\d{1,6}[\.,]\d{1,3}\s*(?:kg|g)?', [roIgnoreCase]);
  if M.Success then
  begin
    Token := Trim(M.Value);
    Token := StringReplace(Token, 'kg', '', [rfIgnoreCase]);
    Token := StringReplace(Token, 'g', '', [rfIgnoreCase]);
    Token := Trim(Token);
    if TokenToFloat(Token, AWeight) then
    begin
      Result := True;
      Exit;
    end;
  end;

  // Tentativa 2: fallback para pesos inteiros (ex: algumas balanças Filizola/Urano)
  M := TRegEx.Match(AText, '[-+]?\s*\d{1,6}\s*(?:kg|g)?', [roIgnoreCase]);
  if not M.Success then
    Exit;

  Token := Trim(M.Value);
  Token := StringReplace(Token, 'kg', '', [rfIgnoreCase]);
  Token := StringReplace(Token, 'g', '', [rfIgnoreCase]);
  Token := Trim(Token);
  Result := TokenToFloat(Token, AWeight);
end;

procedure TFrmBalancaTeste.SetConnectedUI(AConnected: Boolean);
begin
  btnConectar.Enabled := not AConnected;
  btnDesconectar.Enabled := AConnected;
  btnEnviar.Enabled := AConnected;
  btnLerUmaVez.Enabled := AConnected;

  cbPorta.Enabled := not AConnected;
  cbBaud.Enabled := not AConnected;
  cbDataBits.Enabled := not AConnected;
  cbParity.Enabled := not AConnected;
  cbStopBits.Enabled := not AConnected;
  cbPreset.Enabled := not AConnected;
  btnAplicarPreset.Enabled := not AConnected;
end;

function TFrmBalancaTeste.ReadResponseWindow(AMaxMs: Integer): string;
var
  StartTick: Cardinal;
  Chunk: string;
begin
  Result := '';
  StartTick := GetTickCount;
  repeat
    Chunk := FSerial.ReadAvailable;
    if Chunk <> '' then
      Result := Result + Chunk;

    Application.ProcessMessages;
    Sleep(40);
  until (Integer(GetTickCount - StartTick) >= AMaxMs);
end;

procedure TFrmBalancaTeste.RunAutoDiagnostic(AAutoSaveFiles: Boolean = False);
const
  CBauds: array[0..7] of Integer = (1200, 2400, 4800, 9600, 19200, 38400, 57600, 115200);
  CDataBits: array[0..1] of Integer = (7, 8);
  CStopBits: array[0..1] of Integer = (1, 2);
  CParities: array[0..2] of Char = ('N', 'E', 'O');
var
  PrevTimer: Boolean;
  PrevConnected: Boolean;
  I, J, K, L: Integer;
  TryCmd, Resp, RespPrintable: string;
  W: Double;
  BestFound: Boolean;
  BestPort: string;
  BestBaud, BestData, BestStop: Integer;
  BestParity: Char;
  RestoreParity: Char;
  TryCount, HitCount: Integer;
  AutoPath: string;
begin
  if Trim(cbPorta.Text) = '' then
    raise Exception.Create('Selecione uma porta COM antes do diagnóstico.');

  if FCPortAtivo then
    raise Exception.Create('Desative o modo CPort antes de rodar diagnóstico serial.');

  if FACBrAtivo then
    raise Exception.Create('Desative o modo ACBr antes de rodar diagnóstico serial.');

  PrevTimer := TimerLeitura.Enabled;
  TimerLeitura.Enabled := False;
  PrevConnected := FSerial.IsOpen;

  BestFound := False;
  BestPort := cbPorta.Text;
  BestBaud := 0;
  BestData := 0;
  BestStop := 0;
  BestParity := 'N';
  TryCount := 0;
  HitCount := 0;

  TryCmd := BuildCommandText;
  if Trim(edtComando.Text) = '' then
    TryCmd := 'P' + IfThen(chkCR.Checked, #13, '') + IfThen(chkLF.Checked, #10, '');

  AddLog('--- Início diagnóstico automático ---');
  AddLog('Porta alvo: ' + cbPorta.Text);

  btnDiagnostico.Enabled := False;
  try
    if PrevConnected then
      FSerial.Close;

    for I := Low(CBauds) to High(CBauds) do
    begin
      for J := Low(CDataBits) to High(CDataBits) do
      begin
        for K := Low(CParities) to High(CParities) do
        begin
          for L := Low(CStopBits) to High(CStopBits) do
          begin
            Inc(TryCount);
            try
              FSerial.Open(cbPorta.Text, CBauds[I], CDataBits[J], CParities[K], CStopBits[L]);
              FSerial.Purge;
              Sleep(80);
              FSerial.WriteText(TryCmd);
              Resp := ReadResponseWindow(900);

              if Resp <> '' then
              begin
                RespPrintable := StringReplace(Resp, #13, '<CR>', [rfReplaceAll]);
                RespPrintable := StringReplace(RespPrintable, #10, '<LF>', [rfReplaceAll]);

                if TryExtractWeight(Resp, W) then
                begin
                  Inc(HitCount);
                  AddLog(Format('OK [%d,%d,%s,%d] => %s | Peso=%s',
                    [CBauds[I], CDataBits[J], CParities[K], CStopBits[L], RespPrintable, FormatFloat('0.000', W)]));

                  if not BestFound then
                  begin
                    BestFound := True;
                    BestBaud := CBauds[I];
                    BestData := CDataBits[J];
                    BestParity := CParities[K];
                    BestStop := CStopBits[L];
                    lblPesoValor.Caption := FormatFloat('0.000', W);
                  end;
                end
                else
                  AddLog(Format('RX sem peso [%d,%d,%s,%d] => %s',
                    [CBauds[I], CDataBits[J], CParities[K], CStopBits[L], RespPrintable]));
              end
              else
                AddLog(Format('Sem resposta [%d,%d,%s,%d]',
                  [CBauds[I], CDataBits[J], CParities[K], CStopBits[L]]));
            except
              on E: Exception do
                AddLog(Format('Falha [%d,%d,%s,%d]: %s',
                  [CBauds[I], CDataBits[J], CParities[K], CStopBits[L], E.Message]));
            end;

            if FSerial.IsOpen then
              FSerial.Close;
            Application.ProcessMessages;
          end;
        end;
      end;
    end;

    if BestFound then
    begin
      cbBaud.ItemIndex := cbBaud.Items.IndexOf(IntToStr(BestBaud));
      cbDataBits.ItemIndex := cbDataBits.Items.IndexOf(IntToStr(BestData));
      cbParity.ItemIndex := cbParity.Items.IndexOf(string(BestParity));
      cbStopBits.ItemIndex := cbStopBits.Items.IndexOf(IntToStr(BestStop));

      AddLog(Format('>>> Melhor configuração detectada: %s (%d,%d,%s,%d)',
        [BestPort, BestBaud, BestData, string(BestParity), BestStop]));
      AddLog(Format('Tentativas=%d | Acertos com peso=%d', [TryCount, HitCount]));
      UpdateStatus('Diagnóstico concluído com sucesso');
    end
    else
    begin
      AddLog(Format('Nenhuma combinação retornou peso. Tentativas=%d', [TryCount]));
      AddLog('Dica: confirme comando, cabo/adaptador e protocolo da balança.');
      UpdateStatus('Diagnóstico sem leitura válida');
    end;

    FLastDiagAt := Now;
    FLastDiagFound := BestFound;
    FLastDiagBestPort := BestPort;
    FLastDiagBestBaud := BestBaud;
    FLastDiagBestDataBits := BestData;
    FLastDiagBestParity := BestParity;
    FLastDiagBestStopBits := BestStop;
    FLastDiagTryCount := TryCount;
    FLastDiagHitCount := HitCount;

    if AAutoSaveFiles then
    begin
      AutoPath := AutoSaveDiagnosticFiles;
      AddLog('Teste rápido finalizado. Arquivos salvos em: ' + AutoPath);
    end;
  finally
    btnDiagnostico.Enabled := True;

    if PrevConnected then
    begin
      try
        if cbParity.Text <> '' then
          RestoreParity := UpCase(cbParity.Text[1])
        else
          RestoreParity := 'N';

        FSerial.Open(cbPorta.Text,
          StrToIntDef(cbBaud.Text, 9600),
          StrToIntDef(cbDataBits.Text, 8),
          RestoreParity,
          StrToIntDef(cbStopBits.Text, 1));
        TimerLeitura.Enabled := PrevTimer;
        SetConnectedUI(True);
      except
        on E: Exception do
        begin
          SetConnectedUI(False);
          TimerLeitura.Enabled := False;
          AddLog('Não foi possível restaurar conexão após diagnóstico: ' + E.Message);
        end;
      end;
    end;

    AddLog('--- Fim diagnóstico automático ---');
  end;
end;

procedure TFrmBalancaTeste.ApplyPreset(const APresetName: string);
begin
  if Pos('Toledo legado', APresetName) > 0 then
  begin
    cbBaud.ItemIndex := cbBaud.Items.IndexOf('4800');
    cbDataBits.ItemIndex := cbDataBits.Items.IndexOf('7');
    cbParity.ItemIndex := cbParity.Items.IndexOf('E');
    cbStopBits.ItemIndex := cbStopBits.Items.IndexOf('1');
    edtComando.Text := 'P';
    chkCR.Checked := True;
    chkLF.Checked := True;
  end
  else if Pos('Filizola', APresetName) > 0 then
  begin
    cbBaud.ItemIndex := cbBaud.Items.IndexOf('9600');
    cbDataBits.ItemIndex := cbDataBits.Items.IndexOf('8');
    cbParity.ItemIndex := cbParity.Items.IndexOf('N');
    cbStopBits.ItemIndex := cbStopBits.Items.IndexOf('1');
    edtComando.Text := 'S';
    chkCR.Checked := True;
    chkLF.Checked := True;
  end
  else if Pos('Urano', APresetName) > 0 then
  begin
    cbBaud.ItemIndex := cbBaud.Items.IndexOf('9600');
    cbDataBits.ItemIndex := cbDataBits.Items.IndexOf('8');
    cbParity.ItemIndex := cbParity.Items.IndexOf('N');
    cbStopBits.ItemIndex := cbStopBits.Items.IndexOf('1');
    edtComando.Text := 'P';
    chkCR.Checked := True;
    chkLF.Checked := True;
  end
  else
  begin
    cbBaud.ItemIndex := cbBaud.Items.IndexOf('9600');
    cbDataBits.ItemIndex := cbDataBits.Items.IndexOf('8');
    cbParity.ItemIndex := cbParity.Items.IndexOf('N');
    cbStopBits.ItemIndex := cbStopBits.Items.IndexOf('1');
    edtComando.Text := 'P';
    chkCR.Checked := True;
    chkLF.Checked := True;
  end;

  AddLog('Preset aplicado: ' + APresetName);
end;

function TFrmBalancaTeste.BuildTechnicalReportText(AIncludeLog: Boolean): string;
var
  Lines: TStringList;
begin
  Lines := TStringList.Create;
  try
    Lines.Add('Relatório Técnico - Teste de Balança');
    Lines.Add('Data/Hora: ' + FormatDateTime('dd/mm/yyyy hh:nn:ss', Now));
    Lines.Add('');
    Lines.Add('Configuração atual:');
    Lines.Add('  Porta=' + cbPorta.Text);
    Lines.Add('  Baud=' + cbBaud.Text);
    Lines.Add('  DataBits=' + cbDataBits.Text);
    Lines.Add('  Paridade=' + cbParity.Text);
    Lines.Add('  StopBits=' + cbStopBits.Text);
    Lines.Add('  Comando=' + edtComando.Text);
    Lines.Add('  CR=' + BoolToStr(chkCR.Checked, True));
    Lines.Add('  LF=' + BoolToStr(chkLF.Checked, True));
    Lines.Add('  Preset=' + cbPreset.Text);
    Lines.Add('  Modo ativo atual=' + GetCurrentActiveMode);
    Lines.Add('');
    Lines.Add('Última leitura válida:');
    Lines.Add('  Modo=' + FLastReadingMode);
    if FLastReadingPort <> '' then
      Lines.Add('  Porta=' + FLastReadingPort)
    else
      Lines.Add('  Porta=não registrada');
    if FLastReadingAt > 0 then
      Lines.Add('  Data/Hora=' + FormatDateTime('dd/mm/yyyy hh:nn:ss', FLastReadingAt))
    else
      Lines.Add('  Data/Hora=não registrada');
    Lines.Add('');
    if C_ACBR_BAL_ENABLED then
    begin
      {$IFDEF HAS_ACBR}
      Lines.Add('ACBr: habilitado em compilação');
      {$ELSE}
      Lines.Add('ACBr: não habilitado em compilação');
      {$ENDIF}
    end
    else
      Lines.Add('ACBr: desativado para testes (modo CPort)');
    Lines.Add('');
    Lines.Add('Último diagnóstico automático:');
    if FLastDiagAt > 0 then
    begin
      Lines.Add('  Executado em=' + FormatDateTime('dd/mm/yyyy hh:nn:ss', FLastDiagAt));
      Lines.Add('  Tentativas=' + IntToStr(FLastDiagTryCount));
      Lines.Add('  Acertos com peso=' + IntToStr(FLastDiagHitCount));
      Lines.Add('  Leitura válida=' + BoolToStr(FLastDiagFound, True));
      if FLastDiagFound then
        Lines.Add(Format('  Melhor=%s (%d,%d,%s,%d)', [
          FLastDiagBestPort,
          FLastDiagBestBaud,
          FLastDiagBestDataBits,
          string(FLastDiagBestParity),
          FLastDiagBestStopBits]));
    end
    else
      Lines.Add('  Não executado nesta sessão');

    if AIncludeLog then
    begin
      Lines.Add('');
      Lines.Add('Log completo:');
      Lines.AddStrings(mmLog.Lines);
    end;

    Result := Lines.Text;
  finally
    Lines.Free;
  end;
end;

function TFrmBalancaTeste.GetCurrentActiveMode: string;
begin
  if FSerial.IsOpen then
    Exit('Serial WinAPI');

  if FCPortAtivo then
    Exit('CPort');

  if FACBrAtivo then
    Exit('ACBr');

  Result := 'Nenhum';
end;

function TFrmBalancaTeste.AutoSaveDiagnosticFiles: string;
var
  BaseDir: string;
  Stamp: string;
  LogFile: string;
  ReportFile: string;
begin
  BaseDir := TPath.Combine(TPath.GetDocumentsPath, 'BalancaTester');
  ForceDirectories(BaseDir);

  Stamp := FormatDateTime('yyyymmdd_hhnnss', Now);
  LogFile := TPath.Combine(BaseDir, 'balanca_log_' + Stamp + '.txt');
  ReportFile := TPath.Combine(BaseDir, 'balanca_relatorio_' + Stamp + '.txt');

  mmLog.Lines.SaveToFile(LogFile, TEncoding.UTF8);
  TFile.WriteAllText(ReportFile, BuildTechnicalReportText(True), TEncoding.UTF8);

  Result := BaseDir;
end;

procedure TFrmBalancaTeste.BuildCPortUI;
var
  Lbl: TLabel;
begin
  FCPortPanel := TPanel.Create(Self);
  FCPortPanel.Parent := Self;
  FCPortPanel.Align := alTop;
  FCPortPanel.Height := 52;
  FCPortPanel.Caption := '';
  FCPortPanel.BevelOuter := bvNone;

  Lbl := TLabel.Create(FCPortPanel);
  Lbl.Parent := FCPortPanel;
  Lbl.Left := 12;
  Lbl.Top := 18;
  Lbl.Caption := 'CPort (Componente)';

  FCPortAtivarBtn := TButton.Create(FCPortPanel);
  FCPortAtivarBtn.Parent := FCPortPanel;
  FCPortAtivarBtn.Left := 170;
  FCPortAtivarBtn.Top := 12;
  FCPortAtivarBtn.Width := 95;
  FCPortAtivarBtn.Caption := 'CPort Ativar';
  FCPortAtivarBtn.OnClick := CPortAtivarClick;

  FCPortDesativarBtn := TButton.Create(FCPortPanel);
  FCPortDesativarBtn.Parent := FCPortPanel;
  FCPortDesativarBtn.Left := 271;
  FCPortDesativarBtn.Top := 12;
  FCPortDesativarBtn.Width := 110;
  FCPortDesativarBtn.Caption := 'CPort Desativar';
  FCPortDesativarBtn.OnClick := CPortDesativarClick;

  FCPortLerBtn := TButton.Create(FCPortPanel);
  FCPortLerBtn.Parent := FCPortPanel;
  FCPortLerBtn.Left := 387;
  FCPortLerBtn.Top := 12;
  FCPortLerBtn.Width := 105;
  FCPortLerBtn.Caption := 'CPort Ler Peso';
  FCPortLerBtn.OnClick := CPortLerPesoClick;

  FCPortTimer := TTimer.Create(Self);
  FCPortTimer.Interval := 400;
  FCPortTimer.Enabled := False;
  FCPortTimer.OnTimer := CPortTimerTimer;

  {$IFNDEF HAS_CPORT}
  FCPortAtivarBtn.Enabled := False;
  FCPortDesativarBtn.Enabled := False;
  FCPortLerBtn.Enabled := False;
  AddLog('CPort não habilitado nesta compilação. Defina HAS_CPORT para ativar.');
  {$ENDIF}
end;

procedure TFrmBalancaTeste.CPortAtivarClick(Sender: TObject);
var
  Baud, DataBits, StopBits: Integer;
  Parity: Char;
begin
  {$IFDEF HAS_CPORT}
  if FSerial.IsOpen then
  begin
    ShowMessage('Desconecte o modo serial bruto antes de ativar o CPort.');
    Exit;
  end;

  if FACBrAtivo then
  begin
    ShowMessage('Desative o modo ACBr antes de ativar o CPort.');
    Exit;
  end;

  if Trim(cbPorta.Text) = '' then
  begin
    ShowMessage('Selecione uma porta COM para CPort.');
    Exit;
  end;

  try
    Baud := StrToIntDef(cbBaud.Text, 9600);
    DataBits := StrToIntDef(cbDataBits.Text, 8);
    StopBits := StrToIntDef(cbStopBits.Text, 1);
    if cbParity.Text <> '' then
      Parity := UpCase(cbParity.Text[1])
    else
      Parity := 'N';

    CPortTrySetEnumProp('BaudRate', 'br' + IntToStr(Baud));

    case DataBits of
      7: CPortTrySetEnumProp('DataBits', 'dbSeven');
      8: CPortTrySetEnumProp('DataBits', 'dbEight');
    end;

    case Parity of
      'E': CPortTrySetEnumProp('Parity', 'prEven');
      'O': CPortTrySetEnumProp('Parity', 'prOdd');
    else
      CPortTrySetEnumProp('Parity', 'prNone');
    end;

    case StopBits of
      2: CPortTrySetEnumProp('StopBits', 'sbTwoStopBits');
    else
      CPortTrySetEnumProp('StopBits', 'sbOneStopBit');
    end;

    FCPort.Port := cbPorta.Text;
    FCPort.Open;
    SetCPortUI(True);
    FCPortTimer.Enabled := True;
    AddLog(Format('CPort ativo em %s (%d,%d,%s,%d).', [cbPorta.Text, Baud, DataBits, Parity, StopBits]));
    UpdateStatus('CPort conectado');
  except
    on E: Exception do
    begin
      FCPortTimer.Enabled := False;
      SetCPortUI(False);
      AddLog('Falha ao ativar CPort: ' + E.Message);
      UpdateStatus('Falha no CPort');
      ShowMessage('Falha ao ativar CPort: ' + E.Message);
    end;
  end;
  {$ELSE}
  ShowMessage('CPort não habilitado nesta compilação. Defina HAS_CPORT nas opções do projeto.');
  {$ENDIF}
end;

procedure TFrmBalancaTeste.CPortDesativarClick(Sender: TObject);
begin
  {$IFDEF HAS_CPORT}
  FCPortTimer.Enabled := False;
  if Assigned(FCPort) and FCPort.Connected then
    FCPort.Close;
  SetCPortUI(False);
  AddLog('CPort desativado.');
  UpdateStatus('CPort desconectado');
  {$ELSE}
  ShowMessage('CPort não habilitado nesta compilação.');
  {$ENDIF}
end;

procedure TFrmBalancaTeste.CPortLerPesoClick(Sender: TObject);
var
  Cmd: string;
  Raw: string;
  Chunk: string;
  StartTick: Cardinal;
begin
  {$IFDEF HAS_CPORT}
  if not FCPortAtivo then
  begin
    ShowMessage('Ative o CPort antes de ler o peso.');
    Exit;
  end;

  // Pausa o timer para evitar race condition: o timer (400ms) poderia
  // consumir os dados do buffer antes desta leitura manual os capturar.
  FCPortTimer.Enabled := False;
  try
    Cmd := BuildCommandText;
    if Cmd = '' then
      Cmd := 'P' + #13 + #10;

    // Limpa o buffer de entrada antes de enviar o comando,
    // descartando qualquer dado residual de leituras anteriores.
    FCPort.Purge;

    FCPort.WriteStr(Cmd);

    // Aguarda a resposta em uma janela de 300ms, acumulando todos os chunks.
    // Sleep(80) era insuficiente para balancas lentas (até 500ms de latência)
    // e não processa mensagens, congelando a UI desnecessariamente.
    Raw := '';
    StartTick := GetTickCount;
    repeat
      Chunk := CPortReadAvailable;
      if Chunk <> '' then
        Raw := Raw + Chunk;
      Application.ProcessMessages;
      Sleep(20);
    until (Int64(GetTickCount) - Int64(StartTick) >= 300);

    if Raw <> '' then
      ProcessIncoming(Raw, 'CPort')
    else
      AddLog('CPort: sem dados disponíveis no momento (aguardou 300ms).');
  except
    on E: Exception do
    begin
      AddLog('Erro em leitura CPort: ' + E.Message);
      UpdateStatus('Falha no CPort');
      ShowMessage('Erro ao ler via CPort: ' + E.Message);
    end;
  end;

  // Reativa o timer somente se CPort ainda estiver conectado
  if FCPortAtivo and FCPort.Connected then
    FCPortTimer.Enabled := True;
  {$ELSE}
  ShowMessage('CPort não habilitado nesta compilação.');
  {$ENDIF}
end;

procedure TFrmBalancaTeste.CPortTimerTimer(Sender: TObject);
var
  Raw: string;
begin
  {$IFDEF HAS_CPORT}
  if not FCPortAtivo then
    Exit;

  try
    Raw := CPortReadAvailable;
    if Raw <> '' then
      ProcessIncoming(Raw, 'CPort');
  except
    on E: Exception do
    begin
      AddLog('Erro CPort: ' + E.Message);
      FCPortTimer.Enabled := False;
      SetCPortUI(False);
    end;
  end;
  {$ENDIF}
end;

procedure TFrmBalancaTeste.SetCPortUI(AAtivo: Boolean);
begin
  FCPortAtivo := AAtivo;
  if Assigned(FCPortAtivarBtn) then
    FCPortAtivarBtn.Enabled := not AAtivo;
  if Assigned(FCPortDesativarBtn) then
    FCPortDesativarBtn.Enabled := AAtivo;
  if Assigned(FCPortLerBtn) then
    FCPortLerBtn.Enabled := AAtivo;

  // Quando CPort está ativo, habilita btnEnviar e btnLerUmaVez
  // (que delegam para o CPort em btnEnviarClick/btnLerUmaVezClick).
  // SetConnectedUI não é chamado no fluxo CPort, então gerenciamos aqui.
  if AAtivo then
  begin
    btnEnviar.Enabled := True;
    btnLerUmaVez.Enabled := True;
    // Trava configurações de porta enquanto CPort ativo
    cbPorta.Enabled := False;
    cbBaud.Enabled := False;
    cbDataBits.Enabled := False;
    cbParity.Enabled := False;
    cbStopBits.Enabled := False;
    cbPreset.Enabled := False;
    btnAplicarPreset.Enabled := False;
  end
  else if not FSerial.IsOpen then
  begin
    // Só libera controles de porta se o serial bruto também não estiver ativo
    btnEnviar.Enabled := False;
    btnLerUmaVez.Enabled := False;
    cbPorta.Enabled := True;
    cbBaud.Enabled := True;
    cbDataBits.Enabled := True;
    cbParity.Enabled := True;
    cbStopBits.Enabled := True;
    cbPreset.Enabled := True;
    btnAplicarPreset.Enabled := True;
  end;
end;

{$IFDEF HAS_CPORT}
function TFrmBalancaTeste.CPortTrySetEnumProp(const APropName, AValue: string): Boolean;
var
  P: PPropInfo;
begin
  Result := False;
  P := GetPropInfo(FCPort, APropName);
  if not Assigned(P) then
    Exit;

  if P^.PropType^.Kind = tkEnumeration then
  begin
    try
      SetEnumProp(FCPort, P, AValue);
      Result := True;
    except
      Result := False;
    end;
  end;
end;

function TFrmBalancaTeste.CPortReadAvailable: string;
var
  Cnt: Integer;
  Chunk: string;
begin
  Result := '';
  if not FCPort.Connected then
    Exit;

  // Drena todo o buffer em loop — uma única leitura pode perder dados
  // que chegam em múltiplos chunks (ex: baud baixo ou buffer fragmentado)
  repeat
    Cnt := FCPort.InputCount;
    if Cnt <= 0 then
      Break;
    Chunk := '';
    FCPort.ReadStr(Chunk, Cnt);
    if Chunk = '' then
      Break;
    Result := Result + Chunk;
  until False;
end;
{$ENDIF}

procedure TFrmBalancaTeste.BuildACBrUI;
begin
  FACBrPanel := TPanel.Create(Self);
  FACBrPanel.Parent := Self;
  FACBrPanel.Align := alTop;
  FACBrPanel.Height := 52;
  FACBrPanel.Caption := '';
  FACBrPanel.BevelOuter := bvNone;

  FACBrModeloLabel := TLabel.Create(FACBrPanel);
  FACBrModeloLabel.Parent := FACBrPanel;
  FACBrModeloLabel.Left := 12;
  FACBrModeloLabel.Top := 18;
  FACBrModeloLabel.Caption := 'ACBrBAL (inativo)';

  FACBrModeloCombo := TComboBox.Create(FACBrPanel);
  FACBrModeloCombo.Parent := FACBrPanel;
  FACBrModeloCombo.Left := 90;
  FACBrModeloCombo.Top := 14;
  FACBrModeloCombo.Width := 170;
  FACBrModeloCombo.Style := csDropDown;
  FACBrModeloCombo.Items.CommaText := 'balNenhum,balToledo,balFilizola,balUrano';
  FACBrModeloCombo.Text := 'balToledo';

  FACBrAtivarBtn := TButton.Create(FACBrPanel);
  FACBrAtivarBtn.Parent := FACBrPanel;
  FACBrAtivarBtn.Left := 280;
  FACBrAtivarBtn.Top := 12;
  FACBrAtivarBtn.Width := 90;
  FACBrAtivarBtn.Caption := 'ACBr Ativar';
  FACBrAtivarBtn.OnClick := ACBrAtivarClick;

  FACBrDesativarBtn := TButton.Create(FACBrPanel);
  FACBrDesativarBtn.Parent := FACBrPanel;
  FACBrDesativarBtn.Left := 376;
  FACBrDesativarBtn.Top := 12;
  FACBrDesativarBtn.Width := 100;
  FACBrDesativarBtn.Caption := 'ACBr Desativar';
  FACBrDesativarBtn.OnClick := ACBrDesativarClick;

  FACBrLerBtn := TButton.Create(FACBrPanel);
  FACBrLerBtn.Parent := FACBrPanel;
  FACBrLerBtn.Left := 482;
  FACBrLerBtn.Top := 12;
  FACBrLerBtn.Width := 100;
  FACBrLerBtn.Caption := 'ACBr Ler Peso';
  FACBrLerBtn.OnClick := ACBrLerPesoClick;

  FACBrTimer := TTimer.Create(Self);
  FACBrTimer.Interval := 500;
  FACBrTimer.Enabled := False;
  FACBrTimer.OnTimer := ACBrTimerTimer;

  if not C_ACBR_BAL_ENABLED then
  begin
    FACBrModeloCombo.Enabled := False;
    FACBrAtivarBtn.Enabled := False;
    FACBrDesativarBtn.Enabled := False;
    FACBrLerBtn.Enabled := False;
    AddLog('ACBrBAL desativado nesta versão de teste. Utilize o modo CPort.');
  end
  else
  begin
    {$IFNDEF HAS_ACBR}
    FACBrModeloCombo.Enabled := False;
    FACBrAtivarBtn.Enabled := False;
    FACBrDesativarBtn.Enabled := False;
    FACBrLerBtn.Enabled := False;
    AddLog('ACBrBAL não habilitado nesta compilação. Defina HAS_ACBR para ativar.');
    {$ENDIF}
  end;
end;

procedure TFrmBalancaTeste.ACBrTimerTimer(Sender: TObject);
begin
  {$IFDEF HAS_ACBR}
  if FACBrAtivo then
    ReadWeightFromACBr;
  {$ENDIF}
end;

procedure TFrmBalancaTeste.ACBrAtivarClick(Sender: TObject);
begin
  if not C_ACBR_BAL_ENABLED then
  begin
    ShowMessage('ACBrBAL está desativado para este teste. Ative e teste via CPort.');
    Exit;
  end;

  {$IFDEF HAS_ACBR}
  if FCPortAtivo then
  begin
    ShowMessage('Desative o modo CPort antes de ativar o ACBr.');
    Exit;
  end;

  if FSerial.IsOpen then
  begin
    ShowMessage('Desconecte o modo serial bruto antes de ativar o ACBr.');
    Exit;
  end;

  if Trim(cbPorta.Text) = '' then
  begin
    ShowMessage('Selecione uma porta COM para ACBr.');
    Exit;
  end;

  try
    ACBrTrySetStringProp('Porta', cbPorta.Text);
    ACBrTrySetStringProp('Device', cbPorta.Text);
    ACBrTrySetIntegerProp('TimeOut', 2000);
    ACBrTrySetEnumProp('Modelo', Trim(FACBrModeloCombo.Text));

    FACBrBal.Ativar;
    FACBrAtivo := True;
    FACBrSemPesoWarned := False;
    SetACBrUI(True);
    FACBrTimer.Enabled := True;
    AddLog('ACBr ativado na porta ' + cbPorta.Text + '.');
    UpdateStatus('ACBr conectado');
  except
    on E: Exception do
    begin
      FACBrAtivo := False;
      SetACBrUI(False);
      FACBrTimer.Enabled := False;
      AddLog('Falha ao ativar ACBr: ' + E.Message);
      UpdateStatus('Falha no ACBr');
      ShowMessage('Falha ao ativar ACBr: ' + E.Message);
    end;
  end;
  {$ELSE}
  ShowMessage('ACBrBAL não está habilitado nesta compilação. Defina HAS_ACBR nas opções do projeto.');
  {$ENDIF}
end;

procedure TFrmBalancaTeste.ACBrDesativarClick(Sender: TObject);
begin
  {$IFDEF HAS_ACBR}
  FACBrTimer.Enabled := False;
  try
    if Assigned(FACBrBal) then
      FACBrBal.Desativar;
  finally
    FACBrAtivo := False;
    FACBrSemPesoWarned := False;
    SetACBrUI(False);
  end;
  AddLog('ACBr desativado.');
  UpdateStatus('ACBr desconectado');
  {$ELSE}
  ShowMessage('ACBrBAL não está habilitado nesta compilação.');
  {$ENDIF}
end;

procedure TFrmBalancaTeste.ACBrLerPesoClick(Sender: TObject);
begin
  if not C_ACBR_BAL_ENABLED then
  begin
    ShowMessage('Leitura ACBrBAL desativada. Use o botão CPort Ler Peso.');
    Exit;
  end;

  {$IFDEF HAS_ACBR}
  if not FACBrAtivo then
  begin
    ShowMessage('Ative o ACBr antes de ler o peso.');
    Exit;
  end;

  try
    ReadWeightFromACBr;
  except
    on E: Exception do
    begin
      AddLog('Erro em leitura ACBr: ' + E.Message);
      UpdateStatus('Falha no ACBr');
      ShowMessage('Erro ao ler via ACBr: ' + E.Message);
    end;
  end;
  {$ELSE}
  ShowMessage('ACBrBAL não está habilitado nesta compilação.');
  {$ENDIF}
end;

procedure TFrmBalancaTeste.SetACBrUI(AAtivo: Boolean);
begin
  if not C_ACBR_BAL_ENABLED then
    AAtivo := False;

  FACBrAtivo := AAtivo;

  if Assigned(FACBrAtivarBtn) then
    FACBrAtivarBtn.Enabled := not AAtivo;
  if Assigned(FACBrDesativarBtn) then
    FACBrDesativarBtn.Enabled := AAtivo;
  if Assigned(FACBrLerBtn) then
    FACBrLerBtn.Enabled := AAtivo;

  if not C_ACBR_BAL_ENABLED then
  begin
    if Assigned(FACBrModeloCombo) then
      FACBrModeloCombo.Enabled := False;
    if Assigned(FACBrAtivarBtn) then
      FACBrAtivarBtn.Enabled := False;
    if Assigned(FACBrDesativarBtn) then
      FACBrDesativarBtn.Enabled := False;
    if Assigned(FACBrLerBtn) then
      FACBrLerBtn.Enabled := False;
  end;

  if Assigned(cbPorta) then
    cbPorta.Enabled := (not AAtivo) and (not FSerial.IsOpen);
end;

{$IFDEF HAS_ACBR}
function TFrmBalancaTeste.ACBrTrySetStringProp(const APropName, AValue: string): Boolean;
var
  P: PPropInfo;
begin
  Result := False;
  P := GetPropInfo(FACBrBal, APropName);
  if not Assigned(P) then
    Exit;

  if P^.PropType^.Kind in [tkString, tkLString, tkWString, tkUString] then
  begin
    SetStrProp(FACBrBal, P, AValue);
    Result := True;
  end;
end;

function TFrmBalancaTeste.ACBrTrySetEnumProp(const APropName, AValue: string): Boolean;
var
  P: PPropInfo;
begin
  Result := False;
  P := GetPropInfo(FACBrBal, APropName);
  if not Assigned(P) then
    Exit;

  if P^.PropType^.Kind = tkEnumeration then
  begin
    try
      SetEnumProp(FACBrBal, P, AValue);
      Result := True;
    except
      Result := False;
    end;
  end;
end;

function TFrmBalancaTeste.ACBrTrySetIntegerProp(const APropName: string; AValue: Integer): Boolean;
var
  P: PPropInfo;
begin
  Result := False;
  P := GetPropInfo(FACBrBal, APropName);
  if not Assigned(P) then
    Exit;

  if P^.PropType^.Kind in [tkInteger, tkInt64] then
  begin
    SetOrdProp(FACBrBal, P, AValue);
    Result := True;
  end;
end;

function TFrmBalancaTeste.ACBrTryGetFloatProp(const APropName: string; out AValue: Double): Boolean;
var
  P: PPropInfo;
begin
  Result := False;
  AValue := 0;
  P := GetPropInfo(FACBrBal, APropName);
  if not Assigned(P) then
    Exit;

  if P^.PropType^.Kind in [tkFloat, tkInteger, tkInt64] then
  begin
    AValue := GetFloatProp(FACBrBal, P);
    Result := True;
  end;
end;

function TFrmBalancaTeste.ACBrTryGetStringProp(const APropName: string; out AValue: string): Boolean;
var
  P: PPropInfo;
begin
  Result := False;
  AValue := '';
  P := GetPropInfo(FACBrBal, APropName);
  if not Assigned(P) then
    Exit;

  if P^.PropType^.Kind in [tkString, tkLString, tkWString, tkUString] then
  begin
    AValue := GetStrProp(FACBrBal, P);
    Result := True;
  end;
end;

function TFrmBalancaTeste.ACBrTryInvokePesoMethod(out AValue: Double; out AText: string): Boolean;
const
  MethodNames: array[0..5] of string = (
    'LePeso',
    'LerPeso',
    'ObterPeso',
    'SolicitarPeso',
    'UltimoPesoLido',
    'GetPeso'
  );
var
  Ctx: TRttiContext;
  RttiType: TRttiType;
  M: TRttiMethod;
  Ret: TValue;
  I: Integer;
begin
  Result := False;
  AValue := 0;
  AText := '';

  RttiType := Ctx.GetType(FACBrBal.ClassType);
  if not Assigned(RttiType) then
    Exit;

  for I := Low(MethodNames) to High(MethodNames) do
  begin
    M := RttiType.GetMethod(MethodNames[I]);
    if not Assigned(M) then
      Continue;

    if Length(M.GetParameters) <> 0 then
      Continue;

    try
      Ret := M.Invoke(FACBrBal, []);
    except
      Continue;
    end;

    if Ret.IsEmpty then
      Continue;

    if Ret.Kind in [tkFloat, tkInteger, tkInt64] then
    begin
      AValue := Ret.AsExtended;
      Result := True;
      Exit;
    end;

    if Ret.Kind in [tkString, tkLString, tkWString, tkUString] then
    begin
      AText := Trim(Ret.ToString);
      if AText <> '' then
      begin
        if not TryExtractWeight(AText, AValue) then
          AValue := 0;
        Result := True;
        Exit;
      end;
    end;
  end;
end;

procedure TFrmBalancaTeste.ReadWeightFromACBr;
var
  W: Double;
  S: string;
  I: Integer;
const
  FloatProps: array[0..7] of string = (
    'Peso',
    'PesoLido',
    'UltimoPesoLido',
    'UltimoPeso',
    'PesoAtual',
    'PesoBruto',
    'PesoLiquido',
    'Weight'
  );
  StringProps: array[0..6] of string = (
    'StrPeso',
    'PesoStr',
    'UltimoPesoStr',
    'PesoFormatado',
    'PesoTexto',
    'DisplayPeso',
    'WeightStr'
  );
begin
  if not FACBrAtivo then
    Exit;

  try
    for I := Low(FloatProps) to High(FloatProps) do
      if ACBrTryGetFloatProp(FloatProps[I], W) then
      begin
        lblPesoValor.Caption := FormatFloat('0.000', W);
        FLastReadingMode := 'ACBr';
        FLastReadingAt := Now;
        FLastReadingPort := cbPorta.Text;
        FACBrSemPesoWarned := False;
        Exit;
      end;

    for I := Low(StringProps) to High(StringProps) do
      if ACBrTryGetStringProp(StringProps[I], S) then
      begin
        if TryExtractWeight(S, W) then
        begin
          lblPesoValor.Caption := FormatFloat('0.000', W);
          FLastReadingMode := 'ACBr';
          FLastReadingAt := Now;
          FLastReadingPort := cbPorta.Text;
          FACBrSemPesoWarned := False;
        end;
        Exit;
      end;

    if ACBrTryInvokePesoMethod(W, S) then
    begin
      if (W <> 0) or TryExtractWeight(S, W) then
      begin
        lblPesoValor.Caption := FormatFloat('0.000', W);
        FLastReadingMode := 'ACBr';
        FLastReadingAt := Now;
        FLastReadingPort := cbPorta.Text;
        FACBrSemPesoWarned := False;
      end;
      Exit;
    end;

    if not FACBrSemPesoWarned then
    begin
      AddLog('ACBr: sem propriedade/método de peso reconhecido para leitura automática.');
      FACBrSemPesoWarned := True;
    end;
  except
    on E: Exception do
      AddLog('Erro lendo peso via ACBr: ' + E.Message);
  end;
end;
{$ENDIF}

end.
