unit uLocTanque;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, uModeloLoc, Data.DB,
  Datasnap.DBClient, Vcl.StdCtrls, Vcl.Grids, Vcl.DBGrids, Vcl.ExtCtrls,
  System.Generics.Collections, uDAO.Tanque, uTanque, System.StrUtils, System.Math,
  System.UITypes;

type
  TfrmLocTanque = class(TfrmModeloLoc)
    cdsDadosID_TANQUE: TIntegerField;
    cdsDadosTIPO_COMBUSTIVEL: TStringField;
    cdsDadosCAPACIDADE_LITROS: TFloatField;
    cdsDadosVALOR: TFloatField;
    cdsDadosESTOQUE: TFloatField;
    procedure FormCreate(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
  protected
    FDao: TDAOTanque;
    FSelecionado: TTanque;
    procedure AtualizarGrid(); override;
    procedure CarregarCampos(pAcao: integer); override;
    procedure OnDataSetFilterRecord(DataSet: TDataSet; var Accept: Boolean); override;
    procedure ShowForm(); override;
    procedure Salvar(); override;
  public
    { Public declarations }
  end;

var
  frmLocTanque: TfrmLocTanque;

implementation

{$R *.dfm}

uses uDMConnection, uConstantes, uUtils, uCadTanque;

procedure TfrmLocTanque.AtualizarGrid;
var
  lLista: TObjectList<TTanque>;
  lTanque: TTanque;
begin
  inherited;
  cdsDados.DisableControls;
  try
    cdsDados.Close;
    cdsDados.CreateDataSet;

    lLista := FDao.List();
    try
      for lTanque in lLista do
      begin
        cdsDados.Append;
        cdsDados.FieldByName('ID_TANQUE').AsInteger       := lTanque.IdTanque;
        cdsDados.FieldByName('TIPO_COMBUSTIVEL').AsString := lTanque.TipoCombustivel;
        cdsDados.FieldByName('CAPACIDADE_LITROS').AsFloat := lTanque.CapacidadeLitros;
        cdsDados.FieldByName('VALOR').AsFloat             := lTanque.Valor;
        cdsDados.FieldByName('ESTOQUE').AsFloat           := lTanque.EstoqueLitros;
        cdsDados.Post;
      end;
    finally
      lLista.Free;
    end;
  finally
    cdsDados.EnableControls;
  end;
end;

procedure TfrmLocTanque.btnExcluirClick(Sender: TObject);
begin
  inherited;
  if MessageDlg('Deseja realmente excluir este tanque?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    CarregarCampos(TACAO.Excluir);
    if Not FDao.Delete(FSelecionado) then
      Exit;
    ShowMessage('Registro excluído com sucesso!');
    AtualizarGrid();
  end;
end;

procedure TfrmLocTanque.CarregarCampos(pAcao: integer);
begin
  inherited;
  FSelecionado.IdTanque :=
    IfThen((pAcao = TACAO.Novo),
           0,
           cdsDados.FieldByName('ID_TANQUE').AsInteger);
  FSelecionado.TipoCombustivel :=
    IfThen((pAcao = TACAO.Novo),
           EmptyStr,
           cdsDados.FieldByName('TIPO_COMBUSTIVEL').AsString);
  FSelecionado.CapacidadeLitros :=
    IfThen((pAcao = TACAO.Novo),
           1,
           cdsDados.FieldByName('CAPACIDADE_LITROS').AsFloat);
  FSelecionado.Valor :=
    IfThen((pAcao = TACAO.Novo),
           1,
           cdsDados.FieldByName('VALOR').AsFloat);
  FSelecionado.EstoqueLitros :=
    IfThen((pAcao = TACAO.Novo),
           1,
           cdsDados.FieldByName('ESTOQUE').AsFloat);
end;

procedure TfrmLocTanque.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if Assigned(FSelecionado) then
    FSelecionado.Free;
end;

procedure TfrmLocTanque.FormCreate(Sender: TObject);
begin
  FSelecionado := TTanque.Create;
  FDao := TDAOTanque.Create(DMConexao.Connection);
  inherited;
end;

procedure TfrmLocTanque.OnDataSetFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
  FCampoProcura := ['ID_TANQUE','TIPO_COMBUSTIVEL','CAPACIDADE_LITROS'];
  inherited;
end;

procedure TfrmLocTanque.Salvar;
var
  lTanque: TTanque;
begin
  inherited;
  lTanque := TTanque.Create;
  try
    lTanque.TipoCombustivel := Trim(FSelecionado.TipoCombustivel);
    lTanque.CapacidadeLitros:= FSelecionado.CapacidadeLitros;
    lTanque.Valor           := FSelecionado.Valor;

    if (FSelecionado.IdTanque > 0) then
    begin
      lTanque.IdTanque := FSelecionado.IdTanque;
      FDao.Update(lTanque);
    end
    else
      FDao.Insert(lTanque);

    AtualizarGrid;
    ShowMessage('Registro salvo com sucesso!');
  finally
    lTanque.Free;
  end;
end;

procedure TfrmLocTanque.ShowForm;
var
  lFrm: TfrmCadTanque;
begin
  inherited;
  lFrm := TfrmCadTanque.Create(Self);
  try
    lFrm.InicializaDados(FSelecionado);
    lFrm.ShowModal;
    if (lFrm.ModalResult = mrOk) then
    begin
      FSelecionado.TipoCombustivel := lFrm.edtTipoCombustivel.Text;
      FSelecionado.CapacidadeLitros:= lFrm.edtCapacidade.Value;
      FSelecionado.Valor           := StrToFloatDef(lFrm.edtValor.Text, 0);
      FSelecionado.EstoqueLitros   := StrToFloatDef(lFrm.edtEstoque.Text, 0);
      Salvar;
    end;
  finally
    lFrm.Free;
  end;
end;

end.
