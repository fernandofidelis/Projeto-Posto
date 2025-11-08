unit uLocAbastecimento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.Grids, Vcl.DBGrids, Data.DB, Datasnap.DBClient, uAbastecimento, uBomba,
  uTanque, uDAO.Abastecimento, uDAO.Bomba, System.Generics.Collections,
  Vcl.DBCGrids, Vcl.DBCtrls, System.UITypes;

type
  TfrmLocAbastecimento = class(TForm)
    pnlTop: TPanel;
    pnlBottom: TPanel;
    lblLitros: TLabel;
    edtLitros: TEdit;
    lblValorLitro: TLabel;
    edtValorLitro: TEdit;
    lblImposto: TLabel;
    lblValorTotal: TLabel;
    edtImposto: TEdit;
    edtValorTotal: TEdit;
    btnNovo: TButton;
    grdAbast: TDBGrid;
    cdsAbastecimentos: TClientDataSet;
    dsAbastecimentos: TDataSource;
    lblBomba: TLabel;
    dbGridBombas: TDBCtrlGrid;
    dbTxtNumero: TDBText;
    dbTxtTanque: TDBText;
    cdsBombas: TClientDataSet;
    dsBombas: TDataSource;
    Label1: TLabel;
    cdsAbastecimentosID_ABASTECIMENTO: TIntegerField;
    cdsAbastecimentosDATA_HORA: TDateTimeField;
    cdsAbastecimentosID_BOMBA: TIntegerField;
    cdsAbastecimentosQUANTIDADE_LITROS: TFloatField;
    cdsAbastecimentosVALOR_LITRO: TFloatField;
    cdsAbastecimentosIMPOSTO: TFloatField;
    cdsAbastecimentosVALOR_TOTAL: TFloatField;
    cdsAbastecimentosSTATUS: TStringField;
    cdsAbastecimentosNUMERO_BOMBA: TIntegerField;
    cdsAbastecimentosTIPO_COMBUSTIVEL: TStringField;
    btnSalvar: TButton;
    btnCancelar: TButton;
    btnCancelarAbast: TButton;
    cdsBombasID_BOMBA: TIntegerField;
    cdsBombasNUMERO_BOMBA: TIntegerField;
    cdsBombasTIPO_COMBUSTIVEL: TStringField;
    Label2: TLabel;
    edtBomba: TEdit;
    cdsBombasVALOR: TFloatField;
    procedure FormCreate(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure grdAbastecimentosCellClick(Column: TColumn);
    procedure edtLitrosExit(Sender: TObject);
    procedure edtValorLitroExit(Sender: TObject);
    procedure dbGridBombasClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnCancelarAbastClick(Sender: TObject);
    procedure grdAbastDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure dsAbastecimentosDataChange(Sender: TObject; Field: TField);
    procedure KeyPressNumerico(Sender: TObject; var Key: Char);
  private
    FDaoAbast: TDAOAbastecimento;
    FDaoBomba: TDAOBomba;
    FSelecionado: TAbastecimento;
    FListaBombas: TObjectList<TBomba>;
    FBombaSelecionada: TBomba;
    procedure AtualizarGrid;
    procedure LimparCampos;
    procedure CarregarCampos;
    procedure CarregarBombas;
    procedure CalcularTotais;
    procedure ControlaComps(pHabilita: Boolean = True);
    procedure CancelarAbastecimento();
  public
  end;

var
  frmLocAbastecimento: TfrmLocAbastecimento;

implementation

{$R *.dfm}

uses uDMConnection, uUtils, uMain;

procedure TfrmLocAbastecimento.FormCreate(Sender: TObject);
begin
  DMConexao.Conectar;
  FDaoAbast := TDAOAbastecimento.Create(DMConexao.Connection);
  FDaoBomba := TDAOBomba.Create(DMConexao.Connection);
  edtLitros.OnKeyPress    := KeyPressNumerico;
  edtValorLitro.OnKeyPress:= KeyPressNumerico;
  FSelecionado := nil;
  FListaBombas := nil;
  CarregarBombas;
  AtualizarGrid;
  ControlaComps(False);
end;

procedure TfrmLocAbastecimento.FormDestroy(Sender: TObject);
begin
  if Assigned(FListaBombas) then
    FListaBombas.Free;
end;

procedure TfrmLocAbastecimento.btnNovoClick(Sender: TObject);
begin
  LimparCampos;
  ControlaComps();
  edtBomba.Text := 'Selecione uma bomba...';
  edtLitros.SetFocus;
  FSelecionado := nil;
end;

procedure TfrmLocAbastecimento.btnSalvarClick(Sender: TObject);
var
  lAbast: TAbastecimento;
begin
  if (FBombaSelecionada = nil) then
  begin
    ShowMessage('Selecione uma bomba clicando na grade acima.');
    Exit;
  end;

  if (Trim(edtLitros.Text) = EmptyStr) or (Trim(edtValorLitro.Text) = EmptyStr) then
  begin
    ShowMessage('Informe a quantidade de litros e o valor por litro.');
    Exit;
  end;

  lAbast :=
    TAbastecimento.Create(FBombaSelecionada,
                          StrToFloatDef(edtLitros.Text, 0),
                          StrToCurrDef(edtValorLitro.Text, 0));
  try
    if Assigned(FSelecionado) then
    begin
      lAbast.IdAbastecimento := FSelecionado.IdAbastecimento;
      FDaoAbast.Update(lAbast);
    end
    else
      FDaoAbast.Insert(lAbast);

    AtualizarGrid;
    LimparCampos;
    FBombaSelecionada := nil;

    ShowMessage('Abastecimento salvo com sucesso!');
    ControlaComps(False);
    frmMain.MostraEstoqueAtualizado();
  finally
    lAbast.Free;
  end;
end;


procedure TfrmLocAbastecimento.btnCancelarAbastClick(Sender: TObject);
begin
  CancelarAbastecimento();
end;

procedure TfrmLocAbastecimento.btnCancelarClick(Sender: TObject);
begin
  LimparCampos;
  ControlaComps(False);
  FSelecionado := nil;
end;

procedure TfrmLocAbastecimento.grdAbastDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
  if (cdsAbastecimentos.FieldByName('STATUS').AsString = 'CANCELADO') then
  begin
    grdAbast.Canvas.Brush.Color := clRed;
    grdAbast.Canvas.Font.Color := clWhite;
    grdAbast.Canvas.Font.Style := [TFontStyle.fsBold];
  end;
  grdAbast.DefaultDrawColumnCell(Rect, DataCol, Column, State);
end;

procedure TfrmLocAbastecimento.grdAbastecimentosCellClick(Column: TColumn);
begin
  if (not cdsAbastecimentos.IsEmpty) then
  begin
    FSelecionado := TAbastecimento.Create;
    FSelecionado.IdAbastecimento := cdsAbastecimentos.FieldByName('ID_ABASTECIMENTO').AsInteger;
    FSelecionado.QuantidadeLitros:= cdsAbastecimentos.FieldByName('QUANTIDADE_LITROS').AsFloat;
    FSelecionado.ValorLitro      := cdsAbastecimentos.FieldByName('VALOR_LITRO').AsCurrency;
    FSelecionado.DataHora        := cdsAbastecimentos.FieldByName('DATA_HORA').AsDateTime;

    for var lItem := 0 to FListaBombas.Count - 1 do
      if (FListaBombas[lItem].IdBomba = cdsAbastecimentos.FieldByName('ID_BOMBA').AsInteger) then
      begin
        FSelecionado.Bomba := FListaBombas[lItem];
        Break;
      end;

    CarregarCampos;
  end;
end;

procedure TfrmLocAbastecimento.KeyPressNumerico(Sender: TObject; var Key: Char);
begin
  SomenteNumeros(Sender, Key);
end;

procedure TfrmLocAbastecimento.AtualizarGrid;
var
  lLista: TObjectList<TAbastecimento>;
  lAbast: TAbastecimento;
begin
  cdsAbastecimentos.DisableControls;
  try
    cdsAbastecimentos.Close;
    cdsAbastecimentos.CreateDataSet;

    lLista := FDaoAbast.List;
    try
      for lAbast in lLista do
      begin
        cdsAbastecimentos.Append;
        cdsAbastecimentos.FieldByName('ID_ABASTECIMENTO').AsInteger:= lAbast.IdAbastecimento;
        cdsAbastecimentos.FieldByName('DATA_HORA').AsDateTime      := lAbast.DataHora;
        cdsAbastecimentos.FieldByName('ID_BOMBA').AsInteger        := lAbast.Bomba.IdBomba;
        cdsAbastecimentos.FieldByName('NUMERO_BOMBA').AsInteger    := lAbast.Bomba.NumeroBomba;
        cdsAbastecimentos.FieldByName('TIPO_COMBUSTIVEL').AsString := lAbast.Bomba.Tanque.TipoCombustivel;
        cdsAbastecimentos.FieldByName('QUANTIDADE_LITROS').AsFloat := lAbast.QuantidadeLitros;
        cdsAbastecimentos.FieldByName('VALOR_LITRO').AsCurrency    := lAbast.ValorLitro;
        cdsAbastecimentos.FieldByName('IMPOSTO').AsCurrency        := lAbast.Imposto;
        cdsAbastecimentos.FieldByName('VALOR_TOTAL').AsCurrency    := lAbast.ValorTotal;
        cdsAbastecimentos.FieldByName('STATUS').AsString           := lAbast.Status;
        cdsAbastecimentos.Post;
      end;
    finally
      lLista.Free;
    end;
  finally
    cdsAbastecimentos.EnableControls;
  end;
end;

procedure TfrmLocAbastecimento.CarregarBombas;
var
  lBomba: TBomba;
begin
  if Assigned(FListaBombas) then
    FListaBombas.Free;

  cdsBombas.Close;
  cdsBombas.CreateDataSet;

  FListaBombas := FDaoBomba.List;

  for lBomba in FListaBombas do
  begin
    cdsBombas.Append;
    cdsBombas.FieldByName('ID_BOMBA').AsInteger       := lBomba.IdBomba;
    cdsBombas.FieldByName('NUMERO_BOMBA').AsInteger   := lBomba.NumeroBomba;
    cdsBombas.FieldByName('TIPO_COMBUSTIVEL').AsString:= lBomba.Tanque.TipoCombustivel;
    cdsBombas.FieldByName('VALOR').AsFloat            := lBomba.Tanque.Valor;
    cdsBombas.Post;
  end;
end;

procedure TfrmLocAbastecimento.CarregarCampos;
begin
  if Assigned(FSelecionado) then
  begin
    if Assigned(FSelecionado.Bomba) then
      cdsBombas.Locate('ID_BOMBA', FSelecionado.Bomba.IdBomba, []);

    edtLitros.Text      := FloatToStr(FSelecionado.QuantidadeLitros);
    edtValorLitro.Text  := CurrToStr(FSelecionado.ValorLitro);
    edtImposto.Text     := CurrToStr(FSelecionado.Imposto);
    edtValorTotal.Text  := CurrToStr(FSelecionado.ValorTotal);

    FBombaSelecionada := FSelecionado.Bomba;
  end;
end;

procedure TfrmLocAbastecimento.ControlaComps(pHabilita: Boolean);
begin
  dbGridBombas.Enabled    := pHabilita;
  lblLitros.Enabled       := pHabilita;
  edtLitros.Enabled       := pHabilita;
  lblImposto.Enabled      := pHabilita;
  edtImposto.Enabled      := pHabilita;
  lblValorLitro.Enabled   := pHabilita;
  edtValorLitro.Enabled   := pHabilita;
  lblValorTotal.Enabled   := pHabilita;
  edtValorTotal.Enabled   := pHabilita;
  btnSalvar.Enabled       := pHabilita;
  btnCancelar.Enabled     := pHabilita;
  dbGridBombas.Enabled    := pHabilita;
  grdAbast.Enabled        := Not pHabilita;
  btnNovo.Enabled         := Not pHabilita;
  btnCancelarAbast.Enabled:= Not pHabilita;
end;

procedure TfrmLocAbastecimento.dbGridBombasClick(Sender: TObject);
var
  IdSelecionado: Integer;
  lBomba: TBomba;
begin
  if (not cdsBombas.IsEmpty) then
  begin
    IdSelecionado := cdsBombas.FieldByName('ID_BOMBA').AsInteger;
    for lBomba in FListaBombas do
      if (lBomba.IdBomba = IdSelecionado) then
      begin
        FBombaSelecionada := lBomba;
        edtBomba.Text     := IntToStr(lBomba.NumeroBomba) +' - '+ lBomba.Tanque.TipoCombustivel;
        edtValorLitro.Text:= FloatToStr(lBomba.Tanque.Valor);
        edtLitros.SetFocus;
        Break;
      end;
  end;
end;


procedure TfrmLocAbastecimento.dsAbastecimentosDataChange(Sender: TObject;
  Field: TField);
begin
  btnCancelar.Enabled:= (cdsAbastecimentos.FieldByName('STATUS').AsString <> 'CANCELADO');
end;

procedure TfrmLocAbastecimento.LimparCampos;
begin
  edtLitros.Clear;
  edtValorLitro.Clear;
  edtImposto.Clear;
  edtValorTotal.Clear;
  edtBomba.Clear;
  FSelecionado := nil;
  FBombaSelecionada := nil;
  if (cdsBombas.Active and (not cdsBombas.IsEmpty)) then
    cdsBombas.First;

  dbGridBombas.Color := clWindow;
end;

procedure TfrmLocAbastecimento.CalcularTotais;
var
  lLitros, lValorLitro, lValorBruto, lImposto, lTotal: Double;
begin
  if (Trim(edtLitros.Text) = EmptyStr) or (Trim(edtValorLitro.Text) = EmptyStr) then
    Exit;

  lLitros     := StrToFloatDef(edtLitros.Text, 0);
  lValorLitro := StrToCurrDef(edtValorLitro.Text, 0);
  lValorBruto := lLitros * lValorLitro;
  lImposto    := lValorBruto * 0.13;
  lTotal      := lValorBruto + lImposto;
  edtImposto.Text   := FormatCurr('0.00', lImposto);
  edtValorTotal.Text:= FormatCurr('0.00', lTotal);
end;

procedure TfrmLocAbastecimento.CancelarAbastecimento;
begin
  if MessageDlg('Deseja realmente cancelar este abastecimento?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    FDaoAbast.Cancel(cdsAbastecimentos.FieldByName('ID_ABASTECIMENTO').AsInteger);
    AtualizarGrid();
    frmMain.MostraEstoqueAtualizado();
  end;
end;

procedure TfrmLocAbastecimento.edtLitrosExit(Sender: TObject);
begin
  CalcularTotais;
end;

procedure TfrmLocAbastecimento.edtValorLitroExit(Sender: TObject);
begin
  CalcularTotais;
end;

end.