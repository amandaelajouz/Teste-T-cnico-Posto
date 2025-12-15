program Projeto;

uses
  Vcl.Forms,
  Vcl.Controls,
  Vcl.Themes,
  Vcl.Styles,
  ClsAbastecimento in 'ClsAbastecimento.pas',
  ClsBomba in 'ClsBomba.pas',
  FormAbastecimento in 'FormAbastecimento.pas' {TFormAbastecimento},
  FrmLogin in 'FrmLogin.pas' {FormLogin},
  FrmPrincipal in 'FrmPrincipal.pas' {FormPrincipal},
  ClsUsuario in 'ClsUsuario.pas',
  DmConexao in 'DmConexao.pas' {dtmConexao: TDataModule},
  UnitImpressao in 'UnitImpressao.pas' {FrUnitImpressao},
  FormRelatorio in 'FormRelatorio.pas' {FrmRelatorio};

{$R *.res}

var
  LoginSucesso: Boolean;

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;

  TStyleManager.TrySetStyle('Windows10');

  Application.CreateForm(TdtmConexao, dtmConexao);

  FormLogin := TFormLogin.Create(nil);
  try
     LoginSucesso := (FormLogin.ShowModal = mrOk);
  finally
     FormLogin.Free;
  end;

  if LoginSucesso then
  begin
     Application.CreateForm(TFormPrincipal, FormPrincipal);
     Application.Run;
  end
  else
  begin
     Application.Terminate;
  end;
end.
