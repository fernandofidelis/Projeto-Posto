unit uDMConnection;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  FireDAC.Phys, FireDAC.Phys.FB, FireDAC.Phys.FBDef, FireDAC.UI.Intf,
  FireDAC.VCLUI.Wait, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async,
  Data.DB;

type
  TdmConexao = class(TDataModule)
  private
    { Private declarations }
    FConnection: TFDConnection;
    FDriverFB: TFDPhysFBDriverLink;
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Conectar();
    property Connection: TFDConnection read FConnection;
  end;

var
  dmConexao: TdmConexao;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

{ TDataModule1 }

procedure TdmConexao.Conectar;
begin
  with FConnection do
  begin
    Params.DriverID := 'FB';
    Params.Database := 'C:\Fortes-Posto\DB\POSTO.FDB';
    Params.UserName := 'SYSDBA';
    Params.Password := 'masterkey';
    Params.Add('CharacterSet=UTF8');
    LoginPrompt := False;
    Connected := True;
  end;
end;

constructor TdmConexao.Create(AOwner: TComponent);
begin
  inherited;
  FDriverFB := TFDPhysFBDriverLink.Create(Self);
  FDriverFB.VendorLib := 'C:\Fortes-Posto\DB\fbclient.dll';

  FConnection := TFDConnection.Create(Self);
  Conectar();
end;

destructor TdmConexao.Destroy;
begin
  if Assigned(FConnection) then
    FConnection.Free;

  inherited;
end;

end.
