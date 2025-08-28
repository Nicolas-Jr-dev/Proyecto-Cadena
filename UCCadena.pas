unit UCCadena;

interface
uses SySUtils;
const
    MaxC=2048;
    Vocales=['A','E','I','O','U','Ü','Á','É','Í','Ó','Ú','á','é','í','ó','ú','ü'];
    Consonantes=['A'..'Z']-Vocales;
    Alfabeto=['A'..'Z']+Vocales;
    Separadores=[' ',',',';',',','_','.'];
    SeparadorNum=[' ',';'];
    Numero=['0'..'9','-'];
    Fecha=['0'..'9','-','+','/','-'];
    NumPar=['2','4','6','8'];
    NumImpar=['1','3','5','7','9'];
    NameComp=Alfabeto+[' ','.'];
type
  Cadena = Class
    private
      Caracteres: Array[1..MaxC] of char;
      Longitud: Word;
    public
       Function Long: Word;
       Function GetString: String;
       Function GetChar(p: Word): Char;
       Function CantVocales: byte;
       Function CantConsonantes: byte;
       Function CantEndConsonantes: byte;
       Function CantBeginVocales: byte;
       Function CantPalabras: byte;
       Function NextWord(var i: word): String;
       Function NextNumber(var i: word): String;
       Function NextFecha(var i: word): string;
       Function NextNumber2(var i: word; s: string): string;
       Function CantBeginEndVocal: byte;
       Function GetWord(p: word): string;
       function CountWordRep: byte;
       function CantCharRep(s: string): byte;
       function NombreMes(numeroMes: word): string;
       function CantFechas: byte;
       function CantNumeros: byte;

       Procedure SetString(s: String);
       Procedure DeleteChar(p: Word);
       Procedure DeleteCharC(c: Char);
       Procedure AddChar(c: Char);
       Procedure ModChar(p: Word; c: Char);
       Procedure InsChar(p: Word; c: Char);
       Procedure Intercambiar(i,j: word);
       Procedure Invertir;
       Procedure DeleteWord(p: word);
       Procedure AddWord(s: String);
       Procedure ModWord(p: Word; s: string);
       Procedure ModWord2(p: Word; s: string);
       Procedure ModNumber(p: word; s: string);
       Procedure InsWord(p: word; s: string);
       Procedure InvertirWord(p: word);
       Procedure DelWordP(s: String);
       Procedure ModFecha;

  End;
implementation

{ Cadena }

procedure Cadena.AddChar(c: Char);
begin
  Inc(Longitud);
  Caracteres[Longitud]:=c;
end;

procedure Cadena.DeleteChar(p: Word);
var
  i: Word;
begin
  for i := p to Longitud-1 do
  begin
    caracteres[i]:=Caracteres[i+1];
  end;
  Dec(Longitud);
end;

procedure Cadena.DeleteCharC(c: Char);
var i: word;
begin
   i:=1;
   while Caracteres[i]<>c do
   begin
     inc(i);
   end;
   DeleteChar(i);
end;

procedure Cadena.AddWord(s: String);
Var i,j: word;
begin
  Longitud:=Longitud+Length(s)+1;
  Caracteres[Longitud-Length(s)]:=' ';
  j:=1;
  for i:=Longitud-Length(s)+1 to Longitud do
  begin
    Caracteres[i]:=s[j];
    Inc(j);
  end;
end;

procedure Cadena.DeleteWord(p: word);
var i,j,k,m: word;
    s: string;
begin
  i:=1;
  j:=0;
  repeat
    s:=NextWord(i);
    inc(j);
  until (i>=Longitud) or (j=p);
  k:=i-Length(s);
  for m := 1 to length(s) do
  begin
    deletechar(k);
  end;
end;

procedure Cadena.DelWordP(s: String);
begin

end;

function Cadena.CantBeginEndVocal: byte;
var i: word;
    c,n: byte;
    s: String;
