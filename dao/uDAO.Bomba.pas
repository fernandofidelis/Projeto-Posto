unit uDAO.Bomba;

interface

uses
  uDAO.Generic.Int, FireDAC.Comp.Client, uBomba, System.Generics.Collections,
  uTanque, FireDAC.Stan.Param, Data.DB, System.UITypes, FireDAC.Stan.Error,
  Vcl.Dialogs;

type
  TDAOBomba = class(TInterfacedObject, iDAOBomba)
  private
    FConnection: TFDConnection;
  public
    constructor Create(pConnection: TFDConnection);
    class function New(pConnection: TFDConnection): iDAOBomba;
    function Insert(pEntity: TBomba): Boolean;
    function Update(pEntity: TBomba): Boolean;
    function Delete(pEntity: TBomba): Boolean;
    function List:TObjectList<TBomba>;
    function FindById(pId: Integer): TBomba;
  end;

implementation

{ TDAOBomba }

constructor TDAOBomba.Create(pConnection: TFDConnection);
begin
  FConnection := pConnection;
end;

function TDAOBomba.Delete(pEntity: TBomba): Boolean;
var
  lQry: TFDQuery;
begin
  lQry := TFDQuery.Create(nil);
  try
    lQry.Connection := FConnection;
    lQry.SQL.Add(' DELETE FROM BOMBA    ');
    lQry.SQL.Add(' WHERE ID_BOMBA = :ID ');
    lQry.ParamByName('ID').AsInteger := pEntity.IdBomba;
    try
      lQry.ExecSQL;
        Result := lQry.RowsAffected > 0;
    except
      on E: EFDDBEngineException do
      begin
        if E.Kind = ekFKViolated then
        begin
          MessageDlg('Não é possível excluir: registro está em uso por outra tela/tabela.',
                     mtError, [mbOK], 0);
          Exit(False);
        end;
        raise;
      end;
    end;
  finally
    lQry.Free;
  end;
end;

function TDAOBomba.FindById(pId: Integer): TBomba;
var
  lQry: TFDQuery;
  lTanque: TTanque;
begin
  Result := Nil;
  lQry := TFDQuery.Create(nil);
  try
    lQry.Connection := FConnection;
    lQry.SQL.Add(' SELECT                            ');
    lQry.SQL.Add('   B.ID_BOMBA,                     ');
    lQry.SQL.Add('   B.NUMERO_BOMBA,                 ');
    lQry.SQL.Add('   T.TIPO_COMBUSTIVEL,             ');
    lQry.SQL.Add('   T.CAPACIDADE_LITROS             ');
    lQry.SQL.Add(' FROM BOMBA B                      ');
    lQry.SQL.Add(' INNER JOIN TANQUE T               ');
    lQry.SQL.Add('    ON (T.ID_TANQUE = B.ID_TANQUE) ');
    lQry.SQL.Add(' WHERE B.ID_BOMBA = :ID            ');
    lQry.ParamByName('ID').AsInteger := pId;
    lQry.Open;

    if not lQry.IsEmpty then
    begin
      lTanque := TTanque.Create;
      lTanque.IdTanque        := lQry.FieldByName('ID_TANQUE').AsInteger;
      lTanque.TipoCombustivel := lQry.FieldByName('TIPO_COMBUSTIVEL').AsString;
      lTanque.CapacidadeLitros:= lQry.FieldByName('CAPACIDADE_LITROS').AsFloat;

      Result := TBomba.Create;
      Result.IdBomba    := lQry.FieldByName('ID_BOMBA').AsInteger;
      Result.NumeroBomba:= lQry.FieldByName('NUMERO_BOMBA').AsInteger;
      Result.Tanque     := lTanque;
    end;
  finally
    lQry.Free;
  end;
end;

function TDAOBomba.Insert(pEntity: TBomba): Boolean;
var
  lQry: TFDQuery;
