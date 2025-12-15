unit UnitImpressao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, RLReport;

type
  TFrUnitImpressao = class(TForm)
    RLReport1: TRLReport;
    RLBand1: TRLBand;
    edtTitulo: TRLLabel;
    sysInfo: TRLSystemInfo;
    RLBand2: TRLBand;
    RLLabel2: TRLLabel;
    RLLabel3: TRLLabel;
    RLLabel4: TRLLabel;
    RLLabel5: TRLLabel;
    RLBand3: TRLBand;
    edtDate: TRLDBText;
    edtBomba: TRLDBText;
    edtLitros: TRLDBText;
    edtValor: TRLDBText;
    RLBand4: TRLBand;
    edtTotalGeral: TRLLabel;
    RLDBResult1: TRLDBResult;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrUnitImpressao: TFrUnitImpressao;

implementation

{$R *.dfm}

end.
