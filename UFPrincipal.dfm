object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 355
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 15
  object Label3: TLabel
    Left = 208
    Top = 147
    Width = 47
    Height = 15
    Caption = 'Caracter:'
  end
  object Label4: TLabel
    Left = 200
    Top = 195
    Width = 63
    Height = 15
    Caption = 'SubCadena:'
  end
  object Label2: TLabel
    Left = 208
    Top = 94
    Width = 48
    Height = 15
    Caption = 'Posici'#243'n:'
  end
  object Label1: TLabel
    Left = 208
    Top = 35
    Width = 41
    Height = 15
    Caption = 'Escribir:'
  end
  object Label5: TLabel
    Left = 202
    Top = 243
    Width = 55
    Height = 15
    Caption = 'Resultado:'
  end
  object Edit1: TEdit
    Left = 283
    Top = 32
    Width = 270
    Height = 23
    TabOrder = 0
  end
  object Edit5: TEdit
    Left = 283
    Top = 240
    Width = 270
    Height = 23
    TabOrder = 1
  end
  object Edit4: TEdit
    Left = 283
    Top = 192
    Width = 121
    Height = 23
    TabOrder = 2
  end
  object Edit3: TEdit
    Left = 283
    Top = 144
    Width = 121
    Height = 23
    TabOrder = 3
  end
  object Edit2: TEdit
    Left = 283
    Top = 91
    Width = 121
    Height = 23
    TabOrder = 4
  end
  object MainMenu1: TMainMenu
    Left = 32
    Top = 24
    object Mtodos1: TMenuItem
      Caption = 'M'#233'todos'
      object Long: TMenuItem
        Caption = 'Longitud'
        OnClick = LongClick
      end
      object AddChar: TMenuItem
        Caption = 'Adicionar Caracter'
        OnClick = AddCharClick
      end
      object DelChar: TMenuItem
        Caption = 'Eliminar Caracter'
        OnClick = DelCharClick
      end
      object GetChar: TMenuItem
        Caption = 'Obtener Caracter'
        OnClick = GetCharClick
      end
      object DelCharC: TMenuItem
        Caption = 'Eliminar Caracter Igual'
        OnClick = DelCharCClick
      end
      object ModChar: TMenuItem
        Caption = 'Modificar Caracter'
        OnClick = ModCharClick
      end
      object InsChar: TMenuItem
        Caption = 'Insertar Caracter'
        OnClick = InsCharClick
      end
      object CountVocal: TMenuItem
        Caption = 'Contar Vocales'
        OnClick = CountVocalClick
      end
      object CountCons: TMenuItem
        Caption = 'Contar Consonantes'
        OnClick = CountConsClick
      end
      object CountEndCons: TMenuItem
        Caption = 'Contar si Termina en Consonante'
        OnClick = CountEndConsClick
      end
      object CountBeginVocal: TMenuItem
        Caption = 'Contar si Empieza en Vocal'
        OnClick = CountBeginVocalClick
      end
      object CountBeginEndVocal: TMenuItem
        Caption = 'Contar si Empieza y Termina en Vocal'
        OnClick = CountBeginEndVocalClick
      end
      object CountPalabra: TMenuItem
        Caption = 'Contar Palabra'
        OnClick = CountPalabraClick
      end
      object InvertirString: TMenuItem
        Caption = 'Invertir Cadena'
        OnClick = InvertirStringClick
      end
    end
    object MtodosPalabras1: TMenuItem
      Caption = 'M'#233'todos Palabras'
      object AdicionarPalabra1: TMenuItem
        Caption = 'Adicionar Palabra'
        OnClick = AdicionarPalabra1Click
      end
      object ObtenerPalabra1: TMenuItem
        Caption = 'Obtener Palabra'
        OnClick = ObtenerPalabra1Click
      end
      object InsertarPalabra1: TMenuItem
        Caption = 'Insertar Palabra'
        OnClick = InsertarPalabra1Click
      end
      object ModificarPalabra1: TMenuItem
        Caption = 'Modificar Palabra'
        OnClick = ModificarPalabra1Click
      end
      object EliminarPalabra2: TMenuItem
        Caption = 'Eliminar Palabra'
        OnClick = EliminarPalabra2Click
      end
      object EliminarPalabraconSub2: TMenuItem
        Caption = 'Eliminar Palabra con Sub'
      end
      object PosiciondeSubenCad1: TMenuItem
        Caption = 'Posicion de Sub en Cad'
      end
      object InvertirpalabraconPosicion1: TMenuItem
        Caption = 'Invertir palabra con Posicion'
        OnClick = InvertirpalabraconPosicion1Click
      end
    end
    object Examen1: TMenuItem
      Caption = 'Examen'
      object Verificar2repetidosenPalabra1: TMenuItem
        Caption = 'Contar cantidad repetidos'
        OnClick = Verificar2repetidosenPalabra1Click
      end
      object CantidadPalabrasExamen1: TMenuItem
        Caption = 'Cantidad Palabras Examen'
        OnClick = CantidadPalabrasExamen1Click
      end
      object ModificarFecha1: TMenuItem
        Caption = 'Modificar Fecha'
        OnClick = ModificarFecha1Click
      end
    end
  end
end
