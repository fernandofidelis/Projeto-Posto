unit uDAO.Abastecimento;

interface

uses
  uDAO.Generic.Int, FireDAC.Comp.Client, uAbastecimento, System.Generics.Collections,
  uBomba, uTanque, System.SysUtils, Data.DB, FireDAC.Stan.Param;

type
  TDAOAbastecimento = class(TInterfacedObject, iDAOAbastecimento)
  private
    FConnection: TFDConnection;
  public
    constructor Create(pConnection: TFDConnection);
    class function New(pConnection: TFDConnection): iDAOAbastecimento;
    function Insert(pEntity: TAbastecimento): Boolean;
    function Update(pEntity: TAbastecimento): Boolean;
    function Delete(pEntity: TAbastecimento): Boolean;
    function List:TObjectList<TAbastecimento>;
    function FindById(pId: Integer): TAbastecimento;
    function Cancel(pId: Integer): Boolean;
    function ListTank(): TObjectList<TTanque>;
    function ListarPorPeriodo(DataIni, DataFim: TDateTime): TObjectList<TAbastecimento>;
  end;

implementation

{ TDAOAbastecimento }

function TDAOAbastecimento.Cancel(pId: Integer): Boolean;
var
  lQry: TFDQuery;
begin
  lQry := TFDQuery.Create(nil);
  try
    lQry.Connection := FConnection;
    FConnection.StartTransaction;

    try
      lQry.SQL.Add(' UPDATE ABASTECIMENTO         ');
      lQry.SQL.Add(' SET STATUS = ''CANCELADO''   ');
      lQry.SQL.Add(' WHERE ID_ABASTECIMENTO = :ID ');
      lQry.ParamByName('ID').AsInteger := pId;
      lQry.ExecSQL;

      lQry.SQL.Clear;
      lQry.SQL.Add(' UPDATE TANQUE                                            ');
      lQry.SQL.Add('    SET ESTOQUE_LITROS = ESTOQUE_LITROS + (               ');
      lQry.SQL.Add('        SELECT A.QUANTIDADE_LITROS                        ');
      lQry.SQL.Add('          FROM ABASTECIMENTO A                            ');
      lQry.SQL.Add('          JOIN BOMBA B ON B.ID_BOMBA = A.ID_BOMBA         ');
      lQry.SQL.Add('         WHERE A.ID_ABASTECIMENTO = :ID                   ');
      lQry.SQL.Add('    )                                                     ');
      lQry.SQL.Add('  WHERE ID_TANQUE = (                                     ');
      lQry.SQL.Add('        SELECT B.ID_TANQUE                                ');
      lQry.SQL.Add('          FROM BOMBA B                                    ');
      lQry.SQL.Add('          JOIN ABASTECIMENTO A ON A.ID_BOMBA = B.ID_BOMBA ');
      lQry.SQL.Add('         WHERE A.ID_ABASTECIMENTO = :ID );                ');
      lQry.ParamByName('ID').AsInteger := pId;
      lQry.ExecSQL;

      FConnection.Commit;
      Result := True;
    except
      on E: Exception do
      begin
        if FConnection.InTransaction then
          FConnection.Rollback;
        raise Exception.CreateFmt('Erro ao cancelar abastecimento: %s', [E.Message]);
      end;
    end;
  finally
    lQry.Free;
  end;
end;

constructor TDAOAbastecimento.Create(pConnection: TFDConnection);
begin
  FConnection := pConnection;
end;

function TDAOAbastecimento.Delete(pEntity: TAbastecimento): Boolean;
var
  lQry: TFDQuery;
begin
  lQry := TFDQuery.Create(nil);
  try
    lQry.Connection := FConnection;
    lQry.SQL.Add(' DELETE                       ');
    lQry.SQL.Add(' FROM ABASTECIMENTO           ');
    lQry.SQL.Add(' WHERE ID_ABASTECIMENTO = :ID ');
    lQry.ParamByName('ID').AsInteger := pEntity.IdAbastecimento;
    lQry.ExecSQL;
    Result := True;
  finally
    lQry.Free;
  end;
end;

function TDAOAbastecimento.FindById(pId: Integer): TAbastecimento;
var
  lQry: TFDQuery;
  lBomba: TBomba;
  lTanque: TTanque;
