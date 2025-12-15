unit ClsBomba;

interface

uses
  FireDAC.Comp.Client, Data.DB;

type
  TBombaDB = class
  private
    FConexao: TFDConnection;
  public
    constructor Create(AConexao: TFDConnection);
    procedure ObterListaBombas(AQuery: TFDQuery);
  end;

implementation

constructor TBombaDB.Create(AConexao: TFDConnection);
begin
   FConexao := AConexao;
end;

procedure TBombaDB.ObterListaBombas(AQuery: TFDQuery);
begin
    AQuery.Connection := FConexao;
    AQuery.SQL.Text := 'SELECT ID, DESCRICAO FROM BOMBA ORDER BY DESCRICAO';
    AQuery.Open;
end;

end.
