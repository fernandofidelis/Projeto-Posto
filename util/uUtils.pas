unit uUtils;

interface

uses
  System.SysUtils, System.Character, System.StrUtils, Vcl.StdCtrls;

function RemoveAcentuacao(pTexto: String): String;
procedure SomenteNumeros(Sender: TObject; var Key: Char);

implementation

function RemoveAcentuacao(pTexto: String): String;
const
  Acentos  = 'ÁÀÂÃÄÉÈÊËÍÌÎÏÓÒÔÕÖÚÙÛÜÇáàâãäéèêëíìîïóòôõöúùûüçÑñ';
  SemAcent = 'AAAAAEEEEIIIIOOOOOUUUUCaaaaaeeeeiiiiooooouuuucNn';
begin
  var S := pTexto;
  for var i := 1 to Length(S) do
  begin
    var p := Pos(S[i], Acentos);
    if p > 0 then
      S[i] := SemAcent[p];
  end;
  Result := LowerCase(S);
end;

procedure SomenteNumeros(Sender: TObject; var Key: Char);
begin
  if not (Key in ['0'..'9', ',', '.', #8, #9]) then
    Key := #0;

  if (Key in [',', '.']) and (Pos(Key, (Sender as TEdit).Text) > 0) then
    Key := #0;
end;

end.
