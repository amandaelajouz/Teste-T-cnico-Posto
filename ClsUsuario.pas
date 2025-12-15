unit ClsUsuario;

interface

uses
  FireDAC.Comp.Client, System.SysUtils, Data.DB;

type
  TUsuario = class
  private
    FId: Integer;
    FLogin: String;
    FSenha: String;
  public
    property Id: Integer read FId write FId;
    property Login: String read FLogin write FLogin;
    property Senha: String read FSenha write FSenha;
  end;

  TUsuarioDB = class
  private
    FConexao: TFDConnection;
  public
    constructor Create(AConexao: TFDConnection);

    function Autenticar(AUsuario: TUsuario): Boolean;
    function Cadastrar(AUsuario: TUsuario): Boolean;
  end;

implementation

{ TUsuarioDB }

constructor TUsuarioDB.Create(AConexao: TFDConnection);
begin
   FConexao := AConexao;
end;

function TUsuarioDB.Autenticar(AUsuario: TUsuario): Boolean;
var
   lAutenticaUsuario: TFDQuery;
begin
   lAutenticaUsuario := TFDQuery.Create(nil);
   try
      lAutenticaUsuario.Connection := FConexao;

      lAutenticaUsuario.SQL.Text := 'SELECT ID FROM USUARIO WHERE LOGIN = :Login AND SENHA = :Senha';
      lAutenticaUsuario.ParamByName('Login').AsString := AUsuario.Login;
      lAutenticaUsuario.ParamByName('Senha').AsString := AUsuario.Senha;
      lAutenticaUsuario.Open;

      Result := not lAutenticaUsuario.IsEmpty;

      if Result then
      begin
         AUsuario.Id := lAutenticaUsuario.FieldByName('ID').AsInteger;
      end;
   finally
      lAutenticaUsuario.Free;
   end;
end;

function TUsuarioDB.Cadastrar(AUsuario: TUsuario): Boolean;
var
   lCadastraUsuario: TFDQuery;
begin
   Result := False;
   lCadastraUsuario := TFDQuery.Create(nil);
   try
      lCadastraUsuario.Connection := FConexao;
      try
         lCadastraUsuario.SQL.Text := 'INSERT INTO USUARIO (LOGIN, SENHA) VALUES (:Login, :Senha)';
         lCadastraUsuario.ParamByName('Login').AsString := AUsuario.Login;
         lCadastraUsuario.ParamByName('Senha').AsString := AUsuario.Senha;
         lCadastraUsuario.ExecSQL;
         Result := True;
      except
         on E: Exception do
         raise Exception.Create('Erro ao cadastrar usuário: ' + E.Message);
      end;
   finally
      lCadastraUsuario.Free;
   end;
end;

end.
