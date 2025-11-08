unit uBomba;

interface

uses
  System.Generics.Collections, uTanque;

type
  TBomba = class
  private
    FIdBomba: integer;
    FnumeroBomba: integer;
    FTanque: TTanque;
  public
    constructor Create;
    destructor Destroy; override;
    property IdBomba: Integer read FIdBomba write FIdBomba;
    property NumeroBomba: Integer read FNumeroBomba write FNumeroBomba;
    property Tanque: TTanque read FTanque write FTanque;
  end;

implementation

{ TBombas }

constructor TBomba.Create;
begin
  FTanque := TTanque.Create;
end;

destructor TBomba.Destroy;
begin
  inherited;
end;

end.