begin
  Result := nil;
  lQry := TFDQuery.Create(nil);
  try
    lQry.Connection := FConnection;

    lQry.SQL.Add(' SELECT                            ');
    lQry.SQL.Add('   A.ID_ABASTECIMENTO,             ');
    lQry.SQL.Add('   A.DATA_HORA,                    ');
    lQry.SQL.Add('   A.ID_BOMBA,                     ');
    lQry.SQL.Add('   A.QUANTIDADE_LITROS,            ');
    lQry.SQL.Add('   A.VALOR_LITRO,                  ');
    lQry.SQL.Add('   A.IMPOSTO,                      ');
    lQry.SQL.Add('   A.VALOR_TOTAL,                  ');
    lQry.SQL.Add('   B.NUMERO_BOMBA,                 ');
    lQry.SQL.Add('   T.TIPO_COMBUSTIVEL,             ');
    lQry.SQL.Add('   A.STATUS                        ');
    lQry.SQL.Add(' FROM ABASTECIMENTO A              ');
    lQry.SQL.Add(' INNER JOIN BOMBA B                ');
    lQry.SQL.Add('    ON (B.ID_BOMBA = A.ID_BOMBA)   ');
    lQry.SQL.Add(' INNER JOIN TANQUE T               ');
    lQry.SQL.Add('    ON (T.ID_TANQUE = B.ID_TANQUE) ');
    lQry.SQL.Add(' WHERE A.ID_ABASTECIMENTO = :ID    ');
    lQry.ParamByName('ID').AsInteger := pId;
    lQry.Open;

    if not lQry.IsEmpty then
    begin
      lTanque := TTanque.Create;
      lTanque.IdTanque       := lQry.FieldByName('ID_TANQUE').AsInteger;
      lTanque.TipoCombustivel:= lQry.FieldByName('TIPO_COMBUSTIVEL').AsString;

      lBomba := TBomba.Create;
      lBomba.IdBomba    := lQry.FieldByName('ID_BOMBA').AsInteger;
      lBomba.NumeroBomba:= lQry.FieldByName('NUMERO_BOMBA').AsInteger;
      lBomba.Tanque     := lTanque;

      Result := TAbastecimento.Create(lBomba,
                                      lQry.FieldByName('QUANTIDADE_LITROS').AsFloat,
                                      lQry.FieldByName('VALOR_LITRO').AsCurrency);
      Result.IdAbastecimento:= lQry.FieldByName('ID_ABASTECIMENTO').AsInteger;
      Result.DataHora       := lQry.FieldByName('DATA_HORA').AsDateTime;
      Result.Status         := lQry.FieldByName('STATUS').AsString;
    end;
  finally
    lQry.Free;
  end;
end;

function TDAOAbastecimento.Insert(pEntity: TAbastecimento): Boolean;
var
  lQry: TFDQuery;
begin
  lQry := TFDQuery.Create(nil);
  try
    lQry.Connection := FConnection;

    FConnection.StartTransaction;
    try
      lQry.SQL.Clear;
      lQry.SQL.Add('INSERT INTO ABASTECIMENTO (');
      lQry.SQL.Add('  ID_BOMBA, QUANTIDADE_LITROS, VALOR_LITRO, IMPOSTO, VALOR_TOTAL');
      lQry.SQL.Add(') VALUES (');
      lQry.SQL.Add('  :BOMBA, :LITROS, :VALOR, :IMPOSTO, :TOTAL');
      lQry.SQL.Add(')');

      lQry.ParamByName('BOMBA').AsInteger    := pEntity.Bomba.IdBomba;
      lQry.ParamByName('LITROS').AsFloat     := pEntity.QuantidadeLitros;
      lQry.ParamByName('VALOR').AsCurrency   := pEntity.ValorLitro;
      lQry.ParamByName('IMPOSTO').AsCurrency := pEntity.Imposto;
      lQry.ParamByName('TOTAL').AsCurrency   := pEntity.ValorTotal;
      lQry.ExecSQL;

      lQry.SQL.Clear;
      lQry.SQL.Add(' UPDATE TANQUE ');
      lQry.SQL.Add('   SET ESTOQUE_LITROS = ESTOQUE_LITROS - :QTDE ');
      lQry.SQL.Add(' WHERE ID_TANQUE = (SELECT ID_TANQUE FROM BOMBA WHERE ID_BOMBA = :BOMBA) ');

      lQry.ParamByName('QTDE').AsFloat   := pEntity.QuantidadeLitros;
      lQry.ParamByName('BOMBA').AsInteger:= pEntity.Bomba.IdBomba;
      lQry.ExecSQL;

      FConnection.Commit;
      Result := True;
    except
      FConnection.Rollback;
      raise;
    end;
  finally
    lQry.Free;
  end;
end;


function TDAOAbastecimento.List: TObjectList<TAbastecimento>;
var
  lQry: TFDQuery;
  lAbastecimento: TAbastecimento;
  lBomba: TBomba;
  lTanque: TTanque;
