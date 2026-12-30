object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnShow = FormShow
  TextHeight = 15
  object Label1: TLabel
    Left = 8
    Top = 12
    Width = 62
    Height = 15
    Caption = 'Compagnie'
  end
  object Label2: TLabel
    Left = 8
    Top = 41
    Width = 32
    Height = 15
    Caption = 'Poste:'
  end
  object Label3: TLabel
    Left = 8
    Top = 64
    Width = 27
    Height = 15
    Caption = 'Date:'
  end
  object Label4: TLabel
    Left = 8
    Top = 96
    Width = 31
    Height = 15
    Caption = 'Statut'
  end
  object SgPostes: TStringGrid
    Left = 0
    Top = 161
    Width = 624
    Height = 280
    Align = alBottom
    ColCount = 4
    FixedCols = 0
    RowCount = 6
    FixedRows = 0
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goRowSizing, goColSizing, goColMoving, goEditing, goRowSelect, goFixedRowDefAlign]
    TabOrder = 0
    ExplicitLeft = 8
  end
  object TCompany: TEdit
    Left = 76
    Top = 8
    Width = 121
    Height = 23
    TabOrder = 1
    Text = 'TCompany'
  end
  object TPoste: TEdit
    Left = 76
    Top = 37
    Width = 121
    Height = 23
    TabOrder = 2
    Text = 'TCompany'
  end
  object DTDate: TDateTimePicker
    Left = 76
    Top = 63
    Width = 186
    Height = 23
    Date = 46383.000000000000000000
    Time = 0.587344837964337800
    TabOrder = 3
  end
  object Button1: TButton
    Left = 320
    Top = 2
    Width = 75
    Height = 25
    Caption = 'Ajouter'
    TabOrder = 4
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 320
    Top = 31
    Width = 75
    Height = 25
    Caption = 'Supprimer'
    TabOrder = 5
    OnClick = Button2Click
  end
  object cbStatus: TComboBox
    Left = 76
    Top = 92
    Width = 186
    Height = 23
    TabOrder = 6
    Text = 'cbStatus'
    Items.Strings = (
      'Envoy'#233'e'
      'Reffus'#233'e'
      'Relanc'#233'e')
  end
  object FDConnection1: TFDConnection
    Params.Strings = (
      'DriverID=SQLite'
      'Database=c:\Temp\candidatures.db'
      'LockingMode=Normal')
    Left = 376
    Top = 64
  end
  object FDQuery1: TFDQuery
    Connection = FDConnection1
    Left = 456
    Top = 64
  end
  object FDPhysSQLiteDriverLink1: TFDPhysSQLiteDriverLink
    Left = 448
    Top = 8
  end
end
