unit DmConexao;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.VCLUI.Wait,
  Data.DB, FireDAC.Comp.Client, FireDAC.Phys.FBDef, FireDAC.Comp.UI,
  FireDAC.Phys.IBBase, FireDAC.Phys.FB,FireDAC.DApt;

type
  TdtmConexao = class(TDataModule)
    FDConnection1: TFDConnection;
    FDPhysFBDriverLink1: TFDPhysFBDriverLink;
    FDGUIxWaitCursor1: TFDGUIxWaitCursor;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dtmConexao: TdtmConexao;

implementation

{$R *.dfm}

procedure TdtmConexao.DataModuleCreate(Sender: TObject);
var
   lCaminhoBanco: String;
begin
   FDConnection1.Connected := False;

   try
      FDPhysFBDriverLink1.VendorLib := 'gds32.dll';
   except
      FDPhysFBDriverLink1.VendorLib := 'fbclient.dll';
   end;

   FDConnection1.Params.DriverID := 'FB';
   FDConnection1.Params.UserName := 'SYSDBA';
   FDConnection1.Params.Password := 'masterkey';
   FDConnection1.LoginPrompt     := False;

   lCaminhoBanco := ExtractFilePath(ParamStr(0)) + 'DB\ABCPOSTO.FDB';
   if not FileExists(lCaminhoBanco) then
   begin
       lCaminhoBanco := ExtractFilePath(ParamStr(0)) + '..\..\DB\ABCPOSTO.FDB';
   end;
   FDConnection1.Params.Database := lCaminhoBanco;
end;
end.
