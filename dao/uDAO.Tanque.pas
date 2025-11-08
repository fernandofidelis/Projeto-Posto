unit uDAO.Tanque;

interface

uses
  uDAO.Generic.Int, FireDAC.Comp.Client, uTanque, System.Generics.Collections,
  FireDAC.Stan.Param, Data.DB, System.UITypes, FireDAC.Stan.Error, Vcl.Dialogs;

type
  TDAOTanque = class(TInterfacedObject, iDAOTanque)
  private
    FConnection: TFDConnection;
  public
    constructor Create(pConnection: TFDConnection);
    class function New(pConnection: TFDConnection): iDAOTanque;
    function Insert(pEntity: TTanque): Boolean;
    function Update(pEntity: TTanque): Boolean;
    function Delete(pEntity: TTanque): Boolean;
    function List:TObjectList<TTanque>;
    function FindById(pId: Integer): TTanque;
  end;

implementation

{ TDAOTanque }

constructor TDAOTanque.Create(pConnection: TFDConnection);
begin
  FConnection := pConnection;
end;

function TDAOTanque.Delete(pEntity: TTanque): Boolean;
var
  lQry: TFDQuery;
begin
  lQry := TFDQuery.Create(nil);
  try
    lQry.Connection := FConnection;
    lQry.SQL.Add(' DELETE FROM TANQUE    ');
    lQry.SQL.Add(' WHERE ID_TANQUE = :ID ');
    lQry.ParamByName('ID').AsInteger := pEntity.IdTanque;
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

function TDAOTanque.FindById(pId: Integer): TTanque;
var
  lQry: TFDQuery;
begin
  Result := Nil;
  lQry := TFDQuery.Create(nil);
  try
    lQry.Connection := FConnection;
    lQry.SQL.Add(' SELECT                ');
    lQry.SQL.Add('   ID_TANQUE,          ');
    lQry.SQL.Add('   TIPO_COMBUSTIVEL,   ');
    lQry.SQL.Add('   CAPACIDADE_LITROS,  ');
    lQry.SQL.Add('   VALOR               ');
    lQry.SQL.Add(' FROM TANQUE           ');
    lQry.SQL.Add(' WHERE ID_TANQUE = :ID ');
    lQry.ParamByName('ID').AsInteger := pId;
    lQry.Open;
    if (Not lQry.IsEmpty) then
    begin
      Result := TTanque.Create;
      Result.IdTanque        := lQry.FieldByName('ID_TANQUE').AsInteger;
      Result.TipoCombustivel := lQry.FieldByName('TIPO_COMBUSTIVEL').AsString;
      Result.CapacidadeLitros:= lQry.FieldByName('CAPACIDADE_LITROS').AsFloat;
      Result.Valor           := lQry.FieldByName('VALOR').AsFloat;
    end;
  finally
    lQry.Free;
  end;
end;

function TDAOTanque.Insert(pEntity: TTanque): Boolean;
var
  lQry: TFDQuery;
begin
  lQry := TFDQuery.Create(nil);
  try
    lQry.Connection := FConnection;
    lQry.SQL.Add(' INSERT INTO TANQUE ( ');
    lQry.SQL.Add('   TIPO_COMBUSTIVEL,  ');
    lQry.SQL.Add('   CAPACIDADE_LITROS, ');
    lQry.SQL.Add('   VALOR )            ');
    lQry.SQL.Add(' VALUES (             ');
    lQry.SQL.Add('   :TIPO,             ');
    lQry.SQL.Add('   :CAPACIDADE,       ');
    lQry.SQL.Add('   :VALOR)            ');
    lQry.ParamByName('TIPO').AsString     := pEntity.TipoCombustivel;
    lQry.ParamByName('CAPACIDADE').AsFloat:= pEntity.CapacidadeLitros;
    lQry.ParamByName('VALOR').AsFloat     := pEntity.Valor;
    lQry.ExecSQL;
    Result := True;
  finally
    lQry.Free;
  end;
end;

function TDAOTanque.List: TObjectList<TTanque>;
var
  lQry: TFDQuery;
  lTanque: TTanque;
begin
  Result := TObjectList<TTanque>.Create;
  lQry := TFDQuery.Create(nil);
  try
    lQry.Connection := FConnection;
    lQry.SQL.Add(' SELECT               ');
    lQry.SQL.Add('   ID_TANQUE,         ');
    lQry.SQL.Add('   TIPO_COMBUSTIVEL,  ');
    lQry.SQL.Add('   CAPACIDADE_LITROS, ');
    lQry.SQL.Add('   ESTOQUE_LITROS,    ');
    lQry.SQL.Add('   VALOR              ');
    lQry.SQL.Add(' FROM TANQUE          ');
    lQry.SQL.Add(' ORDER BY ID_TANQUE   ');
    lQry.Open;
    while not lQry.Eof do
    begin
      lTanque := TTanque.Create;
      lTanque.IdTanque        := lQry.FieldByName('ID_TANQUE').AsInteger;
      lTanque.TipoCombustivel := lQry.FieldByName('TIPO_COMBUSTIVEL').AsString;
      lTanque.CapacidadeLitros:= lQry.FieldByName('CAPACIDADE_LITROS').AsFloat;
      lTanque.EstoqueLitros   := lQry.FieldByName('ESTOQUE_LITROS').AsFloat;
      lTanque.Valor           := lQry.FieldByName('VALOR').AsFloat;
      Result.Add(lTanque);
      lQry.Next;
    end;
  finally
    lQry.Free;
  end;
end;

class function TDAOTanque.New(pConnection: TFDConnection): iDAOTanque;
begin
  Result := Self.Create(pConnection);
end;

function TDAOTanque.Update(pEntity: TTanque): Boolean;
var
  lQry: TFDQuery;
begin
  lQry := TFDQuery.Create(nil);
  try
    lQry.Connection := FConnection;
    lQry.SQL.Add(' UPDATE TANQUE                       ');
    lQry.SQL.Add(' SET TIPO_COMBUSTIVEL = :TIPO,       ');
    lQry.SQL.Add('     CAPACIDADE_LITROS = :CAPACIDADE,');
    lQry.SQL.Add('     VALOR = :VALOR                  ');
    lQry.SQL.Add(' WHERE ID_TANQUE = :ID               ');

    lQry.ParamByName('TIPO').AsString     := pEntity.TipoCombustivel;
    lQry.ParamByName('CAPACIDADE').AsFloat:= pEntity.CapacidadeLitros;
    lQry.ParamByName('VALOR').AsFloat     := pEntity.Valor;
    lQry.ParamByName('ID').AsInteger      := pEntity.IdTanque;
    lQry.ExecSQL;
    Result := True;
  finally
    lQry.Free;
  end;
end;

end.
