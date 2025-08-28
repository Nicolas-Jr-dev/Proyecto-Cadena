unit UFPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Menus, UCCadena;

type
  TForm1 = class(TForm)
    Label3: TLabel;
    MainMenu1: TMainMenu;
    Mtodos1: TMenuItem;
    Long: TMenuItem;
    AddChar: TMenuItem;
    DelChar: TMenuItem;
    GetChar: TMenuItem;
    DelCharC: TMenuItem;
    ModChar: TMenuItem;
    InsChar: TMenuItem;
    CountVocal: TMenuItem;
    CountCons: TMenuItem;
    CountEndCons: TMenuItem;
    CountBeginVocal: TMenuItem;
    CountBeginEndVocal: TMenuItem;
    CountPalabra: TMenuItem;
    InvertirString: TMenuItem;
    MtodosPalabras1: TMenuItem;
    AdicionarPalabra1: TMenuItem;
    EliminarPalabra2: TMenuItem;
    EliminarPalabraconSub2: TMenuItem;
    PosiciondeSubenCad1: TMenuItem;
    InvertirpalabraconPosicion1: TMenuItem;
    Edit1: TEdit;
    Label4: TLabel;
    Label2: TLabel;
    Label1: TLabel;
    Label5: TLabel;
    Edit5: TEdit;
    Edit4: TEdit;
    Edit3: TEdit;
    Edit2: TEdit;
    ObtenerPalabra1: TMenuItem;
    InsertarPalabra1: TMenuItem;
    Examen1: TMenuItem;
    Verificar2repetidosenPalabra1: TMenuItem;
    CantidadPalabrasExamen1: TMenuItem;
    ModificarPalabra1: TMenuItem;
    ModificarFecha1: TMenuItem;
    procedure LongClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure AddCharClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure DelCharClick(Sender: TObject);
    procedure GetCharClick(Sender: TObject);
    procedure DelCharCClick(Sender: TObject);
    procedure ModCharClick(Sender: TObject);
    procedure InsCharClick(Sender: TObject);
    procedure CountVocalClick(Sender: TObject);
    procedure CountConsClick(Sender: TObject);
    procedure CountEndConsClick(Sender: TObject);
    procedure CountBeginVocalClick(Sender: TObject);
    procedure CountPalabraClick(Sender: TObject);
    procedure CountBeginEndVocalClick(Sender: TObject);
    procedure InvertirStringClick(Sender: TObject);
    procedure AdicionarPalabra1Click(Sender: TObject);
    procedure ObtenerPalabra1Click(Sender: TObject);
    procedure InsertarPalabra1Click(Sender: TObject);
    procedure EliminarPalabra2Click(Sender: TObject);
    procedure Verificar2repetidosenPalabra1Click(Sender: TObject);
    procedure CantidadPalabrasExamen1Click(Sender: TObject);
    procedure ModificarPalabra1Click(Sender: TObject);
    procedure InvertirpalabraconPosicion1Click(Sender: TObject);
    procedure ModificarFecha1Click(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  C: Cadena;
implementation

{$R *.dfm}

procedure TForm1.AddCharClick(Sender: TObject);
begin
  C.SetString(Edit1.Text);
  C.AddChar(Edit3.Text[1]);
  Edit5.Text:=C.GetString;
end;

procedure TForm1.AdicionarPalabra1Click(Sender: TObject);
begin
  C.SetString(Edit1.Text);
  C.AddWord(Edit4.Text);
  Edit5.Text:=C.GetString;
end;

procedure TForm1.BorrarClick(Sender: TObject);
begin
  Edit1.Text:='';
  Edit2.Text:='';
  Edit3.Text:='';
  Edit4.Text:='';
  Edit5.Text:='';
end;

procedure TForm1.CantidadPalabrasExamen1Click(Sender: TObject);
begin
  C.SetString(Edit1.Text);
  Edit5.Text:=IntToStr(C.CountWordRep);
end;

procedure TForm1.CountBeginEndVocalClick(Sender: TObject);
begin
  C.SetString(Edit1.Text);
  Edit5.Text:=IntToStr(C.CantBeginEndVocal);
end;

procedure TForm1.CountBeginVocalClick(Sender: TObject);
begin
  C.SetString(Edit1.Text);
  Edit5.Text:=IntToStr(C.CantBeginVocales);
end;

procedure TForm1.CountConsClick(Sender: TObject);
begin
  C.SetString(Edit1.Text);
  Edit5.Text:=IntToStr(C.CantConsonantes);
end;

procedure TForm1.CountEndConsClick(Sender: TObject);
begin
  C.SetString(Edit1.Text);
  Edit5.Text:=IntToStr(C.CantEndConsonantes);
end;

procedure TForm1.CountPalabraClick(Sender: TObject);
begin
  C.SetString(Edit1.Text);
  Edit5.Text:=IntToStr(C.CantPalabras);
end;

procedure TForm1.CountVocalClick(Sender: TObject);
begin
  C.SetString(Edit1.Text);
  Edit5.Text:=IntToStr(C.CantVocales);
end;

procedure TForm1.DelCharCClick(Sender: TObject);
begin
  C.SetString(Edit1.Text);
  C.DeleteCharC(Edit3.Text[1]);
  Edit5.Text:=C.GetString;
end;

procedure TForm1.DelCharClick(Sender: TObject);
begin
  C.SetString(Edit1.Text);
  C.DeleteChar(StrToInt(Edit2.Text));
  Edit5.Text:=C.GetString;
end;

procedure TForm1.EliminarPalabra2Click(Sender: TObject);
begin
  C.SetString(Edit1.Text);
  C.deleteWord(StrToInt(Edit2.Text));
  Edit5.Text:=C.GetString;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  C:=Cadena.Create;
end;

procedure TForm1.GetCharClick(Sender: TObject);
begin
  C.SetString(Edit1.Text);
  Edit5.Text:=C.GetChar(StrToInt(Edit2.Text));
end;

procedure TForm1.InsCharClick(Sender: TObject);
begin
  C.SetString(Edit1.Text);
  C.InsChar(StrToInt(Edit2.Text),Edit3.Text[1]);
  Edit5.Text:=C.GetString;
end;

procedure TForm1.InsertarPalabra1Click(Sender: TObject);
begin
  C.SetString(Edit1.Text);
  C.InsWord(StrToInt(Edit2.Text),Edit4.Text);
  Edit5.Text:=C.GetString;
end;

procedure TForm1.InvertirpalabraconPosicion1Click(Sender: TObject);
begin
  C.SetString(Edit1.Text);
  C.InvertirWord(StrToInt(Edit2.Text));
  Edit5.Text:=C.GetString;
end;

procedure TForm1.InvertirStringClick(Sender: TObject);
begin
  C.SetString(Edit1.Text);
  C.Invertir;
  Edit5.Text:=C.GetString;
end;

procedure TForm1.LongClick(Sender: TObject);
begin
  C.SetString(Edit1.Text);
  Edit5.Text:=IntToStr(C.Long);
end;

procedure TForm1.ModCharClick(Sender: TObject);
begin
  C.SetString(Edit1.Text);
  C.ModChar(StrToInt(Edit2.Text),Edit3.Text[1]);
  Edit5.Text:=C.GetString;
end;

procedure TForm1.ModificarFecha1Click(Sender: TObject);
begin
  C.SetString(Edit1.Text);
  C.ModFecha;
  Edit5.Text:=C.GetString;
end;

procedure TForm1.ModificarPalabra1Click(Sender: TObject);
begin
  C.SetString(Edit1.Text);
  C.ModWord2(StrToInt(Edit2.Text),Edit4.Text);
  Edit5.Text:=C.GetString;
end;

procedure TForm1.ObtenerPalabra1Click(Sender: TObject);
begin
  C.SetString(Edit1.Text);
  Edit5.Text:=C.GetWord(StrToInt(Edit2.Text));
end;

procedure TForm1.Verificar2repetidosenPalabra1Click(Sender: TObject);
begin
  Edit5.Text:=IntToStr(C.CantCharRep(Edit1.Text));
end;

end.
