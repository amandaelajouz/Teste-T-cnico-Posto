unit FormAbastecimento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Data.DB, Vcl.StdCtrls,
  Vcl.Grids, Vcl.DBGrids, Vcl.DBCtrls,
  // SUAS UNITS
  DmConexao, ClsAbastecimento,
  // FIREDAC
  FireDAC.Comp.Client, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  Vcl.Mask;

type
  TFormAbastecimento = class(TForm)
    pnlGeral: TPanel;
    DBGrid1: TDBGrid;
    grpConfig: TGroupBox;
    lblBomba: TLabel;
    lblLitros: TLabel;
    lblVlorTotal: TLabel;
    lblImposto: TLabel;
    cbxBomba: TDBLookupComboBox;
    edtLitros: TEdit;
    edtVlorTotal: TEdit;
    btnRegistrar: TButton;
    sqqGrid: TFDQuery;
    dtsGrid: TDataSource;
    sqqBombas: TFDQuery;
    dtsBombas: TDataSource;
    edtImposto: TEdit;

    procedure FormShow(Sender: TObject);
    procedure edtVlorTotalExit(Sender: TObject);
    procedure btnRegistrarClick(Sender: TObject);
    // ADICIONEI ESTA LINHA:
    procedure EditNumericoKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmAbastecimento: TFormAbastecimento;

implementation

{$R *.dfm}

procedure TFormAbastecimento.FormShow(Sender: TObject);
begin
   sqqBombas.Close;
   sqqBombas.Open;

   sqqGrid.Close;
   sqqGrid.Open;

   cbxBomba.KeyValue := Null;
   edtLitros.Clear;
   edtVlorTotal.Clear;
   edtImposto.Clear;
end;

procedure TFormAbastecimento.EditNumericoKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = '.' then
   begin
      Key := ',';
   end;

   if not (Key in ['0'..'9', ',', #8]) then
   begin
      Key := #0;
      Exit;
   end;

   if (Key = ',') and (Pos(',', TEdit(Sender).Text) > 0) then
   begin
      Key := #0;
   end;
end;

procedure TFormAbastecimento.edtVlorTotalExit(Sender: TObject);
var
   lValor: Double;
begin
   if TryStrToFloat(edtVlorTotal.Text, lValor) then
   begin
      edtImposto.Text := FormatFloat('#,##0.00', lValor * 0.13);
   end
   else
   begin
      edtImposto.Clear;
   end;
end;

procedure TFormAbastecimento.btnRegistrarClick(Sender: TObject);
var
   lAbastecimento: TAbastecimento;
   lAbastecimentoDB: TAbastecimentoDB;
begin
   if cbxBomba.KeyValue = Null then
   begin
      ShowMessage('Por favor, selecione uma bomba!');
      cbxBomba.SetFocus;
      Exit;
   end;

   if (edtLitros.Text = '') or (edtVlorTotal.Text = '') then
   begin
      ShowMessage('Preencha os litros e o valor total!');
      Exit;
   end;

   lAbastecimento := TAbastecimento.Create;
   lAbastecimentoDB := TAbastecimentoDB.Create(dtmConexao.FDConnection1);

   try
      lAbastecimento.IdBomba    := cbxBomba.KeyValue;
      lAbastecimento.Data       := Now;
      lAbastecimento.Litros     := StrToFloat(edtLitros.Text);
      lAbastecimento.ValorTotal := StrToFloat(edtVlorTotal.Text);

      edtImposto.Text := FormatFloat('#,##0.00', lAbastecimento.ValorImposto);

      if lAbastecimentoDB.Inserir(lAbastecimento) then
      begin
        ShowMessage('Abastecimento registrado com sucesso!');

        sqqGrid.Close;
        sqqGrid.Open;

         cbxBomba.KeyValue := Null;
         edtLitros.Clear;
         edtVlorTotal.Clear;
         edtImposto.Clear;
         cbxBomba.SetFocus;
      end
      else
      begin
         ShowMessage('Erro ao gravar no banco de dados.');
      end;

   finally
      lAbastecimento.Free;
      lAbastecimentoDB.Free;
   end;
end;

end.
