unit uTest.Abastecimento;

interface

uses
  DUnitX.TestFramework,
  System.SysUtils,
  System.Math,
  uAbastecimento,
  uBomba,
  uTanque;

type
  [TestFixture]
  TTestAbastecimento = class
  private
    FAbastecimento: TAbastecimento;
    FTanque: TTanque;
    FBomba: TBomba;
  public
    [Setup]
    procedure Setup;

    [TearDown]
    procedure TearDown;

    [Test]
    procedure Test_Calcula_Totais_Corretamente;

    [Test]
    procedure Test_Nao_Aceita_Valores_Negativos;
  end;

implementation

procedure TTestAbastecimento.Setup;
begin
  FTanque := TTanque.Create;
  FTanque.TipoCombustivel := 'Gasolina';
  FTanque.CapacidadeLitros := 10000;
  FTanque.EstoqueLitros := 8000;

  FBomba := TBomba.Create;
  FBomba.NumeroBomba := 1;
  FBomba.Tanque := FTanque;
end;

procedure TTestAbastecimento.TearDown;
begin
  if Assigned(FAbastecimento) then
    FAbastecimento.Free;
  if Assigned(FBomba) then
    FBomba.Free;
  if Assigned(FTanque) then
    FTanque.Free;
end;

procedure TTestAbastecimento.Test_Calcula_Totais_Corretamente;
var
  esperadoImposto, esperadoTotal: Double;
begin
  FAbastecimento := TAbastecimento.Create(FBomba, 10, 5);

  esperadoImposto := 6.5;
  esperadoTotal := 56.5;

  // Comparação com margem de erro manual (±0.01)
  Assert.IsTrue(Abs(Double(FAbastecimento.Imposto) - esperadoImposto) < 0.01,
    Format('Imposto incorreto. Esperado: %.2f | Obtido: %.2f', [esperadoImposto, Double(FAbastecimento.Imposto)]));

  Assert.IsTrue(Abs(Double(FAbastecimento.ValorTotal) - esperadoTotal) < 0.01,
    Format('Valor total incorreto. Esperado: %.2f | Obtido: %.2f', [esperadoTotal, Double(FAbastecimento.ValorTotal)]));
end;

procedure TTestAbastecimento.Test_Nao_Aceita_Valores_Negativos;
begin
  FAbastecimento := TAbastecimento.Create(FBomba, -5, 5);
  Assert.IsTrue(FAbastecimento.QuantidadeLitros >= 0,
    'O abastecimento não deve permitir quantidade de litros negativa.');
end;

initialization
  TDUnitX.RegisterTestFixture(TTestAbastecimento);

end.

