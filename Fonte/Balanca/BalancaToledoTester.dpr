program BalancaToledoTester;

uses
  Vcl.Forms,
  uMain in 'uMain.pas' {FrmBalancaTeste};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFrmBalancaTeste, FrmBalancaTeste);
  Application.Run;
end.