begin
  Result := TObjectList<TAbastecimento>.Create;
  lQry := TFDQuery.Create(nil);
  try
    lQry.Connection := FConnection;

    lQry.SQL.Add(' SELECT                            ');
    lQry.SQL.Add('   A.ID_ABASTECIMENTO,             ');
    lQry.SQL.Add('   A.DATA_HORA,                    ');
    lQry.SQL.Add('   A.QUANTIDADE_LITROS,            ');
    lQry.SQL.Add('   A.VALOR_LITRO,                  ');
    lQry.SQL.Add('   B.ID_BOMBA,                     ');
    lQry.SQL.Add('   B.NUMERO_BOMBA,                 ');
    lQry.SQL.Add('   B.ID_TANQUE,                    ');
    lQry.SQL.Add('   T.TIPO_COMBUSTIVEL,             ');
    lQry.SQL.Add('   A.STATUS                        ');
    lQry.SQL.Add(' FROM ABASTECIMENTO A              ');
    lQry.SQL.Add(' INNER JOIN BOMBA B                ');
    lQry.SQL.Add('    ON (B.ID_BOMBA = A.ID_BOMBA)   ');
    lQry.SQL.Add(' INNER JOIN TANQUE T               ');
    lQry.SQL.Add('    ON (T.ID_TANQUE = B.ID_TANQUE) ');
    lQry.SQL.Add(' ORDER BY ID_ABASTECIMENTO         ');
    lQry.Open;

    while not lQry.Eof do
    begin
      lTanque := TTanque.Create;
      lTanque.IdTanque       := lQry.FieldByName('ID_TANQUE').AsInteger;
      lTanque.TipoCombustivel:= lQry.FieldByName('TIPO_COMBUSTIVEL').AsString;

      lBomba := TBomba.Create;
      lBomba.IdBomba    := lQry.FieldByName('ID_BOMBA').AsInteger;
      lBomba.NumeroBomba:= lQry.FieldByName('NUMERO_BOMBA').AsInteger;
      lBomba.Tanque     := lTanque;

      lAbastecimento := TAbastecimento.Create;
      lAbastecimento.IdAbastecimento := lQry.FieldByName('ID_ABASTECIMENTO').AsInteger;
      lAbastecimento.DataHora        := lQry.FieldByName('DATA_HORA').AsDateTime;
      lAbastecimento.Bomba           := lBomba;
      lAbastecimento.QuantidadeLitros:= lQry.FieldByName('QUANTIDADE_LITROS').AsFloat;
      lAbastecimento.ValorLitro      := lQry.FieldByName('VALOR_LITRO').AsCurrency;
      lAbastecimento.Status          := lQry.FieldByName('STATUS').AsString;
      lAbastecimento.Create(lBomba, lAbastecimento.QuantidadeLitros, lAbastecimento.ValorLitro);
      Result.Add(lAbastecimento);
      lQry.Next;
    end;
  finally
    lQry.Free;
  end;
end;

function TDAOAbastecimento.ListarPorPeriodo(DataIni,
  DataFim: TDateTime): TObjectList<TAbastecimento>;
var
  lQry: TFDQuery;
  lAbast: TAbastecimento;
  lBomba: TBomba;
  lTanque: TTanque;
