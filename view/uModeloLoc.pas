unit uModeloLoc;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Data.DB,
  Vcl.Grids, Vcl.DBGrids, Datasnap.DBClient;

type
  TfrmModeloLoc = class(TForm)
    pnlTop: TPanel;
    lblTipo: TLabel;
    edtLocaliza: TEdit;
    grdDados: TDBGrid;
    dsDados: TDataSource;
    cdsDados: TClientDataSet;
    pnlBottom: TPanel;
    btnNovo: TButton;
    btnAlterar: TButton;
    btnExcluir: TButton;
    btnFechar: TButton;
    procedure FormCreate(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure edtLocalizaChange(Sender: TObject);
    procedure dsDadosDataChange(Sender: TObject; Field: TField);
  private
  protected
    FCampoProcura: TArray<string>;
    procedure AtualizarGrid; virtual; abstract;
    procedure OnDataSetFilterRecord(DataSet: TDataSet; var Accept: Boolean); virtual;
    procedure CarregarCampos(pAcao: integer); virtual; abstract;
    procedure ShowForm(); virtual; abstract;
    procedure Salvar(); virtual; abstract;
  public
    { Public declarations }
  end;

var
  frmModeloLoc: TfrmModeloLoc;

implementation

{$R *.dfm}

uses uDMConnection, uConstantes, uUtils;

procedure TfrmModeloLoc.btnAlterarClick(Sender: TObject);
begin
  CarregarCampos(TACAO.Alterar);
  ShowForm();
end;

procedure TfrmModeloLoc.btnNovoClick(Sender: TObject);
begin
  CarregarCampos(TACAO.Novo);
  ShowForm();
end;

procedure TfrmModeloLoc.dsDadosDataChange(Sender: TObject; Field: TField);
begin
  btnAlterar.Enabled := (Not cdsDados.IsEmpty);
  btnExcluir.Enabled := (Not cdsDados.IsEmpty);
end;

procedure TfrmModeloLoc.edtLocalizaChange(Sender: TObject);
begin
  cdsDados.Filtered := False;
  cdsDados.Filtered := True;
end;

procedure TfrmModeloLoc.FormCreate(Sender: TObject);
begin
  AtualizarGrid();
  cdsDados.OnFilterRecord := OnDataSetFilterRecord;
end;

procedure TfrmModeloLoc.OnDataSetFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
  Accept := False;
  var lAtivo := True;
  if (Trim(edtLocaliza.Text) = EmptyStr) then
  begin
    Accept := lAtivo;
    Exit;
  end;

  var lTexto := RemoveAcentuacao(edtLocaliza.Text);

  for var lItem in FCampoProcura do
  begin
    var lValorCampo := RemoveAcentuacao(cdsDados.FieldByName(lItem).AsString);
    if lValorCampo.contains(lTexto) then
    begin
      Accept := lAtivo;
      Break;
    end;
  end;
end;

end.
