program MiniErp;

uses
  Vcl.Forms,
  uFrmPrincipal in 'Views\uFrmPrincipal.pas' {FormPrincipal},
  untFuncoes in 'Utils\untFuncoes.pas',
  uDmDados in 'Datamodule\uDmDados.pas' {DataModule1: TDataModule};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TDataModule1, DmDados);
  Application.CreateForm(TFrmPrincipal, FrmPrincipal);
  Application.Run;
end.
