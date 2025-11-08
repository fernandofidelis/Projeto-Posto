unit uTanque;

interface

uses
  System.Generics.Collections;

type
  TTanque = class
  private
    FIdTanque: integer;
    FTipoCombustivel: string;
    FCapacidadeLitros: double;
    FEstoqueLitros: double;
    FValor: double;
  public
    destructor Destroy; override;
    property IdTanque: integer read FIdTanque write FIdTanque;
    property TipoCombustivel: string read FTipoCombustivel write FTipoCombustivel;
    property CapacidadeLitros: Double read FCapacidadeLitros write FCapacidadeLitros;
    property EstoqueLitros: Double read FEstoqueLitros write FEstoqueLitros;
    property Valor: Double read FValor write FValor;
  end;

implementation

{ TTanque }

{ TTanque }

destructor TTanque.Destroy;
begin

  inherited;
end;

end.
