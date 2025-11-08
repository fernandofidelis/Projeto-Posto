unit uTest.Bomba;

interface

uses
  DUnitX.TestFramework,
  System.SysUtils,
  uBomba,
  uTanque;

type
  [TestFixture]
  TTestBomba = class
  private
    FBomba: TBomba;
    FTanque: TTanque;
  public
    [Setup]
    procedure Setup;
    [TearDown]
    procedure TearDown;

    [Test]
    procedure Test_Bomba_Associa_Tanque_Corretamente;

    [Test]
    procedure Test_Bomba_Identificacao_Correta;

    [Test]
    procedure Test_Bomba_Numero_Distinto_De_Outra;
  end;

implementation

procedure TTestBomba.Setup;
begin
  FTanque := TTanque.Create;
  FTanque.IdTanque := 1;
  FTanque.TipoCombustivel := 'Etanol';
  FTanque.CapacidadeLitros := 8000;
  FTanque.EstoqueLitros := 4000;

  FBomba := TBomba.Create;
  FBomba.IdBomba := 1;
  FBomba.NumeroBomba := 5;
  FBomba.Tanque := FTanque;
end;

procedure TTestBomba.TearDown;
begin
  FBomba.Free;
  FTanque.Free;
end;

procedure TTestBomba.Test_Bomba_Associa_Tanque_Corretamente;
begin
  Assert.IsNotNull(FBomba.Tanque, 'Tanque não associado');
  Assert.AreEqual('Etanol', FBomba.Tanque.TipoCombustivel, 'Combustível incorreto');
end;

procedure TTestBomba.Test_Bomba_Identificacao_Correta;
begin
  Assert.AreEqual(1, FBomba.IdBomba, 'ID incorreto');
  Assert.AreEqual(5, FBomba.NumeroBomba, 'Número incorreto');
end;

procedure TTestBomba.Test_Bomba_Numero_Distinto_De_Outra;
var
  OutraBomba: TBomba;
begin
  OutraBomba := TBomba.Create;
  try
    OutraBomba.IdBomba := 2;
    OutraBomba.NumeroBomba := 6;
    Assert.AreNotEqual(FBomba.NumeroBomba, OutraBomba.NumeroBomba,
      'Números de bomba devem ser distintos');
  finally
    OutraBomba.Free;
  end;
end;

initialization
  TDUnitX.RegisterTestFixture(TTestBomba);

end.

