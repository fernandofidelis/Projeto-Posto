unit uCadBomba;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, uModeloCad, Vcl.StdCtrls,
  System.Generics.Collections, Vcl.ExtCtrls, uBomba, uDAO.Tanque, uTanque;

type
  TfrmCadBomba = class(TfrmModeloCad)
    edtNumero: TEdit;
    lblTanque: TLabel;
    lblNumero: TLabel;
    cbTanque: TComboBox;
    procedure btnSalvarClick(Sender: TObject);
  private
    function ValidaCampos(): Boolean;
  public
    procedure InicializaDados(pBomba: TBomba; pListaTanques: TObjectList<TTanque>);
    procedure CarregarTanques(pBomba: TBomba; pListaTanques: TObjectList<TTanque>);
  end;

var
  frmCadBomba: TfrmCadBomba;

implementation

{$R *.dfm}

{ TfrmCadBomba }

procedure TfrmCadBomba.btnSalvarClick(Sender: TObject);
begin
  inherited;
  if Not ValidaCampos() then
    Exit;

  Close;
  ModalResult := mrOk;
end;

procedure TfrmCadBomba.CarregarTanques(pBomba: TBomba; pListaTanques: TObjectList<TTanque>);
var
  lTanque: TTanque;
  lIdSelecionado: Integer;
begin
  cbTanque.Items.BeginUpdate;
  try
    cbTanque.Clear;

    for lTanque in pListaTanques do
      cbTanque.Items.AddObject(
        Format('%s (%.0f L)', [lTanque.TipoCombustivel, lTanque.CapacidadeLitros]),
        lTanque);

    cbTanque.ItemIndex := -1;
    if (Assigned(pBomba) and Assigned(pBomba.Tanque)) then
    begin
      lIdSelecionado := pBomba.Tanque.IdTanque;
      for var I := 0 to cbTanque.Items.Count - 1 do
        if (TTanque(cbTanque.Items.Objects[I]).IdTanque = lIdSelecionado) then
        begin
          cbTanque.ItemIndex := I;
          Break;
        end;
    end;
  finally
    cbTanque.Items.EndUpdate;
  end;
end;

procedure TfrmCadBomba.InicializaDados(pBomba: TBomba; pListaTanques: TObjectList<TTanque>);
begin
  if (pBomba <> Nil) then
    edtNumero.Text:= IntToStr(pBomba.NumeroBomba);

  CarregarTanques(pBomba, pListaTanques)
end;

function TfrmCadBomba.ValidaCampos: Boolean;
begin
  Result := True;
  if (edtNumero.Text = EmptyStr) then
  begin
    ShowMessage('Número da Bomba');
    edtNumero.SetFocus;
    Exit(False);
  end;

  if (cbTanque.ItemIndex = -1) then
  begin
    ShowMessage('Tanque vonculado');
    cbTanque.SetFocus;
    Exit(False);
  end;
end;

end.