begin
  lQry := TFDQuery.Create(nil);
  try
    lQry.Connection := FConnection;
    lQry.SQL.Add(' INSERT INTO BOMBA ( ');
    lQry.SQL.Add('   NUMERO_BOMBA,     ');
    lQry.SQL.Add('   ID_TANQUE)        ');
    lQry.SQL.Add(' VALUES (            ');
    lQry.SQL.Add('   :NUMERO,          ');
    lQry.SQL.Add('   :TANQUE)          ');
    lQry.ParamByName('NUMERO').AsInteger := pEntity.NumeroBomba;
    lQry.ParamByName('TANQUE').AsInteger := pEntity.Tanque.IdTanque;
    lQry.ExecSQL;
    Result := True;
  finally
    lQry.Free;
  end;
end;

function TDAOBomba.List: TObjectList<TBomba>;
var
  lQry: TFDQuery;
  lBomba: TBomba;
  lTanque: TTanque;
begin
  Result := TObjectList<TBomba>.Create;
  lQry := TFDQuery.Create(nil);
  try
    lQry.Connection := FConnection;
    lQry.SQL.Add(' SELECT                            ');
    lQry.SQL.Add('   B.ID_BOMBA,                     ');
    lQry.SQL.Add('   B.NUMERO_BOMBA,                 ');
    lQry.SQL.Add('   T.ID_TANQUE,                    ');
    lQry.SQL.Add('   T.TIPO_COMBUSTIVEL,             ');
    lQry.SQL.Add('   T.CAPACIDADE_LITROS,            ');
    lQry.SQL.Add('   T.VALOR                         ');
    lQry.SQL.Add(' FROM BOMBA B                      ');
    lQry.SQL.Add(' INNER JOIN TANQUE T               ');
    lQry.SQL.Add('    ON (T.ID_TANQUE = B.ID_TANQUE) ');
    lQry.SQL.Add(' ORDER BY B.ID_BOMBA               ');
    lQry.Open;
    while not lQry.Eof do
    begin
      lTanque := TTanque.Create;
      lTanque.IdTanque        := lQry.FieldByName('ID_TANQUE').AsInteger;
      lTanque.TipoCombustivel := lQry.FieldByName('TIPO_COMBUSTIVEL').AsString;
      lTanque.CapacidadeLitros:= lQry.FieldByName('CAPACIDADE_LITROS').AsFloat;
      lTanque.Valor           := lQry.FieldByName('VALOR').AsFloat;

      lBomba := TBomba.Create;
      lBomba.IdBomba    := lQry.FieldByName('ID_BOMBA').AsInteger;
      lBomba.NumeroBomba:= lQry.FieldByName('NUMERO_BOMBA').AsInteger;
      lBomba.Tanque     := lTanque;
      Result.Add(lBomba);
      lQry.Next;
    end;
  finally
    lQry.Free;
  end;
end;

class function TDAOBomba.New(pConnection: TFDConnection): iDAOBomba;
begin
  Result := Self.Create(pConnection);
end;

function TDAOBomba.Update(pEntity: TBomba): Boolean;
var
  lQry: TFDQuery;
begin
  lQry := TFDQuery.Create(nil);
  try
    lQry.Connection := FConnection;
    lQry.SQL.Add(' UPDATE BOMBA                ');
    lQry.SQL.Add(' SET NUMERO_BOMBA = :NUMERO, ');
    lQry.SQL.Add('     ID_TANQUE = :TANQUE     ');
    lQry.SQL.Add(' WHERE ID_BOMBA = :ID        ');
    lQry.ParamByName('NUMERO').AsInteger := pEntity.NumeroBomba;
    lQry.ParamByName('TANQUE').AsInteger := pEntity.Tanque.IdTanque;
    lQry.ParamByName('ID').AsInteger     := pEntity.IdBomba;
    lQry.ExecSQL;
    Result := True;
  finally
    lQry.Free;
  end;
end;

end.
