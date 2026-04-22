unit CPort;

interface

uses
  Winapi.Windows,
  System.Classes,
  System.SysUtils,
  System.Math;

type
  TBaudRate = (
    br1200,
    br2400,
    br4800,
    br9600,
    br19200,
    br38400,
    br57600,
    br115200
  );

  TDataBits = (
    dbSeven,
    dbEight
  );

  TComParity = (
    prNone,
    prOdd,
    prEven
  );

  TComStopBits = (
    sbOneStopBit,
    sbTwoStopBits
  );

  TComPort = class(TComponent)
  private
    FHandle: THandle;
    FPort: string;
    FBaudRate: TBaudRate;
    FDataBits: TDataBits;
    FParity: TComParity;
    FStopBits: TComStopBits;
    function GetConnected: Boolean;
    function GetInputCount: Integer;
    function GetBaudRateValue: DWORD;
    function GetByteSizeValue: Byte;
    function GetParityValue: Byte;
    function GetStopBitsValue: Byte;
    procedure ConfigurePort;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Open;
    procedure Close;
    procedure Purge;
    procedure WriteStr(const AText: string);
    procedure ReadStr(var AText: string; ACount: Integer);
    property Connected: Boolean read GetConnected;
    property InputCount: Integer read GetInputCount;
  published
    property Port: string read FPort write FPort;
    property BaudRate: TBaudRate read FBaudRate write FBaudRate default br9600;
    property DataBits: TDataBits read FDataBits write FDataBits default dbEight;
    property Parity: TComParity read FParity write FParity default prNone;
    property StopBits: TComStopBits read FStopBits write FStopBits default sbOneStopBit;
  end;

implementation

constructor TComPort.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FHandle := INVALID_HANDLE_VALUE;
  FBaudRate := br9600;
  FDataBits := dbEight;
  FParity := prNone;
  FStopBits := sbOneStopBit;
end;

destructor TComPort.Destroy;
begin
  Close;
  inherited Destroy;
end;

function TComPort.GetConnected: Boolean;
begin
  Result := FHandle <> INVALID_HANDLE_VALUE;
end;

function TComPort.GetBaudRateValue: DWORD;
begin
  case FBaudRate of
    br1200: Result := 1200;
    br2400: Result := 2400;
    br4800: Result := 4800;
    br9600: Result := 9600;
    br19200: Result := 19200;
    br38400: Result := 38400;
    br57600: Result := 57600;
    br115200: Result := 115200;
  else
    Result := 9600;
  end;
end;

function TComPort.GetByteSizeValue: Byte;
begin
  case FDataBits of
    dbSeven: Result := 7;
    dbEight: Result := 8;
  else
    Result := 8;
  end;
end;

function TComPort.GetParityValue: Byte;
begin
  case FParity of
    prEven: Result := EVENPARITY;
    prOdd: Result := ODDPARITY;
  else
    Result := NOPARITY;
  end;
end;

function TComPort.GetStopBitsValue: Byte;
begin
  case FStopBits of
    sbTwoStopBits: Result := TWOSTOPBITS;
  else
    Result := ONESTOPBIT;
  end;
end;

procedure TComPort.ConfigurePort;
var
  DCB: TDCB;
  Timeouts: TCommTimeouts;
begin
  FillChar(DCB, SizeOf(DCB), 0);
  DCB.DCBlength := SizeOf(DCB);
  if not GetCommState(FHandle, DCB) then
    raise Exception.CreateFmt('GetCommState falhou. Erro %d: %s', [GetLastError, SysErrorMessage(GetLastError)]);

  DCB.BaudRate := GetBaudRateValue;
  DCB.ByteSize := GetByteSizeValue;
  DCB.Parity := GetParityValue;
  DCB.StopBits := GetStopBitsValue;

  if not SetCommState(FHandle, DCB) then
    raise Exception.CreateFmt('SetCommState falhou. Erro %d: %s', [GetLastError, SysErrorMessage(GetLastError)]);

  if not SetupComm(FHandle, 4096, 4096) then
    raise Exception.CreateFmt('SetupComm falhou. Erro %d: %s', [GetLastError, SysErrorMessage(GetLastError)]);

  FillChar(Timeouts, SizeOf(Timeouts), 0);
  Timeouts.ReadIntervalTimeout := 30;
  Timeouts.ReadTotalTimeoutConstant := 30;
  Timeouts.ReadTotalTimeoutMultiplier := 0;
  Timeouts.WriteTotalTimeoutConstant := 200;
  Timeouts.WriteTotalTimeoutMultiplier := 5;

  if not SetCommTimeouts(FHandle, Timeouts) then
    raise Exception.CreateFmt('SetCommTimeouts falhou. Erro %d: %s', [GetLastError, SysErrorMessage(GetLastError)]);

  PurgeComm(FHandle, PURGE_RXABORT or PURGE_TXABORT or PURGE_RXCLEAR or PURGE_TXCLEAR);
end;

procedure TComPort.Open;
var
  PortName: string;
begin
  if Connected then
    Close;

  if Trim(FPort) = '' then
    raise Exception.Create('Porta COM não definida.');

  PortName := '\\.\' + Trim(FPort);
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
    raise Exception.CreateFmt('Falha ao abrir %s. Erro %d: %s', [FPort, GetLastError, SysErrorMessage(GetLastError)]);

  try
    ConfigurePort;
  except
    Close;
    raise;
  end;
end;

procedure TComPort.Close;
begin
  if Connected then
  begin
    CloseHandle(FHandle);
    FHandle := INVALID_HANDLE_VALUE;
  end;
end;

procedure TComPort.Purge;
begin
  if Connected then
    PurgeComm(FHandle, PURGE_RXABORT or PURGE_TXABORT or PURGE_RXCLEAR or PURGE_TXCLEAR);
end;

function TComPort.GetInputCount: Integer;
var
  Errors: DWORD;
  Stat: TComStat;
begin
  Result := 0;
  if not Connected then
    Exit;

  if not ClearCommError(FHandle, Errors, @Stat) then
    Exit;

  Result := Stat.cbInQue;
end;

procedure TComPort.ReadStr(var AText: string; ACount: Integer);
var
  Buffer: TBytes;
  ReadBytes: DWORD;
  Chunk: AnsiString;
begin
  AText := '';
  if not Connected then
    Exit;

  if ACount <= 0 then
    Exit;

  SetLength(Buffer, ACount);
  if not ReadFile(FHandle, Buffer[0], ACount, ReadBytes, nil) then
    raise Exception.CreateFmt('ReadFile falhou. Erro %d: %s', [GetLastError, SysErrorMessage(GetLastError)]);

  if ReadBytes = 0 then
    Exit;

  SetString(Chunk, PAnsiChar(@Buffer[0]), ReadBytes);
  AText := string(Chunk);
end;

procedure TComPort.WriteStr(const AText: string);
var
  Payload: AnsiString;
  Written: DWORD;
begin
  if not Connected then
    raise Exception.Create('Porta não está aberta.');

  Payload := AnsiString(AText);
  if Length(Payload) = 0 then
    Exit;

  if not WriteFile(FHandle, Payload[1], Length(Payload), Written, nil) then
    raise Exception.CreateFmt('WriteFile falhou. Erro %d: %s', [GetLastError, SysErrorMessage(GetLastError)]);
end;

end.
