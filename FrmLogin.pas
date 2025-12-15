unit FrmLogin;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Mask,
  Vcl.DBCtrls, Vcl.Imaging.pngimage,ClsUsuario, DmConexao;

type
  TFormLogin = class(TForm)
    Image1: TImage;
    pnlLogin: TPanel;
    lblUsuario: TLabel;
    lbl: TLabel;
    btnEntrar: TButton;
    btnCadastrar: TButton;
    edtUsuario: TEdit;
    edtSenha: TEdit;
    procedure btnEntrarClick(Sender: TObject);
    procedure btnCadastrarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormLogin: TFormLogin;

implementation

{$R *.dfm}

procedure TFormLogin.btnCadastrarClick(Sender: TObject);
var
   lUsuario: TUsuario;
   lUsuarioDB: TUsuarioDB;
begin
   lUsuario := TUsuario.Create;
   lUsuarioDB := TUsuarioDB.Create(dtmConexao.FDConnection1);
   try
      lUsuario.Login := edtUsuario.Text;
      lUsuario.Senha := edtSenha.Text;

      if (lUsuario.Login = '') or (lUsuario.Senha = '') then
      begin
        ShowMessage('Preencha os dados.');
        Exit;
      end;

      if lUsuarioDB.Cadastrar(lUsuario) then
      begin
         ShowMessage('Cadastrado com sucesso!');
      end
      else
      begin
         ShowMessage('Erro ao cadastrar.');
      end;
   finally
      lUsuario.Free;
      lUsuarioDB.Free;
   end;
end;

procedure TFormLogin.btnEntrarClick(Sender: TObject);
var
   lUsuario: TUsuario;
   lUsuarioDB: TUsuarioDB;
begin
   lUsuario := TUsuario.Create;
   lUsuarioDB := TUsuarioDB.Create(dtmConexao.FDConnection1);
   try
      lUsuario.Login := edtUsuario.Text;
      lUsuario.Senha := edtSenha.Text;

      if lUsuarioDB.Autenticar(lUsuario) then
      begin
         Self.ModalResult := mrOk;
      end
      else
      begin
         ShowMessage('Login ou senha inválidos.');
      end;
   finally
      lUsuario.Free;
      lUsuarioDB.Free;
   end;
end;

end.