begin
  c:=0; i:=1;
  repeat
    s:=NextWord(i);
    n:=Length(s);
    if (s<>'') and (UpCase(s[1]) in Vocales) and (UpCase(s[n]) in Vocales) then
    begin
      Inc(c);
    end;
  until i>=Longitud;
  result:=c;
end;

function Cadena.CantBeginVocales: byte;
var i: word;
    c: byte;
begin
  c:=0;
  if UpCase(Caracteres[1]) in Vocales then
  begin
    Inc(c);
  end;
  for i := 2 to Longitud do
  begin
    if not(UpCase(Caracteres[i-1]) in Alfabeto) and (UpCase(Caracteres[i]) in Vocales) then
    begin
      Inc(c);
    end;
  end;
  result:=c;
end;

function Cadena.CantConsonantes: byte;
var c: byte;
    i: word;
begin
  c:=0;
  for i := 1 to Longitud do
  begin
    if UpCase(Caracteres[i]) in Consonantes then
    begin
      Inc(c);
    end;
  end;
  result:=c;
end;

function Cadena.CantEndConsonantes: byte;
var i: word;
    c: byte;
begin
  c:=0;
  for i := 1 to Longitud-1 do
  begin
    if (UpCase(Caracteres[i]) in Consonantes) and not(UpCase(Caracteres[i+1]) in Alfabeto) then
    begin
      Inc(c);
    end;
  end;
  if Caracteres[Longitud] in Consonantes then
  begin
    Inc(c);
  end;
  result:=c;
end;

function Cadena.CantFechas: byte;
var c: byte;
    i: word;
    s:string;
begin
  c:=0; i:=1;
  repeat
    s:=NextFecha(i);
    if s<>'' then
      Inc(c);
  until i>=Longitud;
  result:=c;
end;

function Cadena.CantNumeros: byte;
var c: byte;
    i: word;
    s:string;
begin
  c:=0; i:=1;
  repeat
    s:=NextNumber(i);
    if s<>'' then
      Inc(c);
  until i>=Longitud;
  result:=c;
end;
function Cadena.CantPalabras: byte;
var c: byte;
    i: word;
    s:string;
begin
  c:=0; i:=1;
  repeat
    s:=NextWord(i);
    if s<>'' then
      Inc(c);
  until i>=Longitud;
  result:=c;
end;

function Cadena.CantVocales: byte;
var c: byte;
    i: word;
begin
  c:=0;
  for i := 1 to Longitud do
  begin
    if UpCase(Caracteres[i]) in Vocales then
    begin
      Inc(c);
    end;
  end;
  result:=c;
end;

function Cadena.CountWordRep: byte;
var  i,j,k,c: word;
     s,r,t: string;
begin
   i:=1;
   c:=0;
   while (i<=Longitud) do
   begin
     s:=NextWord(i);
     if CantCharRep(s)>=2 then
     begin
       inc(c);
     end;
   end;
   result:=c;
end;

function Cadena.GetChar(p: Word): Char;
begin
  result:=Caracteres[p];
end;

function Cadena.GetString: String;
var s: String;
  i: Integer;
begin
  s:='';
  for i := 1 to Longitud do
  begin
    s:=s+Caracteres[i];
  end;
  result:=s;
end;

function Cadena.GetWord(p: word): string;
var i: word;
    c,n: byte;
    s: string;
begin
  c:=1; i:=1;
  while c<=p do
  begin
    s:=NextWord(i);
    Inc(c);
  end;
  result:=s;
end;

procedure Cadena.InsChar(p: Word; c: Char);
var i: word;
begin
  Inc(Longitud);
  for i := Longitud downto p+1 do
  begin
    Caracteres[i]:=Caracteres[i-1];
  end;
  Caracteres[p]:=c;
end;

procedure Cadena.InsWord(p: word; s: string);
var i,j,k,m,l: Word;
    aux, x: string;
