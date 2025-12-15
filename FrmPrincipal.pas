unit FrmPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus, Vcl.Imaging.pngimage,
  Vcl.ExtCtrls,ClsAbastecimento,FormRelatorio;

type
  TFormPrincipal = class(TForm)
    MainMenu1: TMainMenu;
    mmnMovimentacao: TMenuItem;
    mmnRelatorio: TMenuItem;
    mmnSair: TMenuItem;
    Image1: TImage;

    procedure mmnSairClick(Sender: TObject);
    procedure mmnMovimentacaoClick(Sender: TObject);
    procedure mmnRelatorioClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormPrincipal: TFormPrincipal;

implementation

{$R *.dfm}

uses
   FormAbastecimento;

procedure TFormPrincipal.mmnMovimentacaoClick(Sender: TObject);
begin
   FrmAbastecimento := TFormAbastecimento.Create(nil);
   try
      FrmAbastecimento.ShowModal;
   finally
      FrmAbastecimento.Free;
   end;
end;

procedure TFormPrincipal.mmnRelatorioClick(Sender: TObject);
begin
   FrmRelatorio := TFrmRelatorio.Create(nil);
   try
      FrmRelatorio.ShowModal;
   finally
      FrmRelatorio.Free;
   end;
end;

procedure TFormPrincipal.mmnSairClick(Sender: TObject);
begin
   Application.Terminate;
end;


end.
