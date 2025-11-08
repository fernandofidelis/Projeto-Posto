program Posto;

uses
  Vcl.Forms,
  FireDAC.DApt,
  uDMConnection in 'uDMConnection.pas' {dmConexao: TDataModule},
  uUtils in 'util\uUtils.pas',
  uAbastecimento in 'model\uAbastecimento.pas',
  uBomba in 'model\uBomba.pas',
  uTanque in 'model\uTanque.pas',
  uDAO.Abastecimento in 'dao\uDAO.Abastecimento.pas',
  uDAO.Bomba in 'dao\uDAO.Bomba.pas',
  uDAO.Generic.Int in 'dao\uDAO.Generic.Int.pas',
  uDAO.Tanque in 'dao\uDAO.Tanque.pas',
  uConstantes in 'model\uConstantes.pas',
  uModeloCad in 'view\uModeloCad.pas' {frmModeloCad},
  uModeloLoc in 'view\uModeloLoc.pas' {frmModeloLoc},
  uMain in 'view\uMain.pas' {frmMain},
  uRelAbastecimentos in 'report\uRelAbastecimentos.pas' {frmRelAbastecimento},
  uCadBomba in 'view\uCadBomba.pas' {frmCadBomba},
  uCadTanque in 'view\uCadTanque.pas' {frmCadTanque},
  uLocAbastecimento in 'view\uLocAbastecimento.pas' {frmLocAbastecimento},
  uLocBombas in 'view\uLocBombas.pas' {frmLocBombas},
  uLocTanque in 'view\uLocTanque.pas' {frmLocTanque};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TdmConexao, dmConexao);
  Application.CreateForm(TfrmMain, frmMain);
  Application.Run;
end.