begin
  Result := TObjectList<TAbastecimento>.Create;
  lQry := TFDQuery.Create(nil);
  try
    lQry.Connection := FConnection;
    lQry.SQL.Add(' SELECT                                                        ');
    lQry.SQL.Add('   A.ID_ABASTECIMENTO,                                         ');
    lQry.SQL.Add('   A.DATA_HORA,                                                ');
    lQry.SQL.Add('   A.QUANTIDADE_LITROS,                                        ');
    lQry.SQL.Add('   A.VALOR_LITRO,                                              ');
    lQry.SQL.Add('   A.IMPOSTO,                                                  ');
    lQry.SQL.Add('   A.VALOR_TOTAL,                                              ');
    lQry.SQL.Add('   B.ID_BOMBA,                                                 ');
    lQry.SQL.Add('   B.NUMERO_BOMBA,                                             ');
    lQry.SQL.Add('   T.ID_TANQUE,                                                ');
    lQry.SQL.Add('   T.TIPO_COMBUSTIVEL,                                         ');
    lQry.SQL.Add('   T.CAPACIDADE_LITROS                                         ');
    lQry.SQL.Add(' FROM ABASTECIMENTO A                                          ');
    lQry.SQL.Add(' INNER JOIN BOMBA B                                            ');
    lQry.SQL.Add('    ON B.ID_BOMBA = A.ID_BOMBA                                 ');
    lQry.SQL.Add(' INNER JOIN TANQUE T                                           ');
    lQry.SQL.Add('    ON T.ID_TANQUE = B.ID_TANQUE                               ');
    lQry.SQL.Add(' WHERE CAST(A.DATA_HORA AS DATE) BETWEEN :DATAINI AND :DATAFIM ');
    lQry.SQL.Add(' ORDER BY A.DATA_HORA, T.TIPO_COMBUSTIVEL, B.NUMERO_BOMBA      ');
    lQry.ParamByName('DATAINI').AsDateTime := DataIni;
    lQry.ParamByName('DATAFIM').AsDateTime := DataFim;
    lQry.Open;

    while not lQry.Eof do
    begin
      lTanque := TTanque.Create;
      lTanque.IdTanque        := lQry.FieldByName('ID_TANQUE').AsInteger;
      lTanque.TipoCombustivel := lQry.FieldByName('TIPO_COMBUSTIVEL').AsString;
      lTanque.CapacidadeLitros:= lQry.FieldByName('CAPACIDADE_LITROS').AsFloat;

      lBomba := TBomba.Create;
      lBomba.IdBomba    := lQry.FieldByName('ID_BOMBA').AsInteger;
      lBomba.NumeroBomba:= lQry.FieldByName('NUMERO_BOMBA').AsInteger;
      lBomba.Tanque     := lTanque;

      lAbast := TAbastecimento.Create;
      lAbast.IdAbastecimento := lQry.FieldByName('ID_ABASTECIMENTO').AsInteger;
      lAbast.DataHora        := lQry.FieldByName('DATA_HORA').AsDateTime;
      lAbast.QuantidadeLitros:= lQry.FieldByName('QUANTIDADE_LITROS').AsFloat;
      lAbast.ValorLitro      := lQry.FieldByName('VALOR_LITRO').AsCurrency;
      lAbast.Imposto         := lQry.FieldByName('IMPOSTO').AsCurrency;
      lAbast.ValorTotal      := lQry.FieldByName('VALOR_TOTAL').AsCurrency;
      lAbast.Bomba           := lBomba;

      Result.Add(lAbast);
      lQry.Next;
    end;
  finally
    lQry.Free;
  end;
end;

function TDAOAbastecimento.ListTank: TObjectList<TTanque>;
var
  lQry: TFDQuery;
  lTanque: TTanque;
begin
  Result := Nil;
  lQry := TFDQuery.Create(nil);
  try
    lQry.Connection := FConnection;

    lQry.Open;
    while not lQry.Eof do
    begin
      lTanque := TTanque.Create;
      lTanque.IdTanque        := lQry.FieldByName('ID_TANQUE').AsInteger;
      lTanque.TipoCombustivel := lQry.FieldByName('TIPO_COMBUSTIVEL').AsString;
      lTanque.CapacidadeLitros:= lQry.FieldByName('CAPACIDADE_LITROS').AsFloat;
      lTanque.EstoqueLitros   := lQry.FieldByName('ESTOQUE_LITROS').AsFloat;
      Result.Add(lTanque);
      lQry.Next;
    end;
  finally
    lQry.Free;
  end;
end;

class function TDAOAbastecimento.New(pConnection: TFDConnection): iDAOAbastecimento;
begin
  Result := Self.Create(pConnection);
end;

function TDAOAbastecimento.Update(pEntity: TAbastecimento): Boolean;
var
  lQry: TFDQuery;
begin
  lQry := TFDQuery.Create(nil);
  try
    lQry.Connection := FConnection;
    lQry.SQL.Add(' UPDATE ABASTECIMENTO             ');
    lQry.SQL.Add(' SET ID_BOMBA = :BOMBA,           ');
    lQry.SQL.Add('     QUANTIDADE_LITROS = :LITROS, ');
    lQry.SQL.Add('     VALOR_LITRO = :VALOR,        ');
    lQry.SQL.Add('     IMPOSTO = :IMPOSTO,          ');
    lQry.SQL.Add('     VALOR_TOTAL = :TOTAL         ');
    lQry.SQL.Add(' WHERE ID_ABASTECIMENTO = :ID     ');

    lQry.ParamByName('BOMBA').AsInteger   := pEntity.Bomba.IdBomba;
    lQry.ParamByName('LITROS').AsFloat    := pEntity.QuantidadeLitros;
    lQry.ParamByName('VALOR').AsCurrency  := pEntity.ValorLitro;
    lQry.ParamByName('IMPOSTO').AsCurrency:= pEntity.Imposto;
    lQry.ParamByName('TOTAL').AsCurrency  := pEntity.ValorTotal;
    lQry.ParamByName('ID').AsInteger      := pEntity.IdAbastecimento;
    lQry.ExecSQL;
    Result := True;
  finally
    lQry.Free;
  end;
end;

end.
