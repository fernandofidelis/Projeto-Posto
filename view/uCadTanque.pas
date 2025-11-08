unit uCadTanque;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, uModeloCad, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.Samples.Spin, uTanque;

type
  TfrmCadTanque = class(TfrmModeloCad)
    lblTipo: TLabel;
    lblCapacidade: TLabel;
    Label1: TLabel;
    edtTipoCombustivel: TEdit;
    edtCapacidade: TSpinEdit;
    Label2: TLabel;
    edtValor: TEdit;
    Label3: TLabel;
    edtEstoque: TEdit;
    procedure btnSalvarClick(Sender: TObject);
    procedure KeyPressNumerico(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
  private
    function ValidaCampos(): Boolean;
  public
    procedure InicializaDados(pTanque: TTanque);
  end;

var
  frmCadTanque: TfrmCadTanque;

implementation

{$R *.dfm}

uses uUtils, uMain;

procedure TfrmCadTanque.btnSalvarClick(Sender: TObject);
begin
  inherited;
  if Not ValidaCampos() then
    Exit;

  Close;
  ModalResult := mrOk;
  frmMain.MostraEstoqueAtualizado();
end;

procedure TfrmCadTanque.FormCreate(Sender: TObject);
begin
  inherited;
  edtValor.OnKeyPress  := KeyPressNumerico;
  edtEstoque.OnKeyPress:= KeyPressNumerico;
end;

procedure TfrmCadTanque.InicializaDados(pTanque: TTanque);
begin
  if (pTanque <> Nil) then
  begin
    edtTipoCombustivel.Text:= pTanque.TipoCombustivel;
    edtCapacidade.Text     := FloatToStr(pTanque.CapacidadeLitros);
    edtValor.Text          := FloatToStr(pTanque.Valor);
    edtEstoque.Text        := FloatToStr(pTanque.EstoqueLitros);
    if (Trim(pTanque.TipoCombustivel) <> EmptyStr) then
    begin
      edtEstoque.ReadOnly    := True;
      edtEstoque.TabStop     := False;
    end;
  end;
end;

procedure TfrmCadTanque.KeyPressNumerico(Sender: TObject; var Key: Char);
begin
  SomenteNumeros(Sender, Key);
end;

function TfrmCadTanque.ValidaCampos: Boolean;
begin
  Result := True;
  if (edtTipoCombustivel.Text = EmptyStr) then
  begin
    ShowMessage('Tipo de combustivel é obrigatório');
    edtTipoCombustivel.SetFocus;
    Exit(False);
  end;
  if (edtCapacidade.Value = 0) then
  begin
    ShowMessage('Capacidade em litros é obrigatório');
    edtCapacidade.SetFocus;
    Exit(False);
  end;
  if StrToFloatDef(edtEstoque.Text, 0) <= 0 then
  begin
    ShowMessage('Estoque é obrigatório');
    edtEstoque.SetFocus;
    Exit(False);
  end;
  if StrToFloatDef(edtValor.Text, 0) <= 0 then
  begin
    ShowMessage('Valor é obrigatório');
    edtValor.SetFocus;
    Exit(False);
  end;
end;

end.