begin
  i:=1;
  j:=0;
  repeat
    x:=NextWord(i);
    inc(j);
  until (i>=Longitud) or (j=p);
  if (p>0) and (p<=CantPalabras) then
  begin
      k:=i-Length(x);
      l:=1;
      for m := 1 to length(s) do
      begin
        insChar(k,s[l]);
        inc(k);
        inc(l);
      end;
      insChar(k,' ');
  end else if (p=CantPalabras+1) then begin
    AddWord(s);
  end else raise Exception.Create('Error de Rango');
end;

procedure Cadena.Intercambiar(i, j: Word);
var x: char;
begin
  x:=Caracteres[i];
  Caracteres[i]:=Caracteres[j];
  Caracteres[j]:=x;
end;

procedure Cadena.Invertir;
var
  i,j: Word;
begin
  j:=Longitud;
  for i := 1 to Longitud div 2 do
  begin
    Intercambiar(i,j);
    Dec(j);
  end;
end;

procedure Cadena.InvertirWord(p: word);
var i,j,k,l,m: word;
    s,x: string;
begin
  i:=1;
  j:=0;
  repeat
    x:=NextWord(i);
    inc(j);
  until (i>=Longitud) or (j=p);
  s:='';
  for k := 1 to length(x) do
    begin
      s:=x[k]+s;
    end;
  modWord(p,s);
end;

function Cadena.Long: Word;
begin
  Result:=Longitud;
end;

procedure Cadena.ModChar(p: Word; c: Char);
begin
  caracteres[p]:=c;
end;

procedure Cadena.ModFecha;
var i,j,n,p,c,k,l: word;
    s,t,r: string;
begin
   p:=0;
   i:=1;
   k:=0;
   l:=CantFechas;
   while k<l do
   begin
      c:=0; j:=1;
      t:=NextFecha(i);
      while c<2 do
      begin
        r:=NextNumber2(j,t);
        inc(p);
        inc(c);
      end;
      n:=abs(StrToInt(r));
      s:=NombreMes(n);
      i:=i+Length(s)-Length(r);
      ModNumber(p,s);
      inc(k);
   end;
end;

procedure Cadena.ModNumber(p: word; s: string);
var i,j,k,l,m: word;
    x: string;
begin
  i:=1;
  j:=0;
  repeat
    x:=NextNumber(i);
    inc(j);
  until (i>=Longitud) or (j=p);
 if (p > 0) and (p <= CantNumeros) then
  begin
    k := i - Length(x);
    if Length(s) = Length(x) then
    begin
      l := 1;
      for m := 1 to Length(s) do
      begin
        ModChar(k, s[l]);
        Inc(k);
        Inc(l);
      end;
    end else if Length(s) < Length(x) then begin
      l := 1;
      for m := 1 to Length(s) do
      begin
        ModChar(k, s[l]);
        Inc(k);
        Inc(l);
      end;
      for m := 1 to Length(x) - Length(s) do
      begin
        DeleteChar(k);
      end;
    end else begin
      l := 1;
      for m := 1 to Length(x) do
      begin
        ModChar(k, s[l]);
        Inc(k);
        Inc(l);
      end;
      for m:=Length(x) + 1 to Length(s) do
      begin
        InsChar(k, s[l]);
        Inc(k);
        Inc(l);
      end;
    end;
  end else raise Exception.Create('Error de Rango');
end;

procedure Cadena.ModWord(p: Word; s: string);
var i,j,k,l,m: word;
    x: string;
begin
  i:=1;
  j:=0;
  repeat
    x:=NextWord(i);
    inc(j);
  until (i>=Longitud) or (j=p);
  if (p>0) and (p<=CantPalabras) then
  begin
      k:=i-Length(x);
      l:=1;
      for m := 1 to length(s) do
      begin
        modChar(k,s[l]);
        inc(k);
        inc(l);
      end;
  end else raise Exception.Create('Error de Rango');
end;

procedure Cadena.ModWord2(p: Word; s: string);
var i,j,k,l,m: word;
    x: string;
