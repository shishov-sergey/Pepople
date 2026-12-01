unit DBModule;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.FB,
  FireDAC.Phys.FBDef, FireDAC.VCLUI.Wait, FireDAC.VCLUI.Login, FireDAC.Comp.UI,
  Data.DB, FireDAC.Comp.Client,FireDAC.Stan.Consts, FireDAC.Stan.Param,
  FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Moni.Base, FireDAC.Moni.RemoteClient;

type
  TdmPeople = class(TDataModule)
    FDConnection1: TFDConnection;
    FDGUIxLoginDialog1: TFDGUIxLoginDialog;
    spPeople: TFDStoredProc;
    qContact: TFDQuery;
    qPeopleHist: TFDQuery;
    qContactHist: TFDQuery;
    spContact: TFDStoredProc;
    FDMoniRemoteClientLink1: TFDMoniRemoteClientLink;
    qType: TFDQuery;
    qPeople: TFDQuery;
    mtPeople: TFDMemTable;
    mtContact: TFDMemTable;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
    class var fisConnected: Boolean;
  public
    { Public declarations }
    class property isConnected: Boolean read fisConnected;
  end;

var
  dmPeople: TdmPeople;

implementation
uses Vcl.Forms;
{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TdmPeople.DataModuleCreate(Sender: TObject);
begin
  fisConnected := false;
  FDConnection1.LoginPrompt := True;
  FDConnection1.LoginDialog := FDGUIxLoginDialog1;
  FDGUIxLoginDialog1.LoginRetries := 3;
  with FDConnection1 do begin
    Close;
    with Params do begin
      Add('DriverID=FB');
      Add('Server=localhost');
      Add('Database=C:\data\people.fdb');
      Add('User_Name=SYSDBA');
      Add('Password=masterkey');
      Add('CharacterSet=UTF8');
    end;
    try
      Connected := True;
      fisConnected := Connected;
    except
    on E: EFDException do
      if E.FDCode = er_FD_ClntDbLoginAborted then
      begin
        Exit;
      end
      else
        raise;
    end;
  end;
end;

end.
