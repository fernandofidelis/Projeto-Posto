program TestPosto;

{$APPTYPE CONSOLE}

uses
  System.SysUtils,
  DUnitX.Loggers.Console,
  DUnitX.TestFramework,
  // === Units de teste ===
  uTest.Abastecimento in 'uTest.Abastecimento.pas',
  uTest.Tanque in 'uTest.Tanque.pas',
  uTest.Bomba in 'uTest.Bomba.pas',
  // === Units de domínio ===
  uAbastecimento in '..\model\uAbastecimento.pas',
  uBomba in '..\model\uBomba.pas',
  uTanque in '..\model\uTanque.pas';

var
  Runner: ITestRunner;
  Results: IRunResults;
  Logger: ITestLogger;
begin
  try
    Writeln('**********************************************************************');
    Writeln('*  FORTES-POSTO - TESTES UNITÁRIOS                                   *');
    Writeln('*  Framework: DUnitX                                                 *');
    Writeln('*  Fernando Fidelis - fernandofidelisfoz@gmail.com                   *');
    Writeln('**********************************************************************');
    Writeln;

    TDUnitX.CheckCommandLine;

    // Cria o runner
    Runner := TDUnitX.CreateRunner;
    Runner.UseRTTI := True;         // habilita RTTI para localizar os [TestFixture]
    Runner.FailsOnNoAsserts := False;

    // Adiciona o logger do console
    Logger := TDUnitXConsoleLogger.Create(True);
    Runner.AddLogger(Logger);

    // Executa os testes
    Results := Runner.Execute;

    if Results = nil then
      Writeln('Nenhum teste foi executado. Verifique se há classes [TestFixture].')
    else if Results.AllPassed then
      Writeln('Todos os testes passaram com sucesso!')
    else
      Writeln('Alguns testes falharam. Veja detalhes acima.');

  except
    on E: Exception do
    begin
      Writeln('Erro durante execução dos testes:');
      Writeln(E.ClassName, ': ', E.Message);
    end;
  end;

  Writeln;
  Writeln('Pressione <Enter> para sair...');
  Readln;
end.

