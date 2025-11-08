unit uDAO.Generic.Int;

interface

uses
  System.Generics.Collections, uTanque, uBomba, uAbastecimento;

type
  iDAOGeneric<T: Class> = interface
  ['{56D0AFED-C584-49A9-BF79-3CE135BA019E}']
    function Insert(pEntity: T): Boolean;
    function Update(pEntity: T): Boolean;
    function Delete(pEntity: T): Boolean;
    function List:TObjectList<T>;
    function FindById(pId: Integer): T;
  end;

  iDAOTanque = interface(iDAOGeneric<TTanque>)
  end;
  iDAOBomba = interface(iDAOGeneric<TBomba>)
  end;
  iDAOAbastecimento = interface(iDAOGeneric<TAbastecimento>)
  end;

implementation

end.
