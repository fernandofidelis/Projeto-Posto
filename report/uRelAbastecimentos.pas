unit uRelAbastecimentos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls,
  Vcl.Grids, Vcl.DBGrids, Data.DB, Datasnap.DBClient, uDAO.Abastecimento,
  uAbastecimento, uBomba, uTanque, System.Generics.Collections, Vcl.ComCtrls,
  RLReport, RLPrintDialog, RLParser;

type
  TfrmRelAbastecimento = class(TForm)
    pnlFiltros: TPanel;
    lblDataIni: TLabel;
    lblDataFim: TLabel;
    dtInicio: TDateTimePicker;
    dtFim: TDateTimePicker;
    cdsRelatorio: TClientDataSet;
    dsRelatorio: TDataSource;
    pnlBottom: TPanel;
    btnGerar: TButton;
    btnSair: TButton;
    cdsRelatorioDATA_HORA: TDateTimeField;
    cdsRelatorioTANQUE: TStringField;
    cdsRelatorioBOMBA: TStringField;
    cdsRelatorioVALOR_TOTAL: TFloatField;
    RLReport1: TRLReport;
    RLBandHeader: TRLBand;
    RLLabelTitulo: TRLLabel;
    RLBandFooter: TRLBand;
    RLLabelTotal: TRLLabel;
    RLDBResultTotal: TRLDBResult;
    cdsRelatorioDATA: TDateField;
    RLBand1: TRLBand;
    cdsRelatorioCOMBUSTIVEL: TStringField;
    RLLabel7: TRLLabel;
    cdsRelatorioQTDE: TFloatField;
    cdsRelatorioVALOR: TFloatField;
    cdsRelatorioIMPOSTO: TFloatField;
    RLGroup1: TRLGroup;
    RLBandDetail: TRLBand;
    RLDBTextTanque: TRLDBText;
    RLDBTextBomba: TRLDBText;
    RLDBTextValor: TRLDBText;
    RLDBText1: TRLDBText;
    RLDBText2: TRLDBText;
    RLDBText3: TRLDBText;
    RLDBText4: TRLDBText;
    RLDBText5: TRLDBText;
    RLBand2: TRLBand;
    RLDBText6: TRLDBText;
    RLLabel9: TRLLabel;
    RLLabel1: TRLLabel;
    RLLabel2: TRLLabel;
    RLLabel3: TRLLabel;
    RLLabel5: TRLLabel;
    RLLabel6: TRLLabel;
    RLLabel8: TRLLabel;
    RLLabel4: TRLLabel;
    RLSystemInfo1: TRLSystemInfo;
    RLSystemInfo2: TRLSystemInfo;
    qrlPeriodo: TRLLabel;
    RLBand3: TRLBand;
    RLLabel10: TRLLabel;
    RLDBResult1: TRLDBResult;
    procedure FormCreate(Sender: TObject);
    procedure btnGerarClick(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
    procedure GerarRelatorio();
    function ValidaData(): Boolean;
    procedure FormDestroy(Sender: TObject);
  private
    FDaoAbastecimento: TDAOAbastecimento;
  public
  end;

var
  frmRelAbastecimento: TfrmRelAbastecimento;

implementation

{$R *.dfm}

uses uDMConnection;

procedure TfrmRelAbastecimento.FormCreate(Sender: TObject);
begin
  DMConexao.Conectar;
  FDaoAbastecimento := TDAOAbastecimento.Create(DMConexao.Connection);
  dtInicio.Date:= (Now - 7);
  dtFim.Date   := Now;
end;

procedure TfrmRelAbastecimento.FormDestroy(Sender: TObject);
begin
  if Assigned(FDaoAbastecimento) then
    FDaoAbastecimento.Free;
end;

procedure TfrmRelAbastecimento.GerarRelatorio;
var
  lLista: TObjectList<TAbastecimento>;
  lAbast: TAbastecimento;
begin
  cdsRelatorio.Close;
  cdsRelatorio.CreateDataSet;
  cdsRelatorio.EmptyDataSet;

  lLista := FDaoAbastecimento.ListarPorPeriodo(dtInicio.Date, dtFim.Date);
  try
    for lAbast in lLista do
    begin
      cdsRelatorio.Append;
      cdsRelatorio.FieldByName('DATA_HORA').AsString    := FormatDateTime('hh:mm', lAbast.DataHora);
      cdsRelatorio.FieldByName('DATA').AsString         := FormatDateTime('dd/mm/yyyy', lAbast.DataHora);
      cdsRelatorio.FieldByName('TANQUE').AsInteger      := lAbast.Bomba.Tanque.IdTanque;
      cdsRelatorio.FieldByName('COMBUSTIVEL').AsString  := lAbast.Bomba.Tanque.TipoCombustivel;
      cdsRelatorio.FieldByName('BOMBA').AsInteger       := lAbast.Bomba.NumeroBomba;
      cdsRelatorio.FieldByName('QTDE').AsCurrency       := lAbast.QuantidadeLitros;
      cdsRelatorio.FieldByName('VALOR').AsCurrency      := lAbast.ValorLitro;
      cdsRelatorio.FieldByName('IMPOSTO').AsCurrency    := lAbast.Imposto;
      cdsRelatorio.FieldByName('VALOR_TOTAL').AsCurrency:= lAbast.ValorTotal;
      cdsRelatorio.Post;
    end;
  finally
    lLista.Free;
  end;
end;

function TfrmRelAbastecimento.ValidaData: Boolean;
begin
  Result := True;
  if (dtInicio.Date <= 0) then
  begin
    ShowMessage('Data inicial deve ser preenchida!');
    dtInicio.SetFocus;
    Exit(False);
  end;
  if (dtFim.Date <= 0) then
  begin
    ShowMessage('Data final deve ser preenchida!');
    dtFim.SetFocus;
    Exit(False);
  end;
  if (dtInicio.Date > dtFim.Date) then
  begin
    ShowMessage('Data inicial deve ser menor que data final!');
    dtInicio.SetFocus;
    Exit(False);
  end;
end;

procedure TfrmRelAbastecimento.btnGerarClick(Sender: TObject);
begin
  if not ValidaData() then
    Exit;

  GerarRelatorio();

  qrlPeriodo.Caption :=
    'Período de :'+
    FormatDateTime('dd/mm/yyyy', dtInicio.Date) +
    ' até: '+
    FormatDateTime('dd/mm/yyyy', dtFim.Date);
  RLReport1.Preview();
end;

procedure TfrmRelAbastecimento.btnSairClick(Sender: TObject);
begin
  Close;
end;


end.
