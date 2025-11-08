unit uLocBombas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, uModeloLoc, Data.DB,
  Datasnap.DBClient, Vcl.StdCtrls, Vcl.Grids, Vcl.DBGrids, Vcl.ExtCtrls, uBomba,
  System.Generics.Collections, uDAO.Bomba, uDAO.Tanque, uTanque, System.StrUtils,
  System.Math, System.UITypes;

type
  TfrmLocBombas = class(TfrmModeloLoc)
    cdsDadosID_BOMBA: TIntegerField;
    cdsDadosNUMERO_BOMBA: TIntegerField;
    cdsDadosID_TANQUE: TIntegerField;
    cdsDadosTIPO_COMBUSTIVEL: TStringField;
    procedure FormCreate(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
  protected
    FDaoBomba: TDAOBomba;
    FDaoTanque: TDAOTanque;
    FSelecionado: TBomba;
    FListaTanques: TObjectList<TTanque>;
    procedure AtualizarGrid(); override;
    procedure CarregarCampos(pAcao: integer); override;
    procedure OnDataSetFilterRecord(DataSet: TDataSet; var Accept: Boolean); override;
    procedure ShowForm(); override;
    procedure Salvar(); override;
    procedure CarregarTanques();
    function ObterTanqueSelecionado(pTanque: TComboBox): Integer;
  public
    { Public declarations }
  end;

var
  frmLocBombas: TfrmLocBombas;

implementation

{$R *.dfm}

uses
  uDMConnection, uCadBomba, uConstantes;

{ TfrmLocBombas }

procedure TfrmLocBombas.AtualizarGrid;
var
  lLista: TObjectList<TBomba>;
  lBomba: TBomba;
begin
  inherited;
  cdsDados.DisableControls;
  try
    cdsDados.Close;
    cdsDados.CreateDataSet;

    lLista := FDaoBomba.List;
    try
      for lBomba in lLista do
      begin
        cdsDados.Append;
        cdsDados.FieldByName('ID_BOMBA').AsInteger       := lBomba.IdBomba;
        cdsDados.FieldByName('NUMERO_BOMBA').AsInteger   := lBomba.NumeroBomba;
        cdsDados.FieldByName('ID_TANQUE').AsInteger      := lBomba.Tanque.IdTanque;
        cdsDados.FieldByName('TIPO_COMBUSTIVEL').AsString:= lBomba.Tanque.TipoCombustivel;
        cdsDados.Post;
      end;
    finally
      lLista.Free;
    end;
  finally
    cdsDados.EnableControls;
  end;
end;

procedure TfrmLocBombas.btnExcluirClick(Sender: TObject);
begin
  inherited;
  if not Assigned(FSelecionado) then
  begin
    ShowMessage('Selecione uma bomba para excluir.');
    Exit;
  end;

  if MessageDlg('Deseja realmente excluir esta bomba?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    CarregarCampos(TACAO.Excluir);
    if Not FDaoBomba.Delete(FSelecionado) then
      Exit;
    AtualizarGrid();
    ShowMessage('Registro excluído com sucesso!');
  end;
end;

procedure TfrmLocBombas.CarregarCampos(pAcao: integer);
begin
  inherited;
  FSelecionado.IdBomba :=
    IfThen((pAcao = TACAO.Novo),
           0,
           cdsDados.FieldByName('ID_BOMBA').AsInteger);

  FSelecionado.NumeroBomba :=
    IfThen((pAcao = TACAO.Novo),
           0,
           cdsDados.FieldByName('NUMERO_BOMBA').AsInteger);

  FSelecionado.Tanque.IdTanque :=
    IfThen((pAcao = TACAO.Novo),
           0,
           cdsDados.FieldByName('ID_TANQUE').AsInteger);

  FSelecionado.Tanque.TipoCombustivel :=
    IfThen((pAcao = TACAO.Novo),
           EmptyStr,
           cdsDados.FieldByName('TIPO_COMBUSTIVEL').AsString);
end;

procedure TfrmLocBombas.CarregarTanques;
begin
  FListaTanques := FDaoTanque.List;
end;

procedure TfrmLocBombas.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if Assigned(FSelecionado) then
    FSelecionado.Free;

  if Assigned(FListaTanques) then
    FListaTanques.Free;
end;

procedure TfrmLocBombas.FormCreate(Sender: TObject);
begin
  FSelecionado := TBomba.Create;
  FDaoBomba := TDAOBomba.Create(DMConexao.Connection);
  FDaoTanque := TDAOTanque.Create(DMConexao.Connection);
  inherited;
  CarregarTanques();
end;

function TfrmLocBombas.ObterTanqueSelecionado(pTanque: TComboBox): Integer;
begin
  if (pTanque.ItemIndex >= 0) then
    Result := TTanque(pTanque.Items.Objects[pTanque.ItemIndex]).IdTanque
  else
    Result := 0;
end;

procedure TfrmLocBombas.OnDataSetFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
  FCampoProcura := ['ID_BOMBA','NUMERO_BOMBA','ID_TANQUE','TIPO_COMBUSTIVEL'];
  inherited;
end;

procedure TfrmLocBombas.Salvar;
var
  lBomba: TBomba;
begin
  inherited;
  lBomba := TBomba.Create;
  try
    lBomba.NumeroBomba:= FSelecionado.NumeroBomba;
    lBomba.Tanque.IdTanque := FSelecionado.Tanque.IdTanque;

    if (FSelecionado.IdBomba > 0) then
    begin
      lBomba.IdBomba := FSelecionado.IdBomba;
      FDaoBomba.Update(lBomba);
    end
    else
      FDaoBomba.Insert(lBomba);

    AtualizarGrid;
    ShowMessage('Registro salvo com sucesso!');
  finally
    lBomba.Free;
  end;
end;

procedure TfrmLocBombas.ShowForm;
var
  lFrm: TfrmCadBomba;
begin
  inherited;
  lFrm := TfrmCadBomba.Create(Self);
  try
    lFrm.InicializaDados(FSelecionado, FListaTanques);
    lFrm.ShowModal;

    if (lFrm.ModalResult = mrOk) then
    begin
      FSelecionado.NumeroBomba    := StrToIntDef(lFrm.edtNumero.Text, 0);
      FSelecionado.Tanque.IdTanque:= ObterTanqueSelecionado(lFrm.cbTanque);
      Salvar;
    end;
  finally
    lFrm.Free;
  end;
end;

end.