begin
  i:=1;
  j:=0;
  repeat
    x:=NextWord(i);
    inc(j);
  until (i>=Longitud) or (j=p);
 if (p > 0) and (p <= CantPalabras) then
  begin
    k := i - Length(x);
    if Length(s) = Length(x) then
    begin
      l := 1;
      for m := 1 to Length(s) do
      begin
        ModChar(k, s[l]);
        Inc(k);
        Inc(l);
      end;
    end else if Length(s) < Length(x) then begin
      l := 1;
      for m := 1 to Length(s) do
      begin
        ModChar(k, s[l]);
        Inc(k);
        Inc(l);
      end;
      for m := 1 to Length(x) - Length(s) do
      begin
        DeleteChar(k);
      end;
    end else begin
      l := 1;
      for m := 1 to Length(x) do
      begin
        ModChar(k, s[l]);
        Inc(k);
        Inc(l);
      end;
      for m:=Length(x) + 1 to Length(s) do
      begin
        InsChar(k, s[l]);
        Inc(k);
        Inc(l);
      end;
    end;
  end else raise Exception.Create('Error de Rango');
end;

 function Cadena.NextFecha(var i: word): string;
var s: String;
begin
  while (i<=Longitud) and not (Caracteres[i] in Fecha) do
  begin
    inc(i);
  end;
  s:='';
  while (i<=Longitud) and (Caracteres[i] in Fecha) do
    begin
      s:=s+Caracteres[i];
      inc(i);
    end;
    Result:=s;
end;

function Cadena.NextNumber(var i: word): String;
var s: String;
begin
  while (i<=Longitud) and not (Caracteres[i] in Numero) do
  begin
    inc(i);
  end;
  s:='';
  while (i<=Longitud) and (Caracteres[i] in Numero) do
    begin
      s:=s+Caracteres[i];
      inc(i);
    end;
    Result:=s;
end;

function Cadena.NextNumber2(var i: word; s: string): string;
var t: String;
begin
  while (i<=Length(s)) and not (s[i] in Numero) do
  begin
    inc(i);
  end;
  t:='';
  while (i<=Length(s)) and (s[i] in Numero) do
    begin
      t:=t+s[i];
      inc(i);
    end;
    Result:=t;
end;

function Cadena.NextWord(var i: word): String;
Var
   s:string;
begin
  while (i<=Longitud) and not (UpCase(Caracteres[i]) in Alfabeto) do
  begin
    inc(i);
  end;
  s:='';
  while (i<=Longitud) and (UpCase(Caracteres[i]) in Alfabeto) do
    begin
      s:=s+Caracteres[i];
      inc(i);
    end;
    Result:=s;
end;

function Cadena.NombreMes(numeroMes: word): string;
begin
    case numeroMes of
        1: Result := 'Enero';
        2: Result := 'Febrero';
        3: Result := 'Marzo';
        4: Result := 'Abril';
        5: Result := 'Mayo';
        6: Result := 'Junio';
        7: Result := 'Julio';
        8: Result := 'Agosto';
        9: Result := 'Septiembre';
        10: Result := 'Octubre';
        11: Result := 'Noviembre';
        12: Result := 'Diciembre';
      else
        Result := 'Mes inválido';
      end;
end;

procedure Cadena.SetString(s: String);
var
  i: Integer;
begin
  Longitud:=Length(s);
  for i := 1 to Longitud do
  begin
    Caracteres[i]:=s[i];
  end;
end;

function Cadena.CantCharRep(s: string): byte;
var i,j,cs,cp: word;
begin
  i:=1;
  cp:=0;
  while (i<Length(s)) do
  begin
    cs:=0;
    j:=i+1;
    while (j<=Length(s)) and (cs<1) do
    begin
      if (UpCase(s[i])=UpCase(s[j])) and (UpCase(s[i])in Consonantes) and (UpCase(s[j])in Consonantes) then
      begin
        inc(cs);
      end;
      inc(j);
    end;
    inc(i);
    if cs=1 then
    begin
      inc(cp);
    end;
  end;
  result:=cp;
end;

end.
