unit uMain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus, Data.DB,
  Datasnap.DBClient, Vcl.DBCGrids, Vcl.DBCtrls, Vcl.StdCtrls, Vcl.ExtCtrls,
  System.Generics.Collections, uDAO.Abastecimento, uDAO.Tanque;

type
  TfrmMain = class(TForm)
    MainMenu1: TMainMenu;
    mnCadastro: TMenuItem;
    Cadastro2: TMenuItem;
    Bombas1: TMenuItem;
    Movimentao1: TMenuItem;
    Movimentao2: TMenuItem;
    dsEstoque: TDataSource;
    cdsEstoque: TClientDataSet;
    cdsEstoqueID_TANQUE: TIntegerField;
    cdsEstoqueTIPO_COMBUSTIVEL: TStringField;
    cdsEstoqueCAPACIDADE_LITROS: TFloatField;
    cdsEstoqueESTOQUE_LITROS: TFloatField;
    cdsEstoqueDISPONIVEL: TFloatField;
    tmEstoque: TTimer;
    GroupBox1: TGroupBox;
    dbGridBombas: TDBCtrlGrid;
    Label1: TLabel;
    DBText1: TDBText;
    Label2: TLabel;
    DBText2: TDBText;
    Label3: TLabel;
    DBText3: TDBText;
    Label4: TLabel;
    DBText4: TDBText;
    Label5: TLabel;
    DBText5: TDBText;
    Relatrios1: TMenuItem;
    Relatrios2: TMenuItem;
    tmCorEstoque: TTimer;
    procedure Cadastro2Click(Sender: TObject);
    procedure cdsEstoqueCalcFields(DataSet: TDataSet);
    procedure tmEstoqueTimer(Sender: TObject);
    procedure tmCorEstoqueTimer(Sender: TObject);
  private
    FDaoTanque: TDAOTanque;
    procedure ExecMenu(Sender: TObject);
    procedure CarregaForm(pFormClass : TFormClass);
public
    procedure MostraEstoqueAtualizado();
  end;

var
  frmMain: TfrmMain;

implementation

{$R *.dfm}

uses uCadTanque, uLocTanque, uLocBombas, uLocAbastecimento, uAbastecimento,
  uTanque, uDMConnection, uRelAbastecimentos;

procedure TfrmMain.Cadastro2Click(Sender: TObject);
begin
  ExecMenu(Sender);
end;

procedure TfrmMain.cdsEstoqueCalcFields(DataSet: TDataSet);
begin
  cdsEstoque.FieldByName('DISPONIVEL').AsFloat :=
    (cdsEstoque.FieldByName('ESTOQUE_LITROS').AsFloat * 100) /
     cdsEstoque.FieldByName('CAPACIDADE_LITROS').AsFloat;
end;

procedure TfrmMain.ExecMenu(Sender: TObject);
begin
  case TMenuItem(Sender).Tag of
    1: CarregaForm(TfrmLocTanque);
    2: CarregaForm(TfrmLocBombas);
    3: CarregaForm(TfrmLocAbastecimento);
    4: CarregaForm(TfrmRelAbastecimento);
  end;
end;

procedure TfrmMain.CarregaForm(pFormClass: TFormClass);
var
  lForm: TForm;
begin
  lForm := pFormClass.Create(Application);
  try
    lForm.ShowModal;
  finally
    lForm.Free;
  end;
end;

procedure TfrmMain.MostraEstoqueAtualizado;
var
  lLista: TObjectList<TTanque>;
  lTanque: TTanque;
begin
  tmEstoque.Interval := 60000;
  dbGridBombas.Color := $00CCFFCC;
  cdsEstoque.DisableControls;
  try
    cdsEstoque.Close;
    cdsEstoque.CreateDataSet;

    FDaoTanque:= TDAOTanque.Create(dmConexao.Connection);
    lLista    := FDaoTanque.List;
    try
      for lTanque in lLista do
      begin
        cdsEstoque.Append;
        cdsEstoque.FieldByName('ID_TANQUE').AsInteger       := lTanque.IdTanque;
        cdsEstoque.FieldByName('TIPO_COMBUSTIVEL').AsString := lTanque.TipoCombustivel;
        cdsEstoque.FieldByName('CAPACIDADE_LITROS').AsFloat := lTanque.CapacidadeLitros;
        cdsEstoque.FieldByName('ESTOQUE_LITROS').AsFloat    := lTanque.EstoqueLitros;
        cdsEstoque.Post;
      end;
    finally
      lLista.Free;
    end;
  finally
    cdsEstoque.EnableControls;
  end;
  tmCorEstoque.Enabled := True;
end;

procedure TfrmMain.tmCorEstoqueTimer(Sender: TObject);
begin
  tmCorEstoque.Enabled := False;
  dbGridBombas.Color := clBtnFace;
end;

procedure TfrmMain.tmEstoqueTimer(Sender: TObject);
begin
  MostraEstoqueAtualizado();
end;

end.
