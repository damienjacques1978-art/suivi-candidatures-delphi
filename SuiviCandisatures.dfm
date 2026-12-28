object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 441
  ClientWidth = 1095
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object Label1: TLabel
    Left = 32
    Top = 8
    Width = 34
    Height = 15
    Caption = 'Label1'
  end
  object Label2: TLabel
    Left = 32
    Top = 61
    Width = 29
    Height = 15
    Caption = 'Poste'
  end
  object Label3: TLabel
    Left = 32
    Top = 87
    Width = 66
    Height = 15
    Caption = 'Date d'#39'envoi'
  end
  object Label4: TLabel
    Left = 32
    Top = 29
    Width = 62
    Height = 15
    Caption = 'Compagnie'
  end
  object Label5: TLabel
    Left = 32
    Top = 119
    Width = 32
    Height = 15
    Caption = 'Status'
  end
  object Button1: TButton
    Left = 437
    Top = 27
    Width = 75
    Height = 21
    Caption = 'Supprimer'
    TabOrder = 0
    OnClick = BtnSupprimerClick
  end
  object EdtCompagnie: TEdit
    Left = 120
    Top = 29
    Width = 121
    Height = 23
    TabOrder = 1
    Text = 'EdtCompagnie'
  end
  object ListBox1: TListBox
    Left = 32
    Top = 194
    Width = 321
    Height = 239
    ItemHeight = 15
    TabOrder = 6
  end
  object Button2: TButton
    Left = 287
    Top = 27
    Width = 128
    Height = 21
    Caption = 'Ajouter dans la liste'
    TabOrder = 5
    OnClick = Button1Click
  end
  object EdtPoste: TEdit
    Left = 120
    Top = 58
    Width = 121
    Height = 23
    TabOrder = 2
    Text = 'Edit1'
  end
  object DTEnvoi: TDateTimePicker
    Left = 120
    Top = 87
    Width = 186
    Height = 23
    Date = 46382.000000000000000000
    Time = 0.199405567131179900
    TabOrder = 3
  end
  object cbStatus: TComboBox
    Left = 120
    Top = 116
    Width = 145
    Height = 23
    TabOrder = 4
    Text = 'cbStatus'
    Items.Strings = (
      #224' d'#233'cider'
      'Envoy'#233
      'Refus'#233
      'Accept'#233)
  end
  object SgPostes: TStringGrid
    Left = 359
    Top = 194
    Width = 498
    Height = 239
    FixedCols = 4
    TabOrder = 7
  end
end
