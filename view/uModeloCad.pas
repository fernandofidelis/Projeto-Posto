unit uModeloCad;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TfrmModeloCad = class(TForm)
    pnlTop: TPanel;
    pnlBottom: TPanel;
    btnSalvar: TButton;
    btnCancelar: TButton;
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmModeloCad: TfrmModeloCad;

implementation

{$R *.dfm}

procedure TfrmModeloCad.btnCancelarClick(Sender: TObject);
begin
  Close;
end;

end.
