unit ClsAbastecimento;

interface

uses
  FireDAC.Comp.Client, System.SysUtils, Data.DB, FireDAC.Stan.Param;

type
  { ENTIDADE: Regras de Negócio }
  TAbastecimento = class
  private
    FId: Integer;
    FIdBomba: Integer;
    FData: TDateTime;
    FLitros: Double;
    FValorTotal: Currency;
    FValorImposto: Currency;
    procedure SetValorTotal(const Value: Currency);
  public
    property Id: Integer read FId write FId;
    property IdBomba: Integer read FIdBomba write FIdBomba;
    property Data: TDateTime read FData write FData;
    property Litros: Double read FLitros write FLitros;
    property ValorTotal: Currency read FValorTotal write SetValorTotal;
    property ValorImposto: Currency read FValorImposto;
  end;

  TAbastecimentoDB = class
  private
    FConexao: TFDConnection;
  public
    constructor Create(AConexao: TFDConnection);
    function Inserir(AAbastecimento: TAbastecimento): Boolean;
  end;

implementation

{ TAbastecimento }

procedure TAbastecimento.SetValorTotal(const Value: Currency);
begin
   FValorTotal := Value;
   FValorImposto := FValorTotal * 0.13;
end;

{ TAbastecimentoDB }

constructor TAbastecimentoDB.Create(AConexao: TFDConnection);
begin
   FConexao := AConexao;
end;

function TAbastecimentoDB.Inserir(AAbastecimento: TAbastecimento): Boolean;
var
   lInserir: TFDQuery;
begin
   Result := False;
   lInserir := TFDQuery.Create(nil);
   try
      lInserir.Connection := FConexao;
      lInserir.SQL.Text := 'INSERT INTO ABASTECIMENTO (ID_BOMBA, DATA_ABASTECIMENTO, ' +
                    'QTD_LITROS, VALOR_TOTAL, VALOR_IMPOSTO) ' +
                    'VALUES (:Bomba, :Data, :Litros, :Total, :Imposto)';

      lInserir.ParamByName('Bomba').AsInteger   := AAbastecimento.IdBomba;
      lInserir.ParamByName('Data').AsDateTime   := AAbastecimento.Data;
      lInserir.ParamByName('Litros').AsFloat    := AAbastecimento.Litros;
      lInserir.ParamByName('Total').AsCurrency  := AAbastecimento.ValorTotal;
      lInserir.ParamByName('Imposto').AsCurrency := AAbastecimento.ValorImposto;

      lInserir.ExecSQL;
      Result := True;
   finally
      lInserir.Free;
   end;
end;

end.
