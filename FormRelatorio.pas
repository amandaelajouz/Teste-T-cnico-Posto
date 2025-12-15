unit FormRelatorio;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.ExtCtrls,UnitImpressao,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client,System.DateUtils;

type
  TFrmRelatorio = class(TForm)
    pnlGeral: TPanel;
    lblFiltros: TLabel;
    edtDataInicial: TDateTimePicker;
    lblIntevalo: TLabel;
    edtDataFinal: TDateTimePicker;
    btnImprimir: TButton;
    dtsRelatorio: TDataSource;
    qryRelatorio: TFDQuery;
    procedure btnImprimirClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRelatorio: TFrmRelatorio;

implementation

{$R *.dfm}

uses DmConexao;

procedure TFrmRelatorio.btnImprimirClick(Sender: TObject);
begin
   qryRelatorio.Close;
   qryRelatorio.SQL.Clear;
   qryRelatorio.SQL.Add('SELECT ');
   qryRelatorio.SQL.Add('  A.DATA_ABASTECIMENTO,');
   qryRelatorio.SQL.Add('  B.DESCRICAO AS BOMBA,');
   qryRelatorio.SQL.Add('  A.QTD_LITROS,');
   qryRelatorio.SQL.Add('  A.VALOR_TOTAL');
   qryRelatorio.SQL.Add('FROM ABASTECIMENTO A');
   qryRelatorio.SQL.Add('INNER JOIN BOMBA B ON B.ID = A.ID_BOMBA');
   qryRelatorio.SQL.Add('WHERE A.DATA_ABASTECIMENTO BETWEEN :DataIni AND :DataFim');
   qryRelatorio.SQL.Add('ORDER BY A.DATA_ABASTECIMENTO');

   qryRelatorio.ParamByName('DataIni').AsDateTime := StartOfTheDay(edtDataInicial.Date);
   qryRelatorio.ParamByName('DataFim').AsDateTime := EndOfTheDay(edtDataFinal.Date);

   qryRelatorio.Open;

   if qryRelatorio.IsEmpty then
   begin
      ShowMessage('Nenhum registro encontrado neste período.');
      Exit;
   end;

   FrUnitImpressao := TFrUnitImpressao.Create(nil);
   try
      FrUnitImpressao.RLReport1.DataSource := dtsRelatorio;

      FrUnitImpressao.edtDate.DataSource := dtsRelatorio;
      FrUnitImpressao.edtDate.DataField  := 'DATA_ABASTECIMENTO';

      FrUnitImpressao.edtBomba.DataSource := dtsRelatorio;
      FrUnitImpressao.edtBomba.DataField  := 'BOMBA';

      FrUnitImpressao.edtLitros.DataSource := dtsRelatorio;
      FrUnitImpressao.edtLitros.DataField  := 'QTD_LITROS';

      FrUnitImpressao.edtValor.DataSource := dtsRelatorio;
      FrUnitImpressao.edtValor.DataField  := 'VALOR_TOTAL';

      FrUnitImpressao.RLReport1.PreviewModal;
   finally
      FrUnitImpressao.Free;
   end;
end;

procedure TFrmRelatorio.FormShow(Sender: TObject);
begin
   edtDataInicial.Date := StartOfTheMonth(Date);
   edtDataFinal.Date   := Date;
end;

end.
