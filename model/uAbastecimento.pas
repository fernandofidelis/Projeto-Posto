unit uAbastecimento;

interface

uses
  System.SysUtils, uBomba, System.Math;

type
  TAbastecimento = class
  private
    FIdAbastecimento: Integer;
    FDataHora: TDateTime;
    FBomba: TBomba;
    FQuantidadeLitros: Double;
    FValorLitro: Currency;
    FImposto: Currency;
    FValorTotal: Currency;
    FStatus: String;

    procedure CalcularTotais;
  public
    constructor Create; overload;
    constructor Create(pBomba: TBomba; pQtdeLitros: Double; pValorLitro: Currency); overload;
    destructor Destroy; override;
    procedure AtualizarTotais;
    property IdAbastecimento: Integer read FIdAbastecimento write FIdAbastecimento;
    property DataHora: TDateTime read FDataHora write FDataHora;
    property Bomba: TBomba read FBomba write FBomba;
    property QuantidadeLitros: Double read FQuantidadeLitros write FQuantidadeLitros;
    property ValorLitro: Currency read FValorLitro write FValorLitro;
    property Imposto: Currency read FImposto write FImposto;
    property ValorTotal: Currency read FValorTotal write FValorTotal;
    property Status: String read FStatus write FStatus;
  end;

implementation

constructor TAbastecimento.Create;
begin
  inherited Create;
  FDataHora := Now;
  FQuantidadeLitros := 0;
  FValorLitro := 0;
  FImposto := 0;
  FValorTotal := 0;
  FStatus := 'CONFIRMADO';
end;

constructor TAbastecimento.Create(pBomba: TBomba; pQtdeLitros: Double; pValorLitro: Currency);
begin
  Create;
  FBomba := pBomba;

  if pQtdeLitros < 0 then
    pQtdeLitros := 0;

  if pValorLitro < 0 then
    pValorLitro := 0;

  FQuantidadeLitros:= pQtdeLitros;
  FValorLitro      := pValorLitro;
  CalcularTotais;
end;

destructor TAbastecimento.Destroy;
begin
  inherited;
end;

procedure TAbastecimento.CalcularTotais;
var
  lValorBruto: Currency;
begin
  lValorBruto := FQuantidadeLitros * FValorLitro;

  if (lValorBruto < 0) then
    lValorBruto := 0;

  FImposto   := RoundTo(lValorBruto * 0.13, -2);     // 13% de imposto
  FValorTotal:= RoundTo(lValorBruto + FImposto, -2);
end;

procedure TAbastecimento.AtualizarTotais;
begin
  CalcularTotais;
end;

end.

