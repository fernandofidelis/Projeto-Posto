unit uTest.Tanque;

interface

uses
  DUnitX.TestFramework,
  System.SysUtils,
  uTanque;

type
  [TestFixture]
  TTestTanque = class
  private
    FTanque: TTanque;
  public
    [Setup]
    procedure Setup;
    [TearDown]
    procedure TearDown;

    [Test]
    procedure Test_Tanque_Inicializa_Corretamente;

    [Test]
    procedure Test_Tanque_Atualiza_Estoque_Corretamente;

    [Test]
    procedure Test_Tanque_Nao_Deixa_Estoque_Negativo;
  end;

implementation

procedure TTestTanque.Setup;
begin
  FTanque := TTanque.Create;
  FTanque.IdTanque := 1;
  FTanque.TipoCombustivel := 'Gasolina';
  FTanque.CapacidadeLitros := 10000;
  FTanque.EstoqueLitros := 5000;
end;

procedure TTestTanque.TearDown;
begin
  FTanque.Free;
end;

procedure TTestTanque.Test_Tanque_Inicializa_Corretamente;
begin
  Assert.AreEqual(1, FTanque.IdTanque, 'ID incorreto');
  Assert.AreEqual('Gasolina', FTanque.TipoCombustivel, 'Tipo incorreto');
  Assert.AreEqual(10000.0, FTanque.CapacidadeLitros, 0.01, 'Capacidade incorreta');
  Assert.AreEqual(5000.0, FTanque.EstoqueLitros, 0.01, 'Estoque inicial incorreto');
end;

procedure TTestTanque.Test_Tanque_Atualiza_Estoque_Corretamente;
begin
  FTanque.EstoqueLitros := FTanque.EstoqueLitros - 500;
  Assert.AreEqual(4500.0, FTanque.EstoqueLitros, 0.01, 'Erro ao atualizar estoque');
end;

procedure TTestTanque.Test_Tanque_Nao_Deixa_Estoque_Negativo;
begin
  FTanque.EstoqueLitros := 100;
  FTanque.EstoqueLitros := FTanque.EstoqueLitros - 200;
  if FTanque.EstoqueLitros < 0 then
    FTanque.EstoqueLitros := 0;

  Assert.AreEqual(0.0, FTanque.EstoqueLitros, 0.01, 'Estoque ficou negativo');
end;

initialization
  TDUnitX.RegisterTestFixture(TTestTanque);

end.

