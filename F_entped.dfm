object Fentped: TFentped
  Left = 100
  Top = 19
  BorderIcons = [biMinimize, biMaximize]
  Caption = 'ENTRADA DE PEDIDOS'
  ClientHeight = 730
  ClientWidth = 1135
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  Position = poDesktopCenter
  WindowState = wsMaximized
  OnActivate = FormActivate
  OnClose = FormClose
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label7: TLabel
    Left = 256
    Top = 16
    Width = 163
    Height = 21
    Caption = 'Modelo/S'#233'rie/Sub-S'#233'rie:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI Light'
    Font.Style = []
    ParentFont = False
    Transparent = True
  end
  object Label8: TLabel
    Left = 424
    Top = 16
    Width = 73
    Height = 21
    Caption = '55/001/01'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -16
    Font.Name = 'Segoe UI Light'
    Font.Style = [fsBold]
    ParentFont = False
    Transparent = True
  end
  object Label23: TLabel
    Left = 546
    Top = 148
    Width = 27
    Height = 17
    Caption = 'Qtd.:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Segoe UI Light'
    Font.Style = []
    ParentFont = False
    Transparent = True
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1135
    Height = 46
    Align = alTop
    Caption = 'ENTRADA DE COMPRAS'
    Color = clGray
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -27
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentBackground = False
    ParentFont = False
    TabOrder = 0
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 711
    Width = 1135
    Height = 19
    Panels = <>
  end
  object Panel2: TPanel
    Left = 0
    Top = 46
    Width = 1135
    Height = 665
    Align = alClient
    TabOrder = 1
    object Label75: TLabel
      Left = 25
      Top = 463
      Width = 211
      Height = 25
      Caption = 'Quantidade de Itens: 0000'
      Color = clGray
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Visible = False
    end
    object Panel6: TPanel
      Left = 213
      Top = 92
      Width = 697
      Height = 481
      BorderStyle = bsSingle
      Color = clAppWorkSpace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 2
      Visible = False
      object Label58: TLabel
        Left = 24
        Top = 80
        Width = 47
        Height = 17
        Caption = 'Nota N'#186':'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label59: TLabel
        Left = 24
        Top = 119
        Width = 66
        Height = 17
        Caption = 'Fornecedor:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label60: TLabel
        Left = 166
        Top = 119
        Width = 66
        Height = 17
        Caption = 'Fornecedor:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label61: TLabel
        Left = 306
        Top = 80
        Width = 47
        Height = 17
        Caption = 'Emiss'#227'o:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Shape3: TShape
        Left = 41
        Top = 153
        Width = 609
        Height = 204
      end
      object Label62: TLabel
        Left = 42
        Top = 159
        Width = 62
        Height = 17
        Alignment = taCenter
        Caption = 'DESPESAS'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object Label63: TLabel
        Left = 56
        Top = 183
        Width = 162
        Height = 17
        Caption = 'Selecione as despesas abaixo:'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentColor = False
        ParentFont = False
        Transparent = True
      end
      object Shape4: TShape
        Left = 376
        Top = 360
        Width = 273
        Height = 33
      end
      object Label64: TLabel
        Left = 390
        Top = 367
        Width = 63
        Height = 17
        Caption = 'TOTAL R$:'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = True
      end
      object Label65: TLabel
        Left = 566
        Top = 367
        Width = 25
        Height = 17
        Caption = '0,00'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = True
      end
      object StatusBar3: TStatusBar
        Left = 1
        Top = 454
        Width = 691
        Height = 22
        Color = clSilver
        Panels = <
          item
            Text = 'Cadastro de Despesas'
            Width = 50
          end>
      end
      object Panel7: TPanel
        Left = 1
        Top = 1
        Width = 691
        Height = 56
        Align = alTop
        Caption = 'CADASTRO DE DESPESAS'
        Color = clGray
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -15
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 1
      end
      object Edit46: TEdit
        Left = 98
        Top = 79
        Width = 92
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        ReadOnly = True
        TabOrder = 2
        Text = '0123456789'
        OnExit = Edit1Exit
      end
      object Edit47: TEdit
        Left = 99
        Top = 117
        Width = 57
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        ReadOnly = True
        TabOrder = 3
      end
      object Edit48: TEdit
        Left = 367
        Top = 79
        Width = 92
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        ReadOnly = True
        TabOrder = 4
        Text = '0123456789'
        OnExit = Edit1Exit
      end
      object BitBtn7: TBitBtn
        Left = 432
        Top = 400
        Width = 105
        Height = 41
        Caption = 'Cancelar'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = []
        Glyph.Data = {
          76060000424D7606000000000000360400002800000018000000180000000100
          08000000000040020000220B0000220B000000010000000100000031DE00FF00
          FF000031FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00010101010101
          0101010101010101010101010101010101010101010101010101010101010101
          0101010101010100000101010101010101010101010101010101010101010000
          0001010100000001010101010101010101010101010000000101010100000000
          0101010101010101010101000000000101010101000000000001010101010101
          0101000000000101010101010100000000000101010101010100000000010101
          0101010101010200000000010101010100000000010101010101010101010101
          0000000001010000000000010101010101010101010101010100000000000000
          0000010101010101010101010101010101010000020002000001010101010101
          0101010101010101010101000000020001010101010101010101010101010101
          0101000002000002020101010101010101010101010101010100000200020202
          0002010101010101010101010101010102020200020101020202020101010101
          0101010101010102020002020101010102020202010101010101010101010202
          0202020101010101010102020201010101010101010202020202010101010101
          0101010202020101010101010202020202010101010101010101010101020101
          0101010202020202010101010101010101010101010101010101010202020201
          0101010101010101010101010101010101010102020201010101010101010101
          0101010101010101010101010101010101010101010101010101010101010101
          0101010101010101010101010101010101010101010101010101}
        ParentFont = False
        TabOrder = 5
        OnClick = BitBtn7Click
      end
      object BitBtn8: TBitBtn
        Left = 544
        Top = 400
        Width = 105
        Height = 41
        Caption = 'Salvar'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = []
        Glyph.Data = {
          76060000424D7606000000000000360400002800000018000000180000000100
          08000000000040020000130B0000130B00000001000000010000942929009431
          31009C3131009C393900A53939009C4242009C4A4A00A54A4A00AD524A00B552
          4A00A5525200AD525200B5525200AD525A00AD5A5A00B55A5A00BD5A5A00C65A
          5A00CE636300CE6B6B00B5737300BD7B73009C7B7B009C848400AD848400B584
          8400C6848400AD8C8C00B58C8C00C6948C00AD949400C6949400A59C9C00B59C
          9C00D69C9C00BDA5A500D6A5A500D6ADA500CEADAD00D6ADAD00DEADAD00CEB5
          B500D6B5B500CEBDBD00DEBDBD00E7C6C600C6CEC600CECEC600CECECE00E7CE
          CE00E7D6CE00D6D6D600DED6D600EFD6D600DEDEDE00E7DEDE00EFEFEF00F7EF
          EF00F7F7EF00F7F7F700FFF7F700FFFFF700FF00FF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E3E3E3E3E3E
          3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E123E3E3E3E3E3E3E3E3E3E3E3E
          3E3E3E3E3E3E3E3E123E3E3E123E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E12
          3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E
          0E0B071E2E2F2F2E2E2105050A3E3E3E3E3E3E3E3E3E3E1512130F1723313C3D
          3B290002110E3E3E3E3E3E3E3E3E3E1512120F160514373C3F2A0102100E3E3E
          3E3E3E3E3E3E3E1512120F1803032B383F2D0001100E3E3E3E3E3E3E3E3E3E15
          12120F1C060120333F2D0001100E3E3E3E3E3E3E3E3E3E151212101D1F191B23
          2D280404110E3E3E3E3E3E3E3E3E3E15121212121212121111121212130D3E3E
          3E3E3E3E3E3E3E150C0F1A242725272424252722120B3E3E3E3E3E3E3E3E3E15
          08313B3A3B3B3B3B3B3B3B2C110D3E3E3E3E3E3E3E3E3E1509353C3939393939
          39393B2C110D3E3E3E3E3E3E3E3E3E1509353833333333333333382C110D3E3E
          3E3E3E3E3E3E3E1509353834363636363634382C110D3E3E3E3E3E3E3E3E3E15
          09353A37373737373737382C110D3E3E3E3E3E3E3E3E3E150935383333333333
          3333382C110D3E3E3E3E3E3E3E3E3E1509323C393939393939393C2C110D3E3E
          3E3E3E3E3E3E3E3E082933303030303030303326073E3E3E3E3E3E3E3E3E3E3E
          3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E123E3E3E3E3E3E3E3E3E3E3E
          3E3E3E3E3E3E3E123E3E3E123E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E
          123E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E}
        ParentFont = False
        TabOrder = 6
        OnClick = BitBtn8Click
      end
      object cb1: TComboBox
        Left = 56
        Top = 207
        Width = 281
        Height = 21
        BevelKind = bkFlat
        Style = csDropDownList
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 7
        Items.Strings = (
          'ADIANTAMENTO:'
          'COMISS'#195'O:'
          'DESCARGA:'
          'DIFEREN'#199'A:'
          'FRETE:'
          'OUTRAS DESPESAS:')
      end
      object Edit49: TEdit
        Left = 514
        Top = 207
        Width = 119
        Height = 21
        BevelKind = bkFlat
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 8
        Text = 'Edit13'
        OnExit = Edit49Exit
      end
      object cb2: TComboBox
        Left = 56
        Top = 231
        Width = 281
        Height = 21
        BevelKind = bkFlat
        Style = csDropDownList
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 9
        Items.Strings = (
          'ADIANTAMENTO:'
          'COMISS'#195'O:'
          'DESCARGA:'
          'DIFEREN'#199'A:'
          'FRETE:'
          'OUTRAS DESPESAS:'
          '')
      end
      object Edit50: TEdit
        Left = 514
        Top = 231
        Width = 119
        Height = 21
        BevelKind = bkFlat
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 10
        Text = 'Edit13'
        OnExit = Edit50Exit
      end
      object cb3: TComboBox
        Left = 56
        Top = 255
        Width = 281
        Height = 21
        BevelKind = bkFlat
        Style = csDropDownList
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 11
        Items.Strings = (
          'ADIANTAMENTO:'
          'COMISS'#195'O:'
          'DESCARGA:'
          'DIFEREN'#199'A:'
          'FRETE:'
          'OUTRAS DESPESAS:'
          '')
      end
      object Edit51: TEdit
        Left = 514
        Top = 255
        Width = 119
        Height = 21
        BevelKind = bkFlat
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 12
        Text = 'Edit13'
        OnExit = Edit51Exit
      end
      object cb4: TComboBox
        Left = 56
        Top = 279
        Width = 281
        Height = 21
        BevelKind = bkFlat
        Style = csDropDownList
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 13
        Items.Strings = (
          'ADIANTAMENTO:'
          'COMISS'#195'O:'
          'DESCARGA:'
          'DIFEREN'#199'A:'
          'FRETE:'
          'OUTRAS DESPESAS:'
          '')
      end
      object Edit52: TEdit
        Left = 514
        Top = 279
        Width = 119
        Height = 21
        BevelKind = bkFlat
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 14
        Text = 'Edit13'
        OnExit = Edit52Exit
      end
      object cb5: TComboBox
        Left = 56
        Top = 303
        Width = 281
        Height = 21
        BevelKind = bkFlat
        Style = csDropDownList
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 15
        Items.Strings = (
          'ADIANTAMENTO:'
          'COMISS'#195'O:'
          'DESCARGA:'
          'DIFEREN'#199'A:'
          'FRETE:'
          'OUTRAS DESPESAS:'
          '')
      end
      object Edit53: TEdit
        Left = 514
        Top = 303
        Width = 119
        Height = 21
        BevelKind = bkFlat
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 16
        Text = 'Edit13'
        OnExit = Edit53Exit
      end
      object cb6: TComboBox
        Left = 56
        Top = 327
        Width = 281
        Height = 21
        BevelKind = bkFlat
        Style = csDropDownList
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 17
        Items.Strings = (
          'ADIANTAMENTO:'
          'COMISS'#195'O:'
          'DESCARGA:'
          'DIFEREN'#199'A:'
          'FRETE:'
          'OUTRAS DESPESAS:'
          '')
      end
      object Edit54: TEdit
        Left = 514
        Top = 327
        Width = 119
        Height = 21
        BevelKind = bkFlat
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 18
        Text = 'Edit13'
        OnExit = Edit54Exit
      end
    end
    object DBGrid1: TDBGrid
      Left = 1
      Top = 275
      Width = 1133
      Height = 271
      Align = alClient
      BorderStyle = bsNone
      DataSource = DSConDBGrid
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      ParentFont = False
      PopupMenu = PopupMenu1
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      OnCellClick = DBGrid1CellClick
      OnDrawColumnCell = DBGrid1DrawColumnCell
      OnDblClick = DBGrid1DblClick
      OnExit = DBGrid1Exit
      Columns = <
        item
          Expanded = False
          FieldName = 'ITEM'
          Title.Alignment = taCenter
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -11
          Title.Font.Name = 'Segoe UI'
          Title.Font.Style = [fsBold]
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CODIGO'
          Title.Alignment = taCenter
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -11
          Title.Font.Name = 'Segoe UI'
          Title.Font.Style = [fsBold]
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DESCRICAO'
          Title.Alignment = taCenter
          Title.Caption = 'DESCRI'#199#195'O'
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -11
          Title.Font.Name = 'Segoe UI'
          Title.Font.Style = [fsBold]
          Width = 300
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'QTD'
          Title.Alignment = taCenter
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -11
          Title.Font.Name = 'Segoe UI'
          Title.Font.Style = [fsBold]
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'PRECO'
          Title.Alignment = taCenter
          Title.Caption = 'PRECO R$'
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -11
          Title.Font.Name = 'Segoe UI'
          Title.Font.Style = [fsBold]
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DESCONTO'
          Title.Alignment = taCenter
          Title.Caption = 'DESCONTO R$'
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -11
          Title.Font.Name = 'Segoe UI'
          Title.Font.Style = [fsBold]
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'TOTAL'
          Title.Alignment = taCenter
          Title.Caption = 'TOTAL R$'
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -11
          Title.Font.Name = 'Segoe UI'
          Title.Font.Style = [fsBold]
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'PRECO_VENDA'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Segoe UI Light'
          Font.Style = [fsBold]
          Title.Alignment = taCenter
          Title.Caption = 'VENDA R$'
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -11
          Title.Font.Name = 'Segoe UI'
          Title.Font.Style = [fsBold]
          Width = 100
          Visible = True
        end>
    end
    object pnlButtton: TPanel
      Left = 1
      Top = 602
      Width = 1133
      Height = 62
      Align = alBottom
      Color = clGray
      ParentBackground = False
      TabOrder = 1
      object b1: TBitBtn
        Left = 1
        Top = 1
        Width = 102
        Height = 60
        Align = alLeft
        Caption = 'F6 - Cancelar'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFF4F3F0DDD8D1CCC7BCC7C0B0C7C0B0CDC8BDDEDAD1F5F4F1FFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDDCD8D0CBC3B8E3E0D9F5F3F1FD
          FDFDFDFDFDF4F3F0E3E0D9CBC3B8DDD9D1FDFDFDFFFFFFFFFFFFFFFFFFFDFDFD
          D3CDC4D9D4CBFCFCFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFBD8D4
          CAD4CFC3FDFDFDFFFFFFFFFFFFDCD8D0D9D4CBFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD8D4CADDD9D1FFFFFFF4F3F0CBC5B6
          FCFCFBFFFFFF9FA5FA707AF6EEF0FEFFFFFFFFFFFFEEEFFE6F77F6A3A9FAFFFF
          FFFCFBFBCBC3B8F5F4F1DDD9D0E4E0DAFFFFFFFFFFFF6974F73643F45963F6EE
          F0FEEEF0FE5863F63643F46F77F6FFFFFFFFFFFFE3E0D9DEDAD1CEC8BCF5F4F1
          FFFFFFFFFFFFECEDFE5560F63643F45963F65963F63643F45863F6EEEFFEFFFF
          FFFFFFFFF4F3F0CDC8BDC4C0B2FDFDFDFFFFFFFFFFFFFFFFFFEDEEFE5562F636
          43F43643F45963F6EEF0FEFFFFFFFFFFFFFFFFFFFDFDFDC7C0B0C4C0B2FDFDFD
          FFFFFFFFFFFFFFFFFFEEEFFE5562F63643F43643F45963F6EEF0FEFFFFFFFFFF
          FFFFFFFFFDFDFDC7C0B0CDC7BBF5F4F2FFFFFFFFFFFFEEEFFE5562F63643F455
          62F65562F63643F45963F6EEF0FEFFFFFFFFFFFFF5F3F1CCC7BCDCD8D0E4E1DA
          FFFFFFFFFFFF6C76F73643F45562F6EEEFFEEDEEFE5560F63643F4707AF6FFFF
          FFFFFFFFE3E0D9DDD8D1F4F3F0C9C5B7FCFCFBFFFFFF9CA3FA6C76F7EEEFFEFF
          FFFFFFFFFFECEDFE6974F79FA5FAFFFFFFFCFCFBCBC3B8F4F3F0FFFFFFDCD7CF
          D9D5CCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFD9D4CBDDD9D0FFFFFFFFFFFFFDFDFCD3CEC3D9D5CCFCFCFBFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFCFCFBD9D4CBD3CDC4FDFDFDFFFFFFFFFFFFFFFFFF
          FDFDFCDCD7CFC9C5B7E4E1DAF5F4F2FDFDFDFDFDFDF5F4F1E4E0DACBC5B6DCD8
          D0FDFDFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF4F3F0DCD8D0CDC7BBC4
          C0B2C4C0B2CEC8BCDDD9D0F4F3F0FFFFFFFFFFFFFFFFFFFFFFFF}
        ParentFont = False
        TabOrder = 0
        OnClick = b1Click
      end
      object b6: TBitBtn
        Left = 919
        Top = 1
        Width = 102
        Height = 60
        Align = alLeft
        Caption = 'F7 - Excluir'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFF7F4FEDCCDFACDB7F8CDB8F8DDCEFAF8F5FEFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF6F3FEBDA0F69263EE9262F092
          62F09262F09262F09564EEC0A4F6F8F5FEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          EDE6FD9E71F29262F09262F09262F09262F09262F09262F09262F09262F09E75
          F2F0E9FDFFFFFFFFFFFFFFFFFFF7F3FE9E74F29262F09262F09262F0A279F2A8
          82F3A882F3A178F29262F09262F09262F0A178F0F9F6FEFFFFFFFFFFFFBEA1F6
          9262F09262F09262F09E74F2C6ACF7B290F4B290F4C6ADF79E73F29262F09262
          F09262F0C3A9F7FFFFFFF8F5FE9564EE9262F09262F09262F0A57EF3B594F592
          62F09262F0B696F5A47CF39262F09262F09262F09567F1FBF9FEDECFFA9262F0
          9262F09262F09262F0AA85F3B08DF49262F09262F0B18EF4AA84F39262F09262
          F09262F09262F0E2D6FBD0BBF89262F09262F09262F09262F0B08DF4AA85F392
          62F09262F0AB86F3AF8CF49262F09262F09262F09262F0D4C1F9D0BCF99262F0
          9262F09262F09262F0B594F5A57EF39262F09262F0A67FF3B493F59262F09262
          F09262F09262F0D5C2F9E0D2FB9262F09262F09262F09262F0BB9CF6A076F292
          62F09262F0A177F2BA9BF59262F09262F09262F09262F0E4D8FBFAF8FE9466F1
          9262F09262F0A882F3D7C6FAC8B0F7D8C8FAD8C7FAC8B1F8D7C6FAA882F39262
          F09262F0996CF1FCFBFFFFFFFFC3A9F79262F09262F09769F19F75F1A57EF2D2
          BDF9D1BCF8A57DF29F75F19769F19262F09262F0C8B0F7FFFFFFFFFFFFF9F7FE
          A378F19262F09262F09262F09262F09464F09464F09262F09262F09262F09262
          F0A47EF3FBF9FEFFFFFFFFFFFFFFFFFFF2EDFDA47AF29262F09262F09262F092
          62F09262F09262F09262F09262F0A67EF3F4EFFDFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFAF8FEC6ADF7996CF19262F09262F09262F09262F09A6BEFC8B0F7FBF9
          FEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFFE5D9FBD7
          C5F9D7C5F9E6DBFCFCFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
        ParentFont = False
        TabOrder = 1
        OnClick = b6Click
      end
      object b2: TBitBtn
        Left = 103
        Top = 1
        Width = 102
        Height = 60
        Align = alLeft
        Caption = 'F5 - Salvar'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          D4AE74C1862ECABBA2CABBA2CABBA2CABBA2CABBA2CABBA2CABBA2CABBA2C186
          2ED4AF75FFFFFFFFFFFFFFFFFFFFFFFFD69433DB9834F1F0ECF1F0ECF1F0ECF1
          F0ECF1F0ECF1F0ECF1F0ECF1F0ECDB9834D59432FFFFFFFFFFFFFFFFFFFFFFFF
          DB9834DB9834F1F0ECDEDCD7D4D2CCD4D2CCD4D2CCD4D2CCDEDCD7F1F0ECDB98
          34DB9834FFFFFFFFFFFFFFFFFFFFFFFFDB9834DB9834F1F0ECDEDCD7D5D2CED5
          D2CED5D2CED5D2CEDFDDD7F1F0ECDB9834DB9834FFFFFFFFFFFFFFFFFFFFFFFF
          DB9834DB9834EEE5D4F1F0ECF1F0ECF1F0ECF1F0ECF1F0ECF1F0ECEEE3D2DB98
          34DB9834FFFFFFFFFFFFFFFFFFFFFFFFDB9834DB9834DEA147E2B673E2B773E2
          B773E2B773E2B773E2B672DEA146DB9834DB9834FFFFFFFFFFFFFFFFFFFFFFFF
          DB9834DB9834DB9834DB9834DB9834DB9834DB9834DB9834DB9834DB9834DB98
          34DB9834FFFFFFFFFFFFFFFFFFFFFFFFDB9834DB9834DB9834DB9834DB9834DB
          9834DB9834DB9834DB9834DB9834DB9834DB9834FFFFFFFFFFFFFFFFFFFFFFFF
          DB9834DB9834C6892DC3954ECBA569CBA569CBA569CBA569C3954DC68A2DDB98
          34DB9834FFFFFFFFFFFFFFFFFFFFFFFFDB9834DB9834C49751D7D6CDBFBFB3C7
          C6BCF1F0ECF1F0ECF0EFEAC3954DDB9834DB9834FFFFFFFFFFFFFFFFFFFFFFFF
          D99635DB9834CCA76CBEBDB2A6A595A6A595F1F0ECF1F0ECF1F0ECCBA569DB98
          34EDCB99FFFFFFFFFFFFFFFFFFFFFFFFE8BE7FD99635CCA76CD4D2CCCCC9C3CC
          C9C3F1F0ECF1F0ECF1F0ECCBA569EDCB99FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
        ParentFont = False
        TabOrder = 2
        OnClick = b2Click
      end
      object b7: TBitBtn
        Left = 1021
        Top = 1
        Width = 102
        Height = 60
        Align = alLeft
        Caption = 'F12 - Sair'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFF3F3F3838383ECECECFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8B8B800
          00001313139C9C9CFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFE5E5E5C7C7C78F8F8F0000007E7E7E0707073A3A3AD3D3D3FFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF31313100000000000000
          0000FFFFFFDBDBDB3C3C3C333333FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF272727000000000000000000FFFFFFFFFFFF8F8F8F272727FFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF27272700000000000000
          0000FFFFFFFFFFFF8F8F8F272727FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF272727000000000000000000FFFFFFFFFFFF8F8F8F272727FFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF27272700000000000000
          0000FFFFFFFFFFFF8F8F8F272727FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF272727000000000000000000FFFFFFFFFFFF8F8F8F272727FFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF27272700000000000000
          0000FFFFFFFFFFFF8F8F8F272727FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF272727000000000000000000FFFFFFFFFFFF8F8F8F272727FFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF27272700000000000000
          0000F7F7F7FFFFFF8F8F8F272727FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF272727000000000000000000232323B6B6B68F8F8F272727FFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF27272700000000000000
          00000000000000001B1B1B272727FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFF343434000000000000000000000000000000000000303030FFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0F0F0D7D7D7D7D7D7D7
          D7D7D7D7D7D7D7D7D7D7D7ECECECFFFFFFFFFFFFFFFFFFFFFFFF}
        ParentFont = False
        TabOrder = 3
        OnClick = b7Click
      end
      object b3: TBitBtn
        Left = 205
        Top = 1
        Width = 102
        Height = 60
        Align = alLeft
        Caption = 'F4 - Novo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000C40E0000C40E00000000000000000000ECECECD7D7D7
          D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D3D6D553BC7C3DB56CC2D6
          CAFBFBFBFFFFFFFFFFFFDBDBDBC3C3C3C3C3C3C3C3C3C3C3C3C3C3C3C3C3C3C3
          C3C3C3C3C3C3C3C331B96E2FB96D9EC0ADEFEFEFFFFFFFFFFFFFDCDCDCC5C5C5
          C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C5C52DC0772AC0769EC4
          B1EEF1F0FFFFFFFFFFFFDFDFDFCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBBFCBC54F
          C99149C98E49C98E27C87D26C87D40C88A57D39A57D49ACAEEDEE1E1E1D0D0D0
          D0D0D0D0D0D0D0D0D0D0D0D0B0CFC226CE8622CD8422CD8422CD8422CD8422CD
          8422CD8422CD84A1E5C7E3E3E3D4D4D4D4D4D4D4D4D4D4D4D4D4D4D4D2D4D39C
          D8BE98D8BC98D8BC22D38B1FD28A7BD7B0B0EAD1ADEAD0EAF7F2E5E5E5D9D9D9
          D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D9D91FD6901CD68EA9D8
          C6F0F0F0FFFFFFFFFFFFE7E7E7DCDCDCDCDCDCDCDCDCDCDCDCDCDCDCDCDCDCDC
          DCDCDCDCDCDCDCDC1FDA941AD992ADDCCAF1F1F1FFFFFFFFFFFFE9E9E9E0E0E0
          E0E0E0E0E0E0E0E0E0E0E0E0E0E0E0E0E0E0E0E0E0E0E0E08BE1C079E1B9D5E0
          DCF1F1F1FFFFFFFFFFFFEAEAEAE3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3
          E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3F1F1F1FFFFFFFFFFFFEBEBEBE6E6E6
          E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6E6
          E6F1F1F1FFFFFFFFFFFFEDEDEDE9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9
          E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9E9F2F2F2FFFFFFFFFFFFEEEEEEEAEAEA
          EAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAEAE6E6E6E3E3E3E5E5
          E5F1F1F1FFFFFFFFFFFFEEEEEEECECECECECECECECECECECECECECECECECECEC
          ECECECECECECECEC8F8F8F737373ACACACFFFFFFFFFFFFFFFFFFEFEFEFEDEDED
          EDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDEDED747474A1A1A1FFFF
          FFFFFFFFFFFFFFFFFFFFF3F3F3EFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEF
          EFEFEFEFEFEEEEEEA3A3A3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
        ParentFont = False
        TabOrder = 4
        OnClick = b3Click
      end
      object b4: TBitBtn
        Left = 307
        Top = 1
        Width = 102
        Height = 60
        Align = alLeft
        Caption = 'F2 - Editar'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFF7F1E5E6D2AEDBBF8CD3B578D3B578DBBF8BE5D3AFF7F1E6FFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFCFAE5D1ADD4B377D4B377D4B377D2
          B176D2B176D4B377D4B377D4B377E6D3B0FEFDFBFFFFFFFFFFFFFFFFFFFDFCFA
          DEC597D4B377D4B377D4B377D4B377A48863A58A63D4B377D4B377D4B377D4B3
          77DFC598FEFDFBFFFFFFFFFFFFE5D1ADD4B377D4B377D4B377D4B377CDB07DF9
          F7F3F8F6F2CDB17DD4B377D4B377D4B377D4B377E6D3B0FFFFFFF7F1E5D4B377
          D4B377D4B377D4B377D4B377E6DDCDF3F6F5F3F6F5E6DDCDD4B377D4B377D4B3
          77D4B377D4B377F7F1E6E5D2AED4B377D4B377D4B377D4B377D4B37772A6E496
          D5F696D5F672A6E4D4B377D4B377D4B377D4B377D4B377E5D3AFD9BC8BD4B377
          D4B377D4B377D4B377D4B3775E99E087CFF587CFF55E99E0D4B377D4B377D4B3
          77D4B377D4B377DBBF8BD5B47AD4B377D4B377D4B377D4B377D4B3775E99E087
          CFF587CFF55E99E0D4B377D4B377D4B377D4B377D4B377D3B578D5B47AD4B377
          D4B377D4B377D4B377D4B3775E99E087CFF587CFF55E99E0D4B377D4B377D4B3
          77D4B377D4B377D3B578D8BE88D4B377D4B377D4B377D4B377D4B3775E99E087
          CFF587CFF55E99E0D4B377D4B377D4B377D4B377D4B377DBBF8CE5D1ADD4B377
          D4B377D4B377D4B377D4B3775E99E087CFF587CFF55E99E0D4B377D4B377D4B3
          77D4B377D4B377E6D2AEF7F0E4D4B377D4B377D4B377D4B377D4B3775C5CC75C
          5CC75C5CC75C5CC7D4B377D4B377D4B377D4B377D4B377F7F1E5FFFFFFE5D0AB
          D4B377D4B377D4B377D4B3776966BE5C5CC75C5CC76A66BED4B377D4B377D4B3
          77D4B377E5D2AEFFFFFFFFFFFFFDFCFADDC595D4B377D4B377D4B377D4B377D4
          B377D4B377D4B377D4B377D4B377D4B377DEC597FDFCFAFFFFFFFFFFFFFFFFFF
          FDFCFAE5D0ABD4B377D4B377D4B377D4B377D4B377D4B377D4B377D4B377E5D1
          ADFDFCFAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F0E4E5D1ADD8BE88D5
          B47AD5B47AD9BC8BE5D2AEF7F1E5FFFFFFFFFFFFFFFFFFFFFFFF}
        ParentFont = False
        TabOrder = 5
        OnClick = b4Click
      end
      object b5: TBitBtn
        Left = 511
        Top = 1
        Width = 102
        Height = 60
        Align = alLeft
        Caption = 'F3 - Buscar'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFE1ECF9A0C2ED77A9E56299E16299E176A7E5A2C4ECE2EDF9FFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9FBFE9EC2EC5E99E05E99E05E99E05E
          99E05E99E05E99E05E99E05E99E0A1C3EDFAFCFEFFFFFFFFFFFFFFFFFFF9FBFE
          84B2E85E99E05E99E05E99E05E99E05E99E05E99E05E99E05E99E05E99E05E99
          E086B3E8FAFCFEFFFFFFFFFFFF9EC2EC5E99E05E99E05E99E05E99E05E99E05E
          99E05E99E05E99E05E97DD5F77996487B55E99E0A1C3EDFFFFFFE1ECF95E99E0
          5E99E05E99E05E99E05E99E05E99E05E99E05E99E05E97DD607594735D506684
          AD5E99E05E99E0E2EDF99EC2ED5E99E05E99E05E99E05B94D890B0D7C7D7EACB
          DAED9DB7D9607390735D506680A55E99E05E99E05E99E0A2C4EC75A8E45E99E0
          5E99E05D97DDBACDE5E2EAF2C8C8C0C8C6BADADCDFD8D3D16982A75E99E05E99
          E05E99E05E99E076A7E55F99E15E99E05E99E081AADCE8EEF5D2B580D4B377D4
          B377D4B378D9DCE0A1C3ED5E99E05E99E05E99E05E99E06299E15F99E15E99E0
          5E99E0ADC7E6C7CCCFD4B377D4B377D4B377D4B377C3C1B6CCDFF55E99E05E99
          E05E99E05E99E06299E175A7E45E99E05E99E0A9C6E8C7CCD1D4B377D4B377D4
          B377D4B377BFBFB8C8DCF45E99E05E99E05E99E05E99E077A9E59EC2EC5E99E0
          5E99E07AAAE5EFF3F8BEAB86D2B276D3B277C4AA7AE1E7EF94BBEA5E99E05E99
          E05E99E05E99E0A0C2EDDFEBF95E99E05E99E05E99E0A4C4ECEFF3F8C4C9CEC0
          C5C8E7EDF4BED5F05E99E05E99E05E99E05E99E05E99E0E1ECF9FFFFFF9CC0EC
          5E99E05E99E05E99E07AABE5ACCBEFB1CDF086B3E85E99E05E99E05E99E05E99
          E05E99E09EC2EDFFFFFFFFFFFFF9FBFE84AFE75E99E05E99E05E99E05E99E05E
          99E05E99E05E99E05E99E05E99E05E99E084B2E8F9FBFEFFFFFFFFFFFFFFFFFF
          F9FBFE9CC0EC5E99E05E99E05E99E05E99E05E99E05E99E05E99E05E99E09EC2
          ECF9FBFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFEBF99EC2EC75A7E45F
          99E15F99E175A8E49EC2EDE1ECF9FFFFFFFFFFFFFFFFFFFFFFFF}
        ParentFont = False
        TabOrder = 6
        OnClick = b5Click
      end
      object b9: TBitBtn
        Left = 817
        Top = 1
        Width = 102
        Height = 60
        Align = alLeft
        Caption = 'F9 - Produtos'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDBDBDBC0C0C0C1C1C1DADADAA7A7A7F3
          F3F3292929E6E6E6B4B4B4CECECE8F8F8FDBDBDBFFFFFFFFFFFFFFFFFFFFFFFF
          ABABAB6F6F6FC1C1C1DADADAA7A7A7F3F3F3292929E6E6E6B4B4B48F8F8F0000
          00ABABABFFFFFFFFFFFFFFFFFFFFFFFFABABAB6F6F6F9F9F9F535353DADADA66
          6666666666DADADA8C8C8C8F8F8F000000ABABABFFFFFFFFFFFFFFFFFFFFFFFF
          ABABAB6F6F6F6F6F6F000000C7C7C71B1B1B1B1B1BC7C7C75353538F8F8F0000
          00ABABABFFFFFFFFFFFFFFFFFFFFFFFFABABAB6F6F6F6F6F6F000000C7C7C71B
          1B1B1B1B1BC7C7C75353538F8F8F000000ABABABFFFFFFFFFFFFFFFFFFFFFFFF
          ABABAB6F6F6F6F6F6F000000C7C7C71B1B1B1B1B1BC7C7C75353538F8F8F0000
          00ABABABFFFFFFFFFFFFFFFFFFFFFFFFABABAB6F6F6F6F6F6F000000C7C7C71B
          1B1B1B1B1BC7C7C75353538F8F8F000000ABABABFFFFFFFFFFFFFFFFFFFFFFFF
          ABABAB6F6F6F6F6F6F000000C7C7C71B1B1B1B1B1BC7C7C75353538F8F8F0000
          00ABABABFFFFFFFFFFFFFFFFFFFFFFFFABABAB6F6F6F6F6F6F000000C7C7C71B
          1B1B1B1B1BC7C7C75353538F8F8F000000ABABABFFFFFFFFFFFFFFFFFFFFFFFF
          DBDBDBC0C0C0C0C0C08F8F8FE7E7E79C9C9C9C9C9CE7E7E7B4B4B4CECECE8F8F
          8FDBDBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
        ParentFont = False
        TabOrder = 7
        OnClick = b9Click
      end
      object BitBtn10: TBitBtn
        Left = 613
        Top = 1
        Width = 102
        Height = 60
        Align = alLeft
        Caption = 'F11 - Pedidos'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF93939347474747474747474747474747
          4747474747474747474747474747474747939393FFFFFFFFFFFFFFFFFFFFFFFF
          4B4B4BC3C3C3C3C3C3C3C3C3C3C3C3C3C3C3C3C3C3C3C3C3C3C3C3C3C3C3C3C3
          C34B4B4BFFFFFFFFFFFFFFFFFFFFFFFF4E4E4EC6C6C6C6C6C6C6C6C6C6C6C6C6
          C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C64E4E4EFFFFFFFFFFFFFFFFFFFFFFFF
          535353CBCBCB7E7E7E4747474747474747474747474747474747477E7E7ECBCB
          CB535353FFFFFFFFFFFFFFFFFFFFFFFF595959D0D0D04F4F4FC6C6C6C6C6C6C6
          C6C6C6C6C6C6C6C6C6C6C64F4F4FD0D0D0595959FFFFFFFFFFFFFFFFFFFFFFFF
          5F5F5FD5D5D5585858D0D0D0D0D0D0D0D0D0D0D0D0D0D0D0D0D0D0585858D5D5
          D55F5F5FFFFFFFFFFFFFFFFFFFFFFFFF646464DADADA626262DADADADADADADA
          DADADADADADADADADADADA626262DADADA646464FFFFFFFFFFFFFFFFFFFFFFFF
          696969E0E0E06C6C6C9595959595959595959595959595959595956C6C6CE0E0
          E0696969FFFFFFFFFFFFFFFFFFFFFFFF6F6F6FE5E5E5757575EFEFEFEFEFEFEF
          EFEFEFEFEFEFEFEFEFEFEF757575E5E5E56F6F6FFFFFFFFFFFFFFFFFFFFFFFFF
          747474EAEAEAAAAAAA7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7DAAAAAAEAEA
          EA747474FFFFFFFFFFFFFFFFFFFFFFFF797979EFEFEFEFEFEFEFEFEFEFEFEFEF
          EFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEF797979FFFFFFFFFFFFFFFFFFFFFFFF
          7D7D7DF2F2F2AAAAAA777777777777777777777777777777777777AAAAAAF2F2
          F27D7D7DFFFFFFFFFFFFFFFFFFFFFFFF818181F5F5F5878787F8F8F8F1F1F1E9
          E9E9E9E9E9F1F1F1F8F8F8878787F5F5F5818181FFFFFFFFFFFFFFFFFFFFFFFF
          B7B7B78484848E8E8E969696969696FBFBFBFBFBFB9696969696968E8E8E8484
          84B7B7B7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB1B1B1A1
          A1A1A1A1A1B1B1B1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
        ParentFont = False
        TabOrder = 8
        OnClick = BitBtn10Click
      end
      object btnImprimir: TBitBtn
        Left = 715
        Top = 1
        Width = 102
        Height = 60
        Align = alLeft
        Caption = 'Imprimir'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFF
          FFFFFFF9F9F9E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8F9F9
          F9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF5F5F5D4D4D4DEDEDEDEDEDEDE
          DEDEDDDDDDCCCCCCCCCCCCCDCDCDF6F6F6FFFFFFFFFFFFFFFFFFFBFBFBE7E7E7
          E7E7E7F2F2F2D8D8D8E7E7E7E7E7E7E7E7E7E7E7E7E7E7E7DBDBDBD1D1D1F3F3
          F3E7E7E7E7E7E7FCFCFCB4B4B4222222222222B1B1B1DEDEDEDFDFDFDFDFDFDF
          DFDFDFDFDFDFDFDFDDDDDDDDDDDDAFAFAF222222222222B5B5B5B3B3B3222222
          2222227A7A7A6262626262626262626262626262626262626262626262627A7A
          7A222222222222B3B3B3B3B3B32222222222226D6D6D66666666666666666666
          66666666666666666666666666666B6B6B3F3F3FA8A8A8E2E2E2B3B3B3222222
          2222222222222222222222222222222222222222222222222222222222222222
          22222222252525B4B4B4B3B3B322222222222222222222222222222222222222
          2222222222222222222222222222222222222222222222B3B3B3C3C3C3222222
          2222222222222222222222222222222222222222222222222222222222222222
          22222222222222C7C7C7F9F9F92A2A2A222222333333C8C8C8CDCDCDCDCDCDCD
          CDCDCDCDCDCDCDCDCDCDCDC7C7C73131312222222C2C2CFBFBFBFFFFFFF3F3F3
          EEEEEE929292E1E1E1CCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCE1E1E19292
          92EEEEEEF3F3F3FFFFFFFFFFFFFFFFFFFFFFFF9C9C9CE1E1E1CCCCCCCCCCCCCC
          CCCCCCCCCCCCCCCCCCCCCCE1E1E19C9C9CFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFE1E1E1CCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCE1E1E1FFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE1E1E1CCCCCCCCCCCCCC
          CCCCCCCCCCCCCCCCCCCCCCE1E1E1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFE1E1E1CCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCE1E1E1FFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0F0F0E6E6E6E6E6E6E6
          E6E6E6E6E6E6E6E6E6E6E6F0F0F0FFFFFFFFFFFFFFFFFFFFFFFF}
        ParentFont = False
        TabOrder = 9
        OnClick = btnImprimirClick
      end
      object btnImporta: TBitBtn
        Left = 409
        Top = 1
        Width = 102
        Height = 60
        Align = alLeft
        Caption = 'Importa XML'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        Glyph.Data = {
          F6060000424DF606000000000000360000002800000018000000180000000100
          180000000000C0060000C40E0000C40E00000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFE8D88873B3431
          3027243027243027243027243027243027243027243027243027243027243027
          243B34318E8988FEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBE
          BBBA3027247B75729E9A999E9A999E9A999E9A999E9A999E9A999E9A999E9A99
          9E9A999E9A999E9A997B7572302724BFBCBBFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFF999493302724FDFCFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFCFC302724999493FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDAD9D8ABA7A6FFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF30272497
          9391FFFFFFB9EDB980DE8080DE8080DE8080DE8080DE8080DE8080DE8080DE80
          80DE8080DE8080DE8080DE808BE18BEEFBEEFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFF302724979391FFFFFF18C31811C11111C11129C82923C62326C72627
          C62719C21926C72631C83131C8311BC41B11C11111C1118FE28FFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFF302724979391FFFFFF11C11111C11111C11195E3
          95B3EBB36CD96CADEAAD71DA7199E499C3EFC37DDD7D71D97111C11111C11188
          E088FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF302724979391FFFFFF11C111
          11C11111C1113BCC3BC5F0C515C215D0F3D09FE69F6CD96C9CE59C11C11116C1
          1611C11111C11188E088FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF30272497
          9391FFFFFF11C11111C11111C11180DE8073DB7361D6617FDE7F42CE4274DB74
          93E39331C83111C11111C11111C11188E088FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFF302724979391FFFFFF46CE4611C11111C11111C11111C11111C11111
          C11111C11111C11111C11111C11111C11111C11118C318B9EDB9FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFF302724979391FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF302724979391FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA7A3A13E3633FFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF30272497
          9391FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF979391302724FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFF302724979391FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF97
          9391302724FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFF302724979391FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFF979391302724FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF302724979391FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF979391302724FFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF30272497
          9391FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFA7A3A13E3633FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBBB8B79E9A999E9A
          999E9A99302724979391FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          352B28302724302724302724302724A29E9DFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFF99E49923C623FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFF312825302724302724302724605957F4F4F4FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF89E08911C111FCFEFCFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF312825302724302724605957F4F4F4FF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB3EBB311C11162D662
          80DE80D5F4D5DAD9D8918C8A918C8A918C8A918C8A918C8A302724302724625B
          58F5F5F5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE
          FFFE7ADC7A1DC31D11C11199E499A7A3A1302724302724302724302724302724
          30272469625FF5F5F5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
        ParentFont = False
        TabOrder = 10
        OnClick = btnImportaClick
      end
      object btnEfetivar: TBitBtn
        Left = 511
        Top = 1
        Width = 130
        Height = 60
        Align = alLeft
        Caption = 'EFETIVAR NOTA'
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 11
        OnClick = btnEfetivarClick
      end
    end
    object pnlProdutos: TPanel
      Left = 1
      Top = 152
      Width = 1133
      Height = 123
      Align = alTop
      Color = clInactiveCaption
      ParentBackground = False
      TabOrder = 3
      object Label39: TLabel
        Left = 938
        Top = 5
        Width = 80
        Height = 17
        Caption = 'Out. Desp. R$:'
        FocusControl = b1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label15: TLabel
        Left = 862
        Top = 7
        Width = 64
        Height = 17
        Caption = 'Compra R$:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label29: TLabel
        Left = 795
        Top = 7
        Width = 35
        Height = 17
        Caption = 'Csosn:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label37: TLabel
        Left = 734
        Top = 7
        Width = 29
        Height = 17
        Caption = 'Cfop:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label30: TLabel
        Left = 671
        Top = 7
        Width = 27
        Height = 17
        Caption = 'Cest:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object lbQtd: TLabel
        Left = 612
        Top = 7
        Width = 27
        Height = 17
        Caption = 'Qtd.:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label24: TLabel
        Left = 547
        Top = 7
        Width = 31
        Height = 17
        Caption = 'Unid.:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label13: TLabel
        Left = 227
        Top = 7
        Width = 84
        Height = 17
        Caption = 'Nome Produto:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label12: TLabel
        Left = 92
        Top = 7
        Width = 42
        Height = 17
        Caption = 'C'#243'digo:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label11: TLabel
        Left = 6
        Top = 30
        Width = 46
        Height = 17
        Caption = 'Produto:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label25: TLabel
        Left = 15
        Top = 65
        Width = 46
        Height = 17
        Caption = 'Icms R$:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label26: TLabel
        Left = 91
        Top = 65
        Width = 34
        Height = 17
        Caption = 'ST R$:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label27: TLabel
        Left = 159
        Top = 65
        Width = 36
        Height = 17
        Caption = 'Pis R$:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label28: TLabel
        Left = 222
        Top = 65
        Width = 55
        Height = 17
        Caption = 'Cofins R$:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label31: TLabel
        Left = 300
        Top = 65
        Width = 34
        Height = 17
        Caption = 'Ipi R$:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label32: TLabel
        Left = 364
        Top = 65
        Width = 49
        Height = 17
        Caption = 'Frete R$:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label33: TLabel
        Left = 442
        Top = 65
        Width = 35
        Height = 17
        Caption = 'CF R$:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label34: TLabel
        Left = 500
        Top = 65
        Width = 63
        Height = 17
        Caption = 'Margem %:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label38: TLabel
        Left = 576
        Top = 65
        Width = 71
        Height = 17
        Caption = 'Resultado R$'
        FocusControl = b1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label16: TLabel
        Left = 667
        Top = 65
        Width = 93
        Height = 17
        Caption = 'Total Compra R$:'
        FocusControl = b1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label35: TLabel
        Left = 772
        Top = 65
        Width = 62
        Height = 17
        Caption = 'V. Atual R$:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label36: TLabel
        Left = 847
        Top = 65
        Width = 97
        Height = 17
        Caption = 'Pre'#231'o VENDA R$:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label68: TLabel
        Left = 1027
        Top = 6
        Width = 73
        Height = 17
        Caption = 'Desconto R$:'
        FocusControl = b1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label78: TLabel
        Left = 947
        Top = 65
        Width = 112
        Height = 17
        Caption = 'Pre'#231'o ATACADO R$:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object lbSugerido: TLabel
        Left = 947
        Top = 109
        Width = 78
        Height = 12
        Caption = 'Vl. Sugerido R$: 0,00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -9
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object BitBtn2: TBitBtn
        Left = 54
        Top = 28
        Width = 31
        Height = 25
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000120B0000120B00000000000000000000FF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF015603FF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF01
          5603015603FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FF0156035BF7910156030156030156030156030156
          03015603FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0156035BF7915B
          F79154EF8741DA692AC04616A628099213015603FF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FF0156035BF7910156030156030156030156030156
          03015603FF00FFFF00FFFF00FF0D5DC90D5DC90D5DC90D5DC90D3F7EFF00FF01
          5603015603FF00FFFF00FFDCEBFB0D5DC90D5DC90D5DC90D5DC90D5DC968B6F7
          3DAAFF35A1FF34A0FF0D3F7EFF00FFFF00FF015603FF00FFFF00FFDCEBFB177D
          FF2083FF2184FF0D5DC90D5DC963B2F43CAAFF35A0FE349FFF0D3F7EFF00FFFF
          00FFFF00FFFF00FFFF00FFDCEBFB167AFF1F81FF1F82FF0D5DC90D5DC966B6F7
          41B0FF39A7FF38A5FF0D3F7EFF00FFFF00FFFF00FFFF00FFFF00FFDCEBFB0F75
          FF187DFF187EFF0D5DC90D5DC966B6F741B0FF39A7FF38A5FF0D3F7EFF00FFFF
          00FFFF00FFFF00FFFF00FFDCEBFBDCEBFBDCEBFBDCEBFBDCEBFB0D5DC94786C1
          1F6FC11F6FC11F6FC10D3F7E0D3F7E0D3F7E0D3F7E0D3F7E0D3F7EFF00FFFF00
          FFFF00FFFF00FFFF00FF0D5DC96CBDF74ABCFF42B2FF41B4FF1F6FC139A7FF39
          A7FF35A0FF34A0FF0D5DC9FF00FFFF00FFFF00FFFF00FFFF00FF0D5DC96ABAF4
          4ABBFF43B2FE43B4FF1F6FC139A7FF3AA7FF35A0FE35A0FF0D5DC9FF00FFFF00
          FFFF00FFFF00FFFF00FF0D5DC96BBCF649BCFF43B6FF43B7FF1F6FC139A7FF3B
          ABFF36A4FF36A4FF0D5DC9FF00FFFF00FFFF00FFFF00FFFF00FF0D5DC987C1F2
          79CBFC6EC5FB73C9FC4786C16BC0FC6BC0FC66BAFB6ABCFC0D5DC9FF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FF0D5DC90D5DC90D5DC90D5DC90D5DC90D5DC90D
          5DC90D5DC90D5DC9FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
        TabOrder = 0
        OnClick = BitBtn2Click
      end
      object Edit4: TEdit
        Left = 91
        Top = 28
        Width = 57
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        TabOrder = 1
        OnExit = Edit4E
        OnKeyDown = Edit4KeyDown
      end
      object Edit5: TEdit
        Left = 227
        Top = 28
        Width = 299
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        TabOrder = 2
      end
      object Edit13: TEdit
        Left = 534
        Top = 28
        Width = 57
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        TabOrder = 3
      end
      object Edit6: TEdit
        Left = 596
        Top = 28
        Width = 57
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        TabOrder = 4
        OnExit = Edit6Exit
        OnKeyDown = Edit6KeyDown
      end
      object Edit18: TEdit
        Left = 660
        Top = 28
        Width = 57
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = 16777166
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 16384
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        ReadOnly = True
        TabOrder = 5
      end
      object Edit19: TEdit
        Left = 723
        Top = 28
        Width = 57
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = 16777166
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 16384
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        ReadOnly = True
        TabOrder = 6
      end
      object Edit26: TEdit
        Left = 785
        Top = 28
        Width = 57
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = 16777166
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 16384
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        ReadOnly = True
        TabOrder = 7
      end
      object Edit7: TEdit
        Left = 847
        Top = 28
        Width = 97
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = 11579647
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clMaroon
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        TabOrder = 8
        OnExit = Edit7Exit
        OnKeyDown = Edit7KeyDown
      end
      object Edit44: TEdit
        Left = 951
        Top = 28
        Width = 66
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = 13750693
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        TabOrder = 9
        OnExit = Edit44Exit
      end
      object Edit57: TEdit
        Left = 1028
        Top = 28
        Width = 66
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = clRed
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        TabOrder = 10
        OnExit = Edit57Exit
      end
      object Edit14: TEdit
        Left = 4
        Top = 85
        Width = 66
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = 13750693
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        TabOrder = 11
        OnExit = Edit14Exit
      end
      object Edit15: TEdit
        Left = 74
        Top = 85
        Width = 66
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = 13750693
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        TabOrder = 12
        OnExit = Edit15Exit
      end
      object Edit16: TEdit
        Left = 144
        Top = 85
        Width = 66
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = 13750693
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        TabOrder = 13
        OnExit = Edit16Exit
      end
      object Edit17: TEdit
        Left = 215
        Top = 85
        Width = 66
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = 13750693
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        TabOrder = 14
        OnExit = Edit17Exit
      end
      object Edit20: TEdit
        Left = 286
        Top = 85
        Width = 66
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = 13750693
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        TabOrder = 15
        OnExit = Edit20Exit
      end
      object Edit21: TEdit
        Left = 357
        Top = 85
        Width = 66
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = 4227327
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clMaroon
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        TabOrder = 16
        OnExit = Edit21Exit
      end
      object Edit22: TEdit
        Left = 427
        Top = 85
        Width = 66
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = 4227327
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clMaroon
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        TabOrder = 17
        OnExit = Edit22Exit
      end
      object Edit23: TEdit
        Left = 497
        Top = 85
        Width = 66
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = 4227327
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clMaroon
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        TabOrder = 18
        OnExit = Edit23Exit
      end
      object Edit27: TEdit
        Left = 569
        Top = 84
        Width = 95
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = clTeal
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        ReadOnly = True
        TabOrder = 19
        OnExit = Edit27Exit
      end
      object Edit8: TEdit
        Left = 667
        Top = 85
        Width = 95
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = 4227072
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        ReadOnly = True
        TabOrder = 20
        OnExit = Edit8Exit
      end
      object Edit24: TEdit
        Left = 766
        Top = 85
        Width = 78
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = 16744576
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        ReadOnly = True
        TabOrder = 21
        OnExit = Edit24Exit
      end
      object Edit25: TEdit
        Left = 848
        Top = 85
        Width = 95
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = clNavy
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 22
        OnEnter = Edit25Enter
        OnExit = Edit25Exit
      end
      object BitBtn3: TBitBtn
        Left = 1062
        Top = 79
        Width = 32
        Height = 32
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000120B0000120B00000000000000000000FF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF03
          5D05035D05FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FF035D055BF791058C0D035D05FF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF035D055B
          F79105950E035D05FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FF035D055BF79105920D035D05FF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF035D055B
          F79106950F035D05FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          035D05035D05035D05035D05035D055BF7910C9C18035D05035D05035D05035D
          05035D05FF00FFFF00FFFF00FF035D055BF7913BDA6930CF572AC64D21B83C17
          A62B119F210D9E1C0A9A1506920E05930D058B0D035D05FF00FFFF00FF035D05
          5BF7915BF7915BF7915BF7915BF7915BF79118A92F5BF7915BF7915BF7915BF7
          915BF791035D05FF00FFFF00FFFF00FF035D05035D05035D05035D05035D055B
          F79125BC42035D05035D05035D05035D05035D05FF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FF035D055BF79130CE57035D05FF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF035D055B
          F7913BD968035D05FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FF035D055BF79148EB7F035D05FF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF035D055B
          F7915BF791035D05FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FF035D05035D05FF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
        TabOrder = 23
        OnClick = BitBtn3Click
      end
      object edtBarras: TEdit
        Left = 91
        Top = 28
        Width = 130
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 14
        ParentFont = False
        TabOrder = 24
        Text = '12345678901234'
        OnExit = edtBarrasExit
        OnKeyDown = edtBarrasKeyDown
      end
      object ckBarras: TCheckBox
        Left = 9
        Top = 3
        Width = 97
        Height = 17
        Caption = 'Barras:'
        TabOrder = 25
        OnClick = ckBarrasClick
      end
      object edtAtacado: TEdit
        Left = 947
        Top = 85
        Width = 95
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = clNavy
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 26
        OnEnter = edtAtacadoEnter
        OnExit = edtAtacadoExit
      end
    end
    object pnlCabecalho: TPanel
      Left = 1
      Top = 1
      Width = 1133
      Height = 98
      Align = alTop
      Color = clActiveCaption
      ParentBackground = False
      TabOrder = 4
      object Label20: TLabel
        Left = 925
        Top = 18
        Width = 49
        Height = 17
        Caption = 'Frete R$:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label22: TLabel
        Left = 818
        Top = 18
        Width = 34
        Height = 17
        Caption = 'CFOP:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label10: TLabel
        Left = 663
        Top = 18
        Width = 31
        Height = 17
        Caption = 'Sa'#237'da:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label9: TLabel
        Left = 501
        Top = 18
        Width = 47
        Height = 17
        Caption = 'Emiss'#227'o:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label6: TLabel
        Left = 422
        Top = 18
        Width = 64
        Height = 17
        Caption = '55/001/01'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
      end
      object Label5: TLabel
        Left = 282
        Top = 18
        Width = 134
        Height = 17
        Caption = 'Modelo/S'#233'rie/Sub-S'#233'rie:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label3: TLabel
        Left = 24
        Top = 18
        Width = 47
        Height = 17
        Caption = 'Nota N'#186':'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label4: TLabel
        Left = 24
        Top = 45
        Width = 66
        Height = 17
        Caption = 'Fornecedor:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label17: TLabel
        Left = 555
        Top = 45
        Width = 92
        Height = 17
        Caption = 'Tipo Pagamento:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label18: TLabel
        Left = 781
        Top = 47
        Width = 51
        Height = 17
        Caption = 'Dolar U$:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label66: TLabel
        Left = 856
        Top = 47
        Width = 72
        Height = 17
        Caption = 'Despesas R$:'
        FocusControl = b1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label67: TLabel
        Left = 943
        Top = 47
        Width = 73
        Height = 17
        Caption = 'Desconto R$:'
        FocusControl = b1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label19: TLabel
        Left = 1043
        Top = 48
        Width = 46
        Height = 17
        Caption = 'Total R$:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label14: TLabel
        Left = 196
        Top = 17
        Width = 20
        Height = 17
        Caption = '0/1:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Edit1: TEdit
        Left = 75
        Top = 15
        Width = 85
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        TabOrder = 0
        Text = '0123456789'
        OnExit = Edit1Exit
      end
      object btnNota: TBitBtn
        Left = 162
        Top = 15
        Width = 25
        Height = 25
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000120B0000120B00000000000000000000FF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF1CA5D51CA5D51CA5D51C
          A5D51CA5D520A5CF35872DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FF1CA5D581DAF48AD8F373D0F059C8ED46C0EA35872D459A2C35872DFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF1CA5D5A1E9FCA6E2F88DD9F46C
          D0F050C7EC35872D489A2935872DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FF1CA5D5B0EFFFC0EBFBA8E3F883DAF55ECFF135872D4C9F3235872DFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF1CA5D5B8F3FF8BC5A535872D35
          872D35872D35872D43A83B35872D35872D35872D35872DFF00FFFF00FFFF00FF
          FF00FF1CA5D5B8F2FF35872D59CE7A42C86545C16043BC5736B14341AF4644AB
          4244A63B49993A35872DFF00FFFF00FFFF00FF1CA5D5B8F2FF96C9AD35872D35
          872D35872D35872D41C46435872D35872D35872D35872DFF00FFFF00FFFF00FF
          FF00FF1CA5D5B8F2FFD9F5FFD2F4FFB4F0FF89EAFE35872D43CD7235872DFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF1CA5D5B8F2FFD9F5FFD2F4FFB4
          F0FF89E9FE35872D44D07435872DFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FF1CA5D5B8F2FFD9F5FFD2F4FFB4F0FF89E9FE35872D54D07D35872DFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF1CA5D5BAF3FFDFF8FFDAF8FFBB
          F4FF8EECFF88EBFF35872D1CA5D5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FF1CA5D5B7F3FFCDF0FBB9E9F798E3F676DEF77BE3FA8BEDFF1CA5D5FF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF1CA5D57AD3EE82D1EC7ED0EC73
          CFEC65CCEB5ACBEC5CCFEE1CA5D5FF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FF1CA5D59FE0F4AEEDF9A9EFFD9FEFFE92ECFD85E7FA70DBF51CA5D5FF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF1CA5D51CA5D51CA5D51C
          A5D51CA5D51CA5D51CA5D5FF00FFFF00FFFF00FFFF00FFFF00FF}
        TabOrder = 1
        OnClick = btnNotaClick
      end
      object DateTimePicker1: TDateTimePicker
        Left = 557
        Top = 15
        Width = 101
        Height = 25
        BevelInner = bvNone
        BevelOuter = bvNone
        Date = 42191.000000000000000000
        Time = 0.339772743056528300
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
      end
      object DateTimePicker2: TDateTimePicker
        Left = 706
        Top = 15
        Width = 101
        Height = 25
        BevelInner = bvNone
        BevelOuter = bvNone
        Date = 42191.000000000000000000
        Time = 0.339772743056528300
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 4
      end
      object Edit12: TEdit
        Left = 858
        Top = 15
        Width = 58
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        TabOrder = 5
        Text = '0000'
      end
      object Edit11: TEdit
        Left = 985
        Top = 15
        Width = 93
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        TabOrder = 6
        Text = '0,00'
        OnExit = Edit11Exit
      end
      object BitBtn1: TBitBtn
        Left = 24
        Top = 66
        Width = 25
        Height = 25
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000EB0E0000EB0E00000000000000000000FF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FF0B2645494D58FF00FFC15151C1515165282865282865282865282814557216
          1F2B161F2B161F2B161F2B161F2B0B2645344078375680494D58C15151DE7374
          DC6B6CD96466D964666528281455722D77912066811455721455720B26453440
          78307DD880CCF62580DCC15151BF6B6B9051518948497D3E3E65282814557295
          6E68885C54885C54956E68837B82487BBB80CCF62580DCFF00FFC15151E58283
          E27A7BDE7374DC6B6C652828885C54F3E2B4FFE3ABFFEEC9FBF2D4885C549A9C
          A32580DC161F2BFF00FFC15151BF6B6BB26565AA595A9A4C4C956E68EAD7AFFF
          D89AFFE6BDFFEED3FFFAF2FCFAEF956E68186381161F2BFF00FFC15151ED9596
          E98B8CE58283E27A7B885C54FAE6B2FFD090FFE2B7FFEACCFFF0D9FFEDCB885C
          541C6A89161F2BFF00FFC15151F09E9FED9596E98B8CE58283885C54F7E9BAFF
          DEB1FFD59FFFE1B6FFE3BAFFDC9E885C54207899161F2BFF00FFC15151F2A3A4
          F09E9FED9596E98B8C956E68E2D1BCFEFEFAFFE1B6FFCF8CFFD593F7E5B1956E
          68237FA0161F2BFF00FFC15151F2A3A4F2A3A4F09E9FED9596652828885C54E5
          D7C0F8EABBFBE7B2EAD7AD885C542A92B6288BAF161F2BFF00FFC15151BF6B6B
          B26565B55F60A55151652828145572956E68885C54885C54956E68161F2B2D99
          BD2A92B6161F2BFF00FFC15151F2A3A4F2A3A4F2A3A4F2A3A465282814557292
          EFFA92EFFA92EFFA92EFFA161F2B32A6CC2F9FC5161F2BFF00FFC15151F2A3A4
          F2A3A4C15151C1515165282814557292EFFA145572145572145572161F2B34AC
          D332A6CC161F2BFF00FFFF00FFC15151A48B7ADDD7D1FFFFFFFFFFFF65282814
          5572A48B7AC9CBC9FFFFFFFFFFFF161F2B34ACD3161F2BFF00FFFF00FFFF00FF
          C15151A48B7AA48B7AA48B7AA48B7A652828145572A48B7AA48B7AA48B7AA48B
          7A161F2B161F2BFF00FFFF00FFFF00FFFF00FFC15151C15151FF00FFFF00FFFF
          00FF652828145572FF00FFFF00FFFF00FFFF00FF161F2BFF00FF}
        TabOrder = 7
        OnClick = BitBtn1Click
      end
      object Edit2: TEdit
        Left = 60
        Top = 67
        Width = 57
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        ReadOnly = True
        TabOrder = 8
      end
      object Edit3: TEdit
        Left = 121
        Top = 67
        Width = 420
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        ReadOnly = True
        TabOrder = 9
      end
      object ComboBox1: TComboBox
        Left = 557
        Top = 66
        Width = 194
        Height = 25
        BevelKind = bkFlat
        Style = csDropDownList
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        TabOrder = 10
        OnExit = ComboBox1Exit
        Items.Strings = (
          'CAIXA'
          'PRAZO'
          'SEM VALOR')
      end
      object Edit9: TEdit
        Left = 757
        Top = 66
        Width = 87
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        TabOrder = 11
        OnExit = Edit9Exit
      end
      object Edit55: TEdit
        Left = 846
        Top = 66
        Width = 87
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        TabOrder = 12
        OnExit = Edit55Exit
      end
      object Edit56: TEdit
        Left = 935
        Top = 66
        Width = 87
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        TabOrder = 13
      end
      object Edit10: TEdit
        Left = 1024
        Top = 66
        Width = 87
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        TabOrder = 14
      end
      object CBTIPO: TComboBox
        Left = 221
        Top = 15
        Width = 45
        Height = 23
        Style = csDropDownList
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
        Items.Strings = (
          '0'
          '1')
      end
    end
    object pnlCarro: TPanel
      Left = 1
      Top = 99
      Width = 1133
      Height = 53
      Align = alTop
      Color = clMoneyGreen
      ParentBackground = False
      TabOrder = 5
      object Label69: TLabel
        Left = 25
        Top = 3
        Width = 32
        Height = 17
        Caption = 'Carro:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label70: TLabel
        Left = 124
        Top = 30
        Width = 36
        Height = 17
        Caption = 'Marca:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label71: TLabel
        Left = 341
        Top = 3
        Width = 45
        Height = 17
        Caption = 'Modelo:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object Label72: TLabel
        Left = 557
        Top = 3
        Width = 25
        Height = 17
        Caption = 'Ano:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object btnCar: TBitBtn
        Left = 25
        Top = 23
        Width = 25
        Height = 25
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE1E1E1CCCCCCCCCC
          CCCCCCCCE1E1E1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFE1E1E153B18C009E5E009D5D009E5E53B18CE1E1E1FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF53B18C00A66A00BA8677DF
          C400BA8600A66A53B18CFFFFFFDCDCDCCCCCCCDCDCDCFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFF009E5E00C08C00BB82FFFFFF00BB8200C08C009E5EFFFFFF878684
          646360888786FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF009F5C76E6CCFFFFFFFFFF
          FFFFFFFF77E5CC009C5CFFFFFF646160656261666261CCCCCCCCCCCCCCCCCCCC
          CCCCCCCCCC00A35D00CD9700C88FFFFFFF00C88F00CC98009D5DFFFFFF7A7878
          5452555453565553565654565654565753565C4F5626835D00AE6D00D29B73EC
          D200D29B00AE6D6DC7A1FFFFFFC4BAB0BBB7B3B7B6B5B7B7B6BAB8B7BCBAB8BC
          BAB8BEB8B8C6B5B84CA98400965000944F00964E56AB81FDFDFDFFFFFF108EFF
          FFFFF0FFE4B9FFECC9C3C4BEC7C8C0C9C9C1C9C9C1CBC7C1CCC3C1FFEDD2FFE3
          BFFFFFF5158DFFFFFFFFFFFFFF1290FFFFFFF5FFFFF3F2E9DFDADAD48D8D8F8F
          8F918F8F918D8D8FDBDAD5F5E9E0FFFFF4FFFFF71190FFFFFFFFDDDDDDB2AAA3
          89848181807F7F7E7DE1DFDCF7F5F1F8F5F1F8F5F1F7F5F1E1DFDC7F7E7D8180
          7F87837FAAA39CDDDDDD9A97948885828986857673737370708B898976747576
          74757674757674758B8989737070777473817D7C8682809A9895A09D9CA09D9C
          838280A3A19CB8B5AEC4BFB8BDB9B1BDB9B1BDB9B1BDB9B1C4BFB7B9B6AFA4A1
          9D838381A19D9DA09D9CFFFFFFFFFFFFB5B5B5FFF9E6FFF6E2FFF4E3FFF4E5FF
          F5E8FFF6ECFFF8EDFFF7E8FFF6E2F3E6D5B6B6B5FFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFF918D88E4D3B7FBE9C4FBE7C3FAE7C4FAE8C6F9E4BEFEE9C6D7C8B17C7B
          7AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE1E1E08987876B6C6C6A6B6C6A
          6B6C6A6B6C6A6B6C6B6C6C898888E1E1E0FFFFFFFFFFFFFFFFFF}
        TabOrder = 0
        OnClick = btnCarClick
      end
      object Edit58: TEdit
        Left = 61
        Top = 24
        Width = 57
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = 15654365
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        TabOrder = 1
      end
      object Edit59: TEdit
        Left = 125
        Top = 24
        Width = 204
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = 15654365
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        TabOrder = 2
      end
      object Edit60: TEdit
        Left = 341
        Top = 24
        Width = 204
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = 15654365
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        TabOrder = 3
      end
      object Edit61: TEdit
        Left = 558
        Top = 24
        Width = 68
        Height = 24
        BevelKind = bkFlat
        BorderStyle = bsNone
        Color = 15654365
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10485760
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        MaxLength = 9
        ParentFont = False
        TabOrder = 4
      end
    end
    object pnlSoma: TPanel
      Left = 1
      Top = 546
      Width = 1133
      Height = 56
      Align = alBottom
      Color = clCream
      ParentBackground = False
      TabOrder = 6
      object Label1: TLabel
        Left = 10
        Top = 14
        Width = 201
        Height = 23
        Caption = 'Quantidade de Itens: 0000'
        Color = clGray
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label74: TLabel
        Left = 267
        Top = 14
        Width = 185
        Height = 23
        Caption = 'TOTAL A PAGAR: R$ 0,00'
        Color = clGray
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label21: TLabel
        Left = 556
        Top = 14
        Width = 152
        Height = 23
        Caption = 'DESCONTO: R$ 0,00'
        Color = clSilver
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -17
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label2: TLabel
        Left = 953
        Top = 14
        Width = 156
        Height = 23
        Caption = 'Valor Total R$: 0,00'
        Color = clGray
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object Label76: TLabel
        Left = 717
        Top = 38
        Width = 402
        Height = 17
        Caption = 'F8 - DESCONTO       F10 - OBS       CTRL + D - RETORNA DESCONTO'
        FocusControl = b1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Transparent = True
      end
      object LB_ST: TLabel
        Left = 760
        Top = 14
        Width = 82
        Height = 23
        Caption = 'ST R$: 0,00'
        Color = clSilver
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -17
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
    end
  end
  object Panel4: TPanel
    AlignWithMargins = True
    Left = -4
    Top = 432
    Width = 1105
    Height = 210
    BevelOuter = bvNone
    BiDiMode = bdLeftToRight
    Color = 12829635
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentBiDiMode = False
    ParentBackground = False
    ParentFont = False
    TabOrder = 3
    Visible = False
    object Label40: TLabel
      Left = 64
      Top = 71
      Width = 42
      Height = 17
      Caption = 'C'#243'digo:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label41: TLabel
      Left = 130
      Top = 71
      Width = 46
      Height = 17
      Caption = 'Produto:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label42: TLabel
      Left = 512
      Top = 71
      Width = 27
      Height = 17
      Caption = 'Qtd.:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label43: TLabel
      Left = 590
      Top = 71
      Width = 64
      Height = 17
      Caption = 'Compra R$:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label44: TLabel
      Left = 702
      Top = 71
      Width = 46
      Height = 17
      Caption = 'Icms R$:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label45: TLabel
      Left = 786
      Top = 71
      Width = 34
      Height = 17
      Caption = 'ST R$:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label46: TLabel
      Left = 863
      Top = 71
      Width = 36
      Height = 17
      Caption = 'Pis R$:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label47: TLabel
      Left = 934
      Top = 71
      Width = 55
      Height = 17
      Caption = 'Cofins R$:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label48: TLabel
      Left = 1020
      Top = 71
      Width = 34
      Height = 17
      Caption = 'Ipi R$:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label49: TLabel
      Left = 208
      Top = 129
      Width = 49
      Height = 17
      Caption = 'Frete R$:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label50: TLabel
      Left = 292
      Top = 129
      Width = 35
      Height = 17
      Caption = 'CF R$:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label51: TLabel
      Left = 359
      Top = 129
      Width = 63
      Height = 17
      Caption = 'Margem %:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label52: TLabel
      Left = 447
      Top = 129
      Width = 71
      Height = 17
      Caption = 'Resultado R$'
      FocusControl = b1
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label53: TLabel
      Left = 542
      Top = 129
      Width = 93
      Height = 17
      Caption = 'Total Compra R$:'
      FocusControl = b1
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label54: TLabel
      Left = 654
      Top = 129
      Width = 62
      Height = 17
      Caption = 'V. Atual R$:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label55: TLabel
      Left = 734
      Top = 128
      Width = 90
      Height = 17
      Caption = 'Pre'#231'o Venda R$:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label57: TLabel
      Left = 114
      Top = 129
      Width = 80
      Height = 17
      Caption = 'Out. Desp. R$:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object StatusBar2: TStatusBar
      Left = 0
      Top = 191
      Width = 1105
      Height = 19
      Color = clTeal
      Panels = <>
    end
    object Edit28: TEdit
      Left = 63
      Top = 93
      Width = 57
      Height = 24
      BevelKind = bkFlat
      BorderStyle = bsNone
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 10485760
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 2
      OnExit = Edit28Exit
    end
    object Edit29: TEdit
      Left = 126
      Top = 93
      Width = 355
      Height = 24
      BevelKind = bkFlat
      BorderStyle = bsNone
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 10485760
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 3
    end
    object Edit31: TEdit
      Left = 494
      Top = 93
      Width = 57
      Height = 24
      BevelKind = bkFlat
      BorderStyle = bsNone
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 10485760
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 4
      OnExit = Edit31Exit
    end
    object Edit30: TEdit
      Left = 563
      Top = 93
      Width = 115
      Height = 24
      BevelKind = bkFlat
      BorderStyle = bsNone
      Color = 11579647
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 5
      OnExit = Edit30Exit
    end
    object Edit32: TEdit
      Left = 691
      Top = 93
      Width = 66
      Height = 24
      BevelKind = bkFlat
      BorderStyle = bsNone
      Color = 13750693
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 10485760
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 6
      OnExit = Edit32Exit
    end
    object Edit33: TEdit
      Left = 769
      Top = 93
      Width = 66
      Height = 24
      BevelKind = bkFlat
      BorderStyle = bsNone
      Color = 13750693
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 10485760
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 7
      OnExit = Edit33Exit
    end
    object Edit34: TEdit
      Left = 848
      Top = 93
      Width = 66
      Height = 24
      BevelKind = bkFlat
      BorderStyle = bsNone
      Color = 13750693
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 10485760
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 8
      OnExit = Edit34Exit
    end
    object Edit35: TEdit
      Left = 927
      Top = 93
      Width = 66
      Height = 24
      BevelKind = bkFlat
      BorderStyle = bsNone
      Color = 13750693
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 10485760
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 9
      OnExit = Edit35Exit
    end
    object Edit36: TEdit
      Left = 1006
      Top = 93
      Width = 66
      Height = 24
      BevelKind = bkFlat
      BorderStyle = bsNone
      Color = 13750693
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 10485760
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 10
      OnExit = Edit36Exit
    end
    object Edit45: TEdit
      Left = 118
      Top = 151
      Width = 66
      Height = 24
      BevelKind = bkFlat
      BorderStyle = bsNone
      Color = 13750693
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 10485760
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 11
      OnExit = Edit36Exit
    end
    object Edit37: TEdit
      Left = 198
      Top = 151
      Width = 66
      Height = 24
      BevelKind = bkFlat
      BorderStyle = bsNone
      Color = 4227327
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 12
      OnExit = Edit37Exit
    end
    object Edit38: TEdit
      Left = 277
      Top = 151
      Width = 66
      Height = 24
      BevelKind = bkFlat
      BorderStyle = bsNone
      Color = 4227327
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 13
      OnExit = Edit38Exit
    end
    object Edit39: TEdit
      Left = 356
      Top = 151
      Width = 66
      Height = 24
      BevelKind = bkFlat
      BorderStyle = bsNone
      Color = 4227327
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 14
      OnExit = Edit39Exit
    end
    object Edit40: TEdit
      Left = 435
      Top = 151
      Width = 95
      Height = 24
      BevelKind = bkFlat
      BorderStyle = bsNone
      Color = clTeal
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      ReadOnly = True
      TabOrder = 15
      OnExit = Edit27Exit
    end
    object Edit41: TEdit
      Left = 541
      Top = 151
      Width = 95
      Height = 24
      BevelKind = bkFlat
      BorderStyle = bsNone
      Color = 4227072
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      ReadOnly = True
      TabOrder = 16
      OnExit = Edit8Exit
    end
    object Edit42: TEdit
      Left = 646
      Top = 151
      Width = 78
      Height = 24
      BevelKind = bkFlat
      BorderStyle = bsNone
      Color = 16744576
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 10485760
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      ReadOnly = True
      TabOrder = 17
      OnExit = Edit24Exit
    end
    object Edit43: TEdit
      Left = 733
      Top = 151
      Width = 95
      Height = 24
      BevelKind = bkFlat
      BorderStyle = bsNone
      Color = clNavy
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 18
      OnEnter = Edit43Enter
      OnExit = Edit43Exit
    end
    object BitBtn5: TBitBtn
      Left = 846
      Top = 150
      Width = 27
      Height = 25
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFAF3E3F8F5D5DBCACAAEDE9E5DDDE
        DD8C3D3C8F2828FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFB4
        5652BF49498E4D4D862D2CDDCECCFFFFFF933E3D902423A14142FF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFB25753BC4546A15F5F883B3A9D8A89EDE7
        E5983E3F902323A14142FF00FFFF00FFFF00FFFF00FFAF3E3F8F5D5DBCACAAB0
        5450B53F40B85656BC6665B25757BB5D5DB75252B84A4A9E3E3FFF00FFFF00FF
        FF00FFB45652BF49498E4D4D862D2CA34843C28482E9D1D1E9D1CFEACFCCE9CC
        CBEADAD8C67473993535FF00FFFF00FFFF00FFB25753BC4546A15F5F883B3AA3
        4842DEBDBBEFF6F4E3E1E1E5E3E2E5E5E3EEF3F2C57675983334FF00FFFF00FF
        FF00FFB05450B53F40B85656BC6665A34843DCB5B4DEE0DED0CBCBD3CECED0CE
        CCE1E2E2C57575983334FF00FFAF3E3F8F5D5DA34843C28482E9D1D1E9D1CFA4
        4943DEB7B7EAEAE9DCD8D7DED9D8DDD9D8EBEAE9C97876983334B45652BF4949
        8E4D4DA34842DEBDBBEFF6F4E3E1E1E5E3E2C5A3A1DEE0E0D9D1D1D9D3D3D9D3
        D4DDDDDCB16B6AFF00FFB25753BC4546A15F5FA34843DCB5B4DEE0DED0CBCBD3
        CECED0CECCE1E2E2C57575983334FF00FFFF00FFFF00FFFF00FFB05450B53F40
        B85656A44943DEB7B7EAEAE9DCD8D7DED9D8DDD9D8EBEAE9C97876983334FF00
        FFFF00FFFF00FFFF00FFA34843C28482E9D1D1E9D1CFC5A3A1DEE0E0D9D1D1D9
        D3D3D9D3D4DDDDDCB16B6AFF00FFFF00FFFF00FFFF00FFFF00FFA34842DEBDBB
        EFF6F4E3E1E1E5E3E2E5E5E3EEF3F2C57675983334FF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFA34843DCB5B4DEE0DED0CBCBD3CECED0CECCE1E2E2C5
        7575983334FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFA44943DEB7B7
        EAEAE9DCD8D7DED9D8DDD9D8EBEAE9C97876983334FF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFC5A3A1DEE0E0D9D1D1D9D3D3D9D3D4DDDDDCB1
        6B6AFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
      TabOrder = 19
      OnClick = BitBtn5Click
    end
    object BitBtn6: TBitBtn
      Left = 878
      Top = 150
      Width = 27
      Height = 25
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FF00006E00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E0000
        6EFF00FFFF00FFFF00FFFF00FFFF00FF00006E001DE80010DC00006EFF00FFFF
        00FFFF00FFFF00FF00006E0004E20008E700006EFF00FFFF00FFFF00FFFF00FF
        00006E001AE2001FEB0010D900006EFF00FFFF00FF00006E0005DF0009EB0003
        DB00006EFF00FFFF00FFFF00FFFF00FFFF00FF00006E001ADF0020EB0013DC00
        006E00006E0005E2000BEB0004DA00006EFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FF00006E001BDF0022EB0012E60008EA0009EB0004DF00006EFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E001BE300
        16EB0011EB000ADF00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FF00006E0021E7001EEB001AEB0017DF00006EFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00006E062DE30430EB00
        20E2001EE20027EB0019DF00006EFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FF00006E0C35E40E3CEB052BDC00006E00006E001FDC002AEB001CDF0000
        6EFF00FFFF00FFFF00FFFF00FFFF00FF00006E1442E41645EB092ED900006EFF
        00FFFF00FF00006E0020D9012CEB001FE200006EFF00FFFF00FFFF00FFFF00FF
        00006E1C4BE71037DB00006EFF00FFFF00FFFF00FFFF00FF00006E0022DC0027
        E400006EFF00FFFF00FFFF00FFFF00FFFF00FF00006E00006EFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FF00006E00006EFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
      TabOrder = 20
      OnClick = BitBtn6Click
    end
    object Panel5: TPanel
      Left = 0
      Top = 0
      Width = 1105
      Height = 57
      Align = alTop
      Caption = 'EDITAR PRODUTOS/SERVI'#199'OS COMPRAS'
      Color = clGray
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 0
      object Label56: TLabel
        Left = 9
        Top = 5
        Width = 5
        Height = 12
        Caption = '0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
    end
    object btnBuscaProd: TBitBtn
      Left = 35
      Top = 93
      Width = 27
      Height = 25
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFE1ECF9A0C2ED77A9E56299E16299E176A7E5A2C4ECE2EDF9FFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9FBFE9EC2EC5E99E05E99E05E99E05E
        99E05E99E05E99E05E99E05E99E0A1C3EDFAFCFEFFFFFFFFFFFFFFFFFFF9FBFE
        84B2E85E99E05E99E05E99E05E99E05E99E05E99E05E99E05E99E05E99E05E99
        E086B3E8FAFCFEFFFFFFFFFFFF9EC2EC5E99E05E99E05E99E05E99E05E99E05E
        99E05E99E05E99E05E97DD5F77996487B55E99E0A1C3EDFFFFFFE1ECF95E99E0
        5E99E05E99E05E99E05E99E05E99E05E99E05E99E05E97DD607594735D506684
        AD5E99E05E99E0E2EDF99EC2ED5E99E05E99E05E99E05B94D890B0D7C7D7EACB
        DAED9DB7D9607390735D506680A55E99E05E99E05E99E0A2C4EC75A8E45E99E0
        5E99E05D97DDBACDE5E2EAF2C8C8C0C8C6BADADCDFD8D3D16982A75E99E05E99
        E05E99E05E99E076A7E55F99E15E99E05E99E081AADCE8EEF5D2B580D4B377D4
        B377D4B378D9DCE0A1C3ED5E99E05E99E05E99E05E99E06299E15F99E15E99E0
        5E99E0ADC7E6C7CCCFD4B377D4B377D4B377D4B377C3C1B6CCDFF55E99E05E99
        E05E99E05E99E06299E175A7E45E99E05E99E0A9C6E8C7CCD1D4B377D4B377D4
        B377D4B377BFBFB8C8DCF45E99E05E99E05E99E05E99E077A9E59EC2EC5E99E0
        5E99E07AAAE5EFF3F8BEAB86D2B276D3B277C4AA7AE1E7EF94BBEA5E99E05E99
        E05E99E05E99E0A0C2EDDFEBF95E99E05E99E05E99E0A4C4ECEFF3F8C4C9CEC0
        C5C8E7EDF4BED5F05E99E05E99E05E99E05E99E05E99E0E1ECF9FFFFFF9CC0EC
        5E99E05E99E05E99E07AABE5ACCBEFB1CDF086B3E85E99E05E99E05E99E05E99
        E05E99E09EC2EDFFFFFFFFFFFFF9FBFE84AFE75E99E05E99E05E99E05E99E05E
        99E05E99E05E99E05E99E05E99E05E99E084B2E8F9FBFEFFFFFFFFFFFFFFFFFF
        F9FBFE9CC0EC5E99E05E99E05E99E05E99E05E99E05E99E05E99E05E99E09EC2
        ECF9FBFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFEBF99EC2EC75A7E45F
        99E15F99E175A8E49EC2EDE1ECF9FFFFFFFFFFFFFFFFFFFFFFFF}
      TabOrder = 21
      OnClick = btnBuscaProdClick
    end
  end
  object Panel8: TPanel
    Left = 367
    Top = 346
    Width = 409
    Height = 333
    BevelInner = bvLowered
    Color = 14671871
    ParentBackground = False
    TabOrder = 4
    Visible = False
    object Label73: TLabel
      Left = 8
      Top = 72
      Width = 82
      Height = 13
      Caption = 'TIPO DESCONTO:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      ParentFont = False
    end
    object GroupBox20: TGroupBox
      Left = 116
      Top = 102
      Width = 181
      Height = 52
      Caption = 'VALOR R$'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      object MaskEdit25: TMaskEdit
        Left = 10
        Top = 18
        Width = 159
        Height = 26
        BevelKind = bkFlat
        BorderStyle = bsNone
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        Text = ''
      end
    end
    object Panel9: TPanel
      Left = 2
      Top = 307
      Width = 405
      Height = 24
      Align = alBottom
      Color = 4210816
      ParentBackground = False
      TabOrder = 2
    end
    object BitBtn11: TBitBtn
      Left = 113
      Top = 279
      Width = 75
      Height = 25
      Caption = 'Cancelar'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFF4F3F0DDD8D1CCC7BCC7C0B0C7C0B0CDC8BDDEDAD1F5F4F1FFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDDCD8D0CBC3B8E3E0D9F5F3F1FD
        FDFDFDFDFDF4F3F0E3E0D9CBC3B8DDD9D1FDFDFDFFFFFFFFFFFFFFFFFFFDFDFD
        D3CDC4D9D4CBFCFCFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFBFBD8D4
        CAD4CFC3FDFDFDFFFFFFFFFFFFDCD8D0D9D4CBFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD8D4CADDD9D1FFFFFFF4F3F0CBC5B6
        FCFCFBFFFFFF9FA5FA707AF6EEF0FEFFFFFFFFFFFFEEEFFE6F77F6A3A9FAFFFF
        FFFCFBFBCBC3B8F5F4F1DDD9D0E4E0DAFFFFFFFFFFFF6974F73643F45963F6EE
        F0FEEEF0FE5863F63643F46F77F6FFFFFFFFFFFFE3E0D9DEDAD1CEC8BCF5F4F1
        FFFFFFFFFFFFECEDFE5560F63643F45963F65963F63643F45863F6EEEFFEFFFF
        FFFFFFFFF4F3F0CDC8BDC4C0B2FDFDFDFFFFFFFFFFFFFFFFFFEDEEFE5562F636
        43F43643F45963F6EEF0FEFFFFFFFFFFFFFFFFFFFDFDFDC7C0B0C4C0B2FDFDFD
        FFFFFFFFFFFFFFFFFFEEEFFE5562F63643F43643F45963F6EEF0FEFFFFFFFFFF
        FFFFFFFFFDFDFDC7C0B0CDC7BBF5F4F2FFFFFFFFFFFFEEEFFE5562F63643F455
        62F65562F63643F45963F6EEF0FEFFFFFFFFFFFFF5F3F1CCC7BCDCD8D0E4E1DA
        FFFFFFFFFFFF6C76F73643F45562F6EEEFFEEDEEFE5560F63643F4707AF6FFFF
        FFFFFFFFE3E0D9DDD8D1F4F3F0C9C5B7FCFCFBFFFFFF9CA3FA6C76F7EEEFFEFF
        FFFFFFFFFFECEDFE6974F79FA5FAFFFFFFFCFCFBCBC3B8F4F3F0FFFFFFDCD7CF
        D9D5CCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFD9D4CBDDD9D0FFFFFFFFFFFFFDFDFCD3CEC3D9D5CCFCFCFBFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFCFCFBD9D4CBD3CDC4FDFDFDFFFFFFFFFFFFFFFFFF
        FDFDFCDCD7CFC9C5B7E4E1DAF5F4F2FDFDFDFDFDFDF5F4F1E4E0DACBC5B6DCD8
        D0FDFDFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF4F3F0DCD8D0CDC7BBC4
        C0B2C4C0B2CEC8BCDDD9D0F4F3F0FFFFFFFFFFFFFFFFFFFFFFFF}
      ParentFont = False
      TabOrder = 3
      OnClick = BitBtn11Click
    end
    object BitBtn12: TBitBtn
      Left = 219
      Top = 279
      Width = 75
      Height = 25
      Caption = 'Salvar'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        D4AE74C1862ECABBA2CABBA2CABBA2CABBA2CABBA2CABBA2CABBA2CABBA2C186
        2ED4AF75FFFFFFFFFFFFFFFFFFFFFFFFD69433DB9834F1F0ECF1F0ECF1F0ECF1
        F0ECF1F0ECF1F0ECF1F0ECF1F0ECDB9834D59432FFFFFFFFFFFFFFFFFFFFFFFF
        DB9834DB9834F1F0ECDEDCD7D4D2CCD4D2CCD4D2CCD4D2CCDEDCD7F1F0ECDB98
        34DB9834FFFFFFFFFFFFFFFFFFFFFFFFDB9834DB9834F1F0ECDEDCD7D5D2CED5
        D2CED5D2CED5D2CEDFDDD7F1F0ECDB9834DB9834FFFFFFFFFFFFFFFFFFFFFFFF
        DB9834DB9834EEE5D4F1F0ECF1F0ECF1F0ECF1F0ECF1F0ECF1F0ECEEE3D2DB98
        34DB9834FFFFFFFFFFFFFFFFFFFFFFFFDB9834DB9834DEA147E2B673E2B773E2
        B773E2B773E2B773E2B672DEA146DB9834DB9834FFFFFFFFFFFFFFFFFFFFFFFF
        DB9834DB9834DB9834DB9834DB9834DB9834DB9834DB9834DB9834DB9834DB98
        34DB9834FFFFFFFFFFFFFFFFFFFFFFFFDB9834DB9834DB9834DB9834DB9834DB
        9834DB9834DB9834DB9834DB9834DB9834DB9834FFFFFFFFFFFFFFFFFFFFFFFF
        DB9834DB9834C6892DC3954ECBA569CBA569CBA569CBA569C3954DC68A2DDB98
        34DB9834FFFFFFFFFFFFFFFFFFFFFFFFDB9834DB9834C49751D7D6CDBFBFB3C7
        C6BCF1F0ECF1F0ECF0EFEAC3954DDB9834DB9834FFFFFFFFFFFFFFFFFFFFFFFF
        D99635DB9834CCA76CBEBDB2A6A595A6A595F1F0ECF1F0ECF1F0ECCBA569DB98
        34EDCB99FFFFFFFFFFFFFFFFFFFFFFFFE8BE7FD99635CCA76CD4D2CCCCC9C3CC
        C9C3F1F0ECF1F0ECF1F0ECCBA569EDCB99FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
      ParentFont = False
      TabOrder = 4
      OnClick = BitBtn12Click
    end
    object GroupBox21: TGroupBox
      Left = 116
      Top = 214
      Width = 181
      Height = 52
      Caption = 'TOTAL R$'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      object MaskEdit26: TMaskEdit
        Left = 10
        Top = 18
        Width = 159
        Height = 26
        BevelKind = bkFlat
        BorderStyle = bsNone
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        Text = ''
      end
    end
    object GroupBox18: TGroupBox
      Left = 116
      Top = 160
      Width = 181
      Height = 52
      Caption = 'DESCONTO R$:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
      object MaskEdit23: TMaskEdit
        Left = 10
        Top = 18
        Width = 159
        Height = 26
        BevelKind = bkFlat
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI Light'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        Text = ''
        OnExit = MaskEdit23Exit
      end
    end
    object ComboBox2: TComboBox
      Left = 113
      Top = 69
      Width = 73
      Height = 21
      Style = csDropDownList
      TabOrder = 7
      OnExit = ComboBox2Exit
      Items.Strings = (
        'R$'
        '%')
    end
    object Panel10: TPanel
      Left = 2
      Top = 2
      Width = 405
      Height = 58
      Align = alTop
      Caption = 'DESCONTO TOTAL'
      Color = 4210816
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -20
      Font.Name = 'Segoe UI Light'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 0
    end
  end
  object Panel11: TPanel
    Left = 132
    Top = 256
    Width = 849
    Height = 198
    Color = clGray
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 5
    Visible = False
    object Label77: TLabel
      Left = 16
      Top = 16
      Width = 77
      Height = 15
      Caption = 'Observa'#231#245'es :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Memo1: TMemo
      Left = 16
      Top = 40
      Width = 817
      Height = 121
      BevelKind = bkFlat
      BorderStyle = bsNone
      ScrollBars = ssVertical
      TabOrder = 0
    end
    object BitBtn9: TBitBtn
      Left = 802
      Top = 164
      Width = 31
      Height = 29
      Glyph.Data = {
        F6060000424DF606000000000000360000002800000018000000180000000100
        180000000000C0060000C40E0000C40E00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF995F
        33D7961FDEAE5BEACC97FBF4E9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFA86A38D7971FD2901CD2901CD2901CD2901CDFAF5BECD09EF9F1
        E3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFDDBEA4C0A28A8C8F958B4D1AD8991FD2901CD2901CD2901CD2901C
        D2901CD2901CD2901CD49527E5BC6FD0AB8FFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFB97B45864B1F0B101B6F3702D9991FD2901DD2
        901DD2901DD2901DD2901DD2901DD2901DD2901DD5951DA4581FFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBF824E894E200A0F1B743A
        02DA9920D3901ED3901ED3901ED3901ED3901ED3901ED3901ED3901ED6941DA7
        5D23FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7FCFFFFFFFFFFFFC38650
        8D5122090F1B783D02DB9921D4911FD4911FD4911FD4911FD4911FD4911FD491
        1FD4911FD7951EAA6125FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1513CDFF
        FFFFFFFFFFCF924E8D5525090F1B7B4102DB9A23D49220D49220D49220D49220
        D49220D49220D49220D49220D7961FAD6528FFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF1513CD1B1BE4FFFFFFD89F57925826090E1B804606DC9B25D69522D5
        9423D59423D59423D59423D59423D59423D59423D79722B0682CFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF1513CD242CF81519E8805066A1621F090E198649
        0AD7911FC48727D79623D59525D59525D59525D59525D59525D59525D79924B3
        6B2D1F2CEB1F2CEB222DEB222CEB212CEB212BEB222CEC2532F42331F61925F7
        3624820D110E884B0BEAD095C4CBDCC07917D79929D79728D79728D79728D797
        28D79728D99B27B7702F6D76EF263DF42A3FF42A3FF42A3EF4293DF4293CF427
        3AF32739F32839F5202FF80B098F905106EAC875DEC391D49425D7992CD79A2C
        D79A2CD79A2CD79A2CD79A2CDA9E2CB974316F78EF2A44F42D46F42D45F42C45
        F42C44F42C42F42C42F42B41F4293EF42F48F65C6FFF4F2B7DE8B84DDFAD4DE0
        B054DDA745D99E32D99B2FD99C30D99C31D99C31DCA031BC7833707BF22A45F4
        2C48F42C47F42C46F42C45F42C46F32F48F42C45F43852F595A7FF1B1ACF9658
        19E7BB5AE0B256E0B256E0B357E1B45ADEAC4BD9A036D99F36DAA037DCA437C1
        7D357480F484A0FA849EF9849EF9839CF9849CF98BA0FA2E4BF43D5BF691A7FF
        2620D60B0D119A5E1DE8BC65E2B45DE2B45DE2B45DE2B45DE2B65EE3B45EDFAB
        4BDDA33BDFA73EC480363A3AED4D50EF4B4EEF4A4EEF4A4EEF4B50EF363BEF44
        67F794ACFE6245B7A56B2C070C149E6524E9C16CE4B965E4B965E4B965E4B965
        E4B965E4B965E4BA67E4B660DFAA46C88439FFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF292BEF8DA1F92527FAE9B862AB7132060B16A46A27ECC475E6BC6DE6
        BC6DE6BC6DE6BC6DE6BC6DE6BC6DE6BC6DE6BC6FE8C071CA8937FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF2B27F11B17F1FFFFFFE5B15DAB7536060A16AA6F
        2BEDC97BE8C274E8C274E8C274E8C274E8C274E8C274E8C274E8C274EAC679CD
        8C3BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1812F1FFFFFFFFFFFFE0AD66
        AF7838050A15AF752EEFCD84EAC67DEAC67DEAC67DEAC67DEAC67DEAC67DEAC6
        7DEAC67DEDCA83D0903CFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFE1B06AB17B3A040A15B27A32F1D18FEDCA86EDCA86EDCA86EDCA86
        EDCA86EDCA86EDCA86EDCA86EFCE8DD3943DFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFE3B46CB37E3B040914B88037F4D797EFD08FEF
        D08FEFD08FEFD08FEFD08FEFD08FEFD08FEFD08FF1D496D6993FFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE5B86DB8823E040A14C690
        3FFFE4A9F8DE9FF6DA9CF3D79AF2D799F2D799F2D799F2D799F2D799F4DBA0D8
        9C41FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE6BB71
        B7833F04091426211C847458907B5DC8B182F4DCA6FEE8B0FAE4ADF9E2ABF7DF
        A9F6DFA7F7E2AFDBA045FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFE9BD72D09B4870512E75552F6D4F2C6B4D2B6749296245275C4024
        B28B4FBF9655EDCA7BF0D38FF4D99BDFA748FFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFE9C175E6B352EAB755EBB855EBB855EBB855EB
        B855EBB855EAB755E8B351E6B150E3AD4EE3AC4DE3AC4DE4B050}
      TabOrder = 1
      OnClick = BitBtn9Click
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 1000
    Top = 529
    object Editar1: TMenuItem
      Caption = 'Editar'
      OnClick = Editar1Click
    end
    object Excluiritem1: TMenuItem
      Caption = 'Excluir item'
      OnClick = Excluiritem1Click
    end
    object IncluirLote1: TMenuItem
      Caption = 'Incluir Lote'
      OnClick = IncluirLote1Click
    end
  end
  object ppReport1: TppReport
    AutoStop = False
    DataPipeline = ppDBPipeline1
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.Duplex = dpNone
    PrinterSetup.PaperName = 'A4'
    PrinterSetup.PrinterName = 'Default'
    PrinterSetup.SaveDeviceSettings = False
    PrinterSetup.mmMarginBottom = 6350
    PrinterSetup.mmMarginLeft = 6350
    PrinterSetup.mmMarginRight = 6350
    PrinterSetup.mmMarginTop = 6350
    PrinterSetup.mmPaperHeight = 297000
    PrinterSetup.mmPaperWidth = 210000
    PrinterSetup.PaperSize = 9
    ArchiveFileName = '($MyDocuments)\ReportArchive.raf'
    DeviceType = 'Screen'
    DefaultFileDeviceType = 'PDF'
    EmailSettings.ReportFormat = 'PDF'
    EmailSettings.ConnectionSettings.MailService = 'SMTP'
    EmailSettings.ConnectionSettings.WebMail.GmailSettings.OAuth2.RedirectPort = 0
    EmailSettings.ConnectionSettings.WebMail.Outlook365Settings.OAuth2.RedirectPort = 0
    EmailSettings.ConnectionSettings.EnableMultiPlugin = False
    LanguageID = 'Default'
    OpenFile = False
    OutlineSettings.CreateNode = True
    OutlineSettings.CreatePageNodes = True
    OutlineSettings.Enabled = True
    OutlineSettings.Visible = True
    ThumbnailSettings.Enabled = True
    ThumbnailSettings.Visible = True
    ThumbnailSettings.DeadSpace = 30
    ThumbnailSettings.PageHighlight.Width = 3
    ThumbnailSettings.ThumbnailSize = tsSmall
    PDFSettings.EmbedFontOptions = [efUseSubset]
    PDFSettings.EncryptSettings.AllowCopy = True
    PDFSettings.EncryptSettings.AllowInteract = True
    PDFSettings.EncryptSettings.AllowModify = True
    PDFSettings.EncryptSettings.AllowPrint = True
    PDFSettings.EncryptSettings.AllowExtract = True
    PDFSettings.EncryptSettings.AllowAssemble = True
    PDFSettings.EncryptSettings.AllowQualityPrint = True
    PDFSettings.EncryptSettings.Enabled = False
    PDFSettings.EncryptSettings.KeyLength = kl40Bit
    PDFSettings.EncryptSettings.EncryptionType = etRC4
    PDFSettings.DigitalSignatureSettings.SignPDF = False
    PDFSettings.FontEncoding = feAnsi
    PDFSettings.ImageCompressionLevel = 25
    PDFSettings.PDFAFormat = pafNone
    PreviewFormSettings.PageBorder.mmPadding = 0
    PreviewFormSettings.WindowState = wsMaximized
    PreviewFormSettings.ZoomSetting = zs100Percent
    RTFSettings.DefaultFont.Charset = DEFAULT_CHARSET
    RTFSettings.DefaultFont.Color = clWindowText
    RTFSettings.DefaultFont.Height = -13
    RTFSettings.DefaultFont.Name = 'Arial'
    RTFSettings.DefaultFont.Style = []
    TextFileName = '($MyDocuments)\Report.pdf'
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = True
    XLSSettings.AppName = 'ReportBuilder'
    XLSSettings.Author = 'ReportBuilder'
    XLSSettings.Subject = 'Report'
    XLSSettings.Title = 'Report'
    XLSSettings.WorksheetName = 'Report'
    CloudDriveSettings.DropBoxSettings.OAuth2.RedirectPort = 0
    CloudDriveSettings.DropBoxSettings.DirectorySupport = True
    CloudDriveSettings.GoogleDriveSettings.OAuth2.RedirectPort = 0
    CloudDriveSettings.GoogleDriveSettings.DirectorySupport = False
    CloudDriveSettings.OneDriveSettings.OAuth2.RedirectPort = 0
    CloudDriveSettings.OneDriveSettings.DirectorySupport = True
    Left = 366
    Top = 549
    Version = '21.02'
    mmColumnWidth = 0
    DataPipelineName = 'ppDBPipeline1'
    object ppHeaderBand1: TppHeaderBand
      Background.Brush.Style = bsClear
      Border.mmPadding = 0
      mmBottomOffset = 0
      mmHeight = 41804
      mmPrintPosition = 0
      object ppLabel1: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label1'
        HyperlinkEnabled = False
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'ENTRADA DE PEDIDOS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 11
        Font.Style = [fsBold]
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 5255
        mmLeft = 529
        mmTop = 3704
        mmWidth = 196850
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel2: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label2'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        Caption = 'NOTA:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4379
        mmLeft = 1052
        mmTop = 13229
        mmWidth = 9009
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel3: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label3'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        Caption = 'NOTA:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = [fsBold]
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4379
        mmLeft = 11377
        mmTop = 13229
        mmWidth = 9885
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel4: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label4'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        Caption = 'EMISS'#195'O:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4498
        mmLeft = 84402
        mmTop = 13229
        mmWidth = 13494
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel5: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label5'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        Caption = 'NOTA:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = [fsBold]
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4498
        mmLeft = 99219
        mmTop = 13229
        mmWidth = 9790
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel6: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label6'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        Caption = 'CFOP:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4498
        mmLeft = 164042
        mmTop = 13229
        mmWidth = 8202
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel7: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label7'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        Caption = 'NOTA:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = [fsBold]
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4498
        mmLeft = 174625
        mmTop = 13229
        mmWidth = 9790
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel8: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label8'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        Caption = 'FORNECEDOR:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4379
        mmLeft = 794
        mmTop = 19050
        mmWidth = 20395
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel9: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label9'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        Caption = 'NOTA:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = [fsBold]
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4498
        mmLeft = 22225
        mmTop = 19050
        mmWidth = 9790
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel10: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label10'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        Caption = 'TIPO PAGAMENTO:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4498
        mmLeft = 141817
        mmTop = 19050
        mmWidth = 26723
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel11: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label11'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        Caption = 'NOTA:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = [fsBold]
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4498
        mmLeft = 170921
        mmTop = 19050
        mmWidth = 9790
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel12: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label12'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        Caption = 'C'#211'DIGO'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 8
        Font.Style = [fsBold]
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 3879
        mmLeft = 2646
        mmTop = 36513
        mmWidth = 11011
        BandType = 0
        LayerName = Foreground
      end
      object ppLine1: TppLine
        DesignLayer = ppDesignLayer1
        UserName = 'Line1'
        Border.mmPadding = 0
        Weight = 0.750000000000000000
        mmHeight = 265
        mmLeft = 794
        mmTop = 41539
        mmWidth = 196586
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel13: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label13'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        Caption = 'PRODUTO'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 8
        Font.Style = [fsBold]
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 3879
        mmLeft = 46296
        mmTop = 36513
        mmWidth = 13764
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel15: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label15'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        Caption = 'QTD.:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 8
        Font.Style = [fsBold]
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 3879
        mmLeft = 94178
        mmTop = 36513
        mmWidth = 7382
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel16: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label16'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        Caption = 'CUSTO R$:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 8
        Font.Style = [fsBold]
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 3439
        mmLeft = 108464
        mmTop = 36513
        mmWidth = 14288
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel17: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label17'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        Caption = 'DESC. R$:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 8
        Font.Style = [fsBold]
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 3439
        mmLeft = 164313
        mmTop = 36513
        mmWidth = 12965
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel18: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label18'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        Caption = 'TOTAL R$:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 8
        Font.Style = [fsBold]
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 3879
        mmLeft = 181775
        mmTop = 36513
        mmWidth = 13889
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel14: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label14'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        Caption = 'DESCRI'#199#195'O DOS PRODUTOS DE ENTRADA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = [fsBold]
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4379
        mmLeft = 67541
        mmTop = 26194
        mmWidth = 62562
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel36: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label36'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        Caption = 'VENDA R$'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 8
        Font.Style = [fsBold]
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 3439
        mmLeft = 126122
        mmTop = 36513
        mmWidth = 14288
        BandType = 0
        LayerName = Foreground
      end
      object ppLabel37: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label37'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        Caption = 'MARGEM %'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 8
        Font.Style = [fsBold]
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 3439
        mmLeft = 144462
        mmTop = 36513
        mmWidth = 16934
        BandType = 0
        LayerName = Foreground
      end
    end
    object ppDetailBand1: TppDetailBand
      Background1.Brush.Style = bsClear
      Background2.Brush.Style = bsClear
      Border.mmPadding = 0
      mmBottomOffset = 0
      mmHeight = 4233
      mmPrintPosition = 0
      object ppDBText1: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'DBText1'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        DataField = 'CODIGO'
        DataPipeline = ppDBPipeline1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 8
        Font.Style = []
        ParentDataPipeline = False
        TextAlignment = taCentered
        Transparent = True
        DataPipelineName = 'ppDBPipeline1'
        mmHeight = 3879
        mmLeft = 1852
        mmTop = 0
        mmWidth = 13494
        BandType = 4
        LayerName = Foreground
      end
      object ppDBText2: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'DBText2'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        DataField = 'descricao'
        DataPipeline = ppDBPipeline1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 8
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'ppDBPipeline1'
        mmHeight = 3879
        mmLeft = 17721
        mmTop = 0
        mmWidth = 70379
        BandType = 4
        LayerName = Foreground
      end
      object ppDBText3: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'DBText3'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        DataField = 'QTD'
        DataPipeline = ppDBPipeline1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 8
        Font.Style = []
        ParentDataPipeline = False
        TextAlignment = taCentered
        Transparent = True
        DataPipelineName = 'ppDBPipeline1'
        mmHeight = 3879
        mmLeft = 91003
        mmTop = 0
        mmWidth = 13494
        BandType = 4
        LayerName = Foreground
      end
      object ppDBText4: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'DBText4'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        DataField = 'DESCONTO'
        DataPipeline = ppDBPipeline1
        DisplayFormat = '#0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 8
        Font.Style = []
        ParentDataPipeline = False
        TextAlignment = taCentered
        Transparent = True
        DataPipelineName = 'ppDBPipeline1'
        mmHeight = 3969
        mmLeft = 164328
        mmTop = 0
        mmWidth = 13494
        BandType = 4
        LayerName = Foreground
      end
      object ppDBText5: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'DBText5'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        DataField = 'PRECO'
        DataPipeline = ppDBPipeline1
        DisplayFormat = '#0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 8
        Font.Style = []
        ParentDataPipeline = False
        TextAlignment = taCentered
        Transparent = True
        DataPipelineName = 'ppDBPipeline1'
        mmHeight = 3969
        mmLeft = 108454
        mmTop = 0
        mmWidth = 13494
        BandType = 4
        LayerName = Foreground
      end
      object ppDBText6: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'DBText6'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        DataField = 'TOTAL'
        DataPipeline = ppDBPipeline1
        DisplayFormat = '#0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 8
        Font.Style = []
        ParentDataPipeline = False
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline1'
        mmHeight = 3969
        mmLeft = 178330
        mmTop = 0
        mmWidth = 16933
        BandType = 4
        LayerName = Foreground
      end
      object ppDBText7: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'DBText7'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        DataField = 'preco_venda'
        DataPipeline = ppDBPipeline1
        DisplayFormat = '#0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 8
        Font.Style = []
        ParentDataPipeline = False
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppDBPipeline1'
        mmHeight = 3969
        mmLeft = 124800
        mmTop = 0
        mmWidth = 16404
        BandType = 4
        LayerName = Foreground
      end
      object ppDBText8: TppDBText
        DesignLayer = ppDesignLayer1
        UserName = 'DBText8'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        DataField = 'perc'
        DataPipeline = ppDBPipeline1
        DisplayFormat = '#0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 8
        Font.Style = []
        ParentDataPipeline = False
        TextAlignment = taCentered
        Transparent = True
        DataPipelineName = 'ppDBPipeline1'
        mmHeight = 3969
        mmLeft = 144464
        mmTop = 0
        mmWidth = 15609
        BandType = 4
        LayerName = Foreground
      end
    end
    object ppFooterBand1: TppFooterBand
      Background.Brush.Style = bsClear
      Border.mmPadding = 0
      mmBottomOffset = 0
      mmHeight = 0
      mmPrintPosition = 0
    end
    object ppSummaryBand1: TppSummaryBand
      Background.Brush.Style = bsClear
      Border.mmPadding = 0
      PrintHeight = phDynamic
      mmBottomOffset = 0
      mmHeight = 73290
      mmPrintPosition = 0
      object ppLine2: TppLine
        DesignLayer = ppDesignLayer1
        UserName = 'Line2'
        Border.mmPadding = 0
        Weight = 0.750000000000000000
        mmHeight = 265
        mmLeft = 0
        mmTop = 0
        mmWidth = 196586
        BandType = 7
        LayerName = Foreground
      end
      object ppDBCalc1: TppDBCalc
        DesignLayer = ppDesignLayer1
        UserName = 'DBCalc1'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        DataField = 'qtd'
        DataPipeline = ppDBPipeline1
        DisplayFormat = '#0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        DataPipelineName = 'ppDBPipeline1'
        mmHeight = 4498
        mmLeft = 95250
        mmTop = 1058
        mmWidth = 22754
        BandType = 7
        LayerName = Foreground
      end
      object ppDBCalc2: TppDBCalc
        DesignLayer = ppDesignLayer1
        UserName = 'DBCalc2'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        DataField = 'total'
        DataPipeline = ppDBPipeline1
        DisplayFormat = '#0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        DataPipelineName = 'ppDBPipeline1'
        mmHeight = 4498
        mmLeft = 153427
        mmTop = 794
        mmWidth = 22754
        BandType = 7
        LayerName = Foreground
      end
      object ppLabel19: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label19'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        Caption = 'Quantidade Total:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = [fsBold]
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4498
        mmLeft = 69586
        mmTop = 1058
        mmWidth = 26194
        BandType = 7
        LayerName = Foreground
      end
      object ppLabel20: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label20'
        HyperlinkEnabled = False
        Border.mmPadding = 0
        Caption = 'Valor Total R$:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = [fsBold]
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4498
        mmLeft = 130143
        mmTop = 794
        mmWidth = 21696
        BandType = 7
        LayerName = Foreground
      end
      object ppLabel21: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label21'
        HyperlinkEnabled = False
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'DESPESAS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 10
        Font.Style = [fsBold]
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4755
        mmLeft = 1588
        mmTop = 13758
        mmWidth = 194734
        BandType = 7
        LayerName = Foreground
      end
      object ppLabel22: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label22'
        HyperlinkEnabled = False
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'ADIANTAMENTO:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4498
        mmLeft = 30692
        mmTop = 20638
        mmWidth = 34396
        BandType = 7
        LayerName = Foreground
      end
      object ppLabel23: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label23'
        HyperlinkEnabled = False
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'COMISS'#195'O:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4498
        mmLeft = 30692
        mmTop = 25929
        mmWidth = 34396
        BandType = 7
        LayerName = Foreground
      end
      object ppLabel24: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label24'
        HyperlinkEnabled = False
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'DESCARGA:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4498
        mmLeft = 30692
        mmTop = 31221
        mmWidth = 34396
        BandType = 7
        LayerName = Foreground
      end
      object ppLabel25: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label25'
        HyperlinkEnabled = False
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'DIFEREN'#199'A:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4498
        mmLeft = 30692
        mmTop = 36513
        mmWidth = 34396
        BandType = 7
        LayerName = Foreground
      end
      object ppLabel26: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label26'
        HyperlinkEnabled = False
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'FRETE:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4498
        mmLeft = 30692
        mmTop = 41804
        mmWidth = 34396
        BandType = 7
        LayerName = Foreground
      end
      object ppLabel27: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label27'
        HyperlinkEnabled = False
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'FUNRAL:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4498
        mmLeft = 30692
        mmTop = 47625
        mmWidth = 34396
        BandType = 7
        LayerName = Foreground
      end
      object ppLabel28: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label28'
        HyperlinkEnabled = False
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'R$ 0,00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 4379
        mmLeft = 131498
        mmTop = 20638
        mmWidth = 34396
        BandType = 7
        LayerName = Foreground
      end
      object ppLabel29: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label29'
        HyperlinkEnabled = False
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'R$ 0,00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 4379
        mmLeft = 131498
        mmTop = 25929
        mmWidth = 34396
        BandType = 7
        LayerName = Foreground
      end
      object ppLabel30: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label30'
        HyperlinkEnabled = False
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'R$ 0,00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 4379
        mmLeft = 131498
        mmTop = 31221
        mmWidth = 34396
        BandType = 7
        LayerName = Foreground
      end
      object ppLabel31: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label31'
        HyperlinkEnabled = False
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'R$ 0,00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 4379
        mmLeft = 131498
        mmTop = 36513
        mmWidth = 34396
        BandType = 7
        LayerName = Foreground
      end
      object ppLabel32: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label32'
        HyperlinkEnabled = False
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'R$ 0,00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 4379
        mmLeft = 131498
        mmTop = 41804
        mmWidth = 34396
        BandType = 7
        LayerName = Foreground
      end
      object ppLabel33: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label33'
        HyperlinkEnabled = False
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'R$ 0,00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = []
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 4379
        mmLeft = 131498
        mmTop = 47625
        mmWidth = 34396
        BandType = 7
        LayerName = Foreground
      end
      object ppLabel34: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label34'
        HyperlinkEnabled = False
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'R$ 0,00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = [fsBold]
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 4379
        mmLeft = 131498
        mmTop = 56356
        mmWidth = 34396
        BandType = 7
        LayerName = Foreground
      end
      object ppLine3: TppLine
        DesignLayer = ppDesignLayer1
        UserName = 'Line3'
        Border.mmPadding = 0
        Weight = 0.750000000000000000
        mmHeight = 3969
        mmLeft = 30163
        mmTop = 53446
        mmWidth = 136790
        BandType = 7
        LayerName = Foreground
      end
      object ppLabel35: TppLabel
        DesignLayer = ppDesignLayer1
        UserName = 'Label35'
        HyperlinkEnabled = False
        AutoSize = False
        Border.mmPadding = 0
        Caption = 'TOTAL DESPESAS R$:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Segoe UI'
        Font.Size = 9
        Font.Style = [fsBold]
        FormFieldSettings.FormSubmitInfo.SubmitMethod = fstPost
        FormFieldSettings.FormFieldType = fftNone
        Transparent = True
        mmHeight = 4379
        mmLeft = 30692
        mmTop = 56356
        mmWidth = 34396
        BandType = 7
        LayerName = Foreground
      end
    end
    object ppDesignLayers1: TppDesignLayers
      object ppDesignLayer1: TppDesignLayer
        UserName = 'Foreground'
        LayerType = ltBanded
        Index = 0
      end
    end
    object ppParameterList1: TppParameterList
    end
  end
  object ppDBPipeline1: TppDBPipeline
    DataSource = DSConDBGrid
    UserName = 'DBPipeline1'
    Left = 286
    Top = 549
  end
  object ppDBPipeline2: TppDBPipeline
    DataSource = DM1.DSq17
    UserName = 'DBPipeline2'
    Left = 294
    Top = 493
  end
  object qryEstoque: TIBQuery
    Database = DM1.DATA2
    Transaction = DM1.TRANS2
    BufferChunks = 1000
    CachedUpdates = False
    ParamCheck = True
    PrecommittedReads = False
    Left = 21
    Top = 548
  end
  object DSqItevendas: TDataSource
    Left = 75
    Top = 412
  end
  object qryIteCompras: TIBQuery
    Database = DM1.DATA2
    Transaction = DM1.TRANS2
    BufferChunks = 1000
    CachedUpdates = False
    ParamCheck = True
    PrecommittedReads = False
    Left = 59
    Top = 476
  end
  object qryConsulta: TIBQuery
    Database = DM1.DATA2
    Transaction = DM1.TRANS2
    BufferChunks = 1000
    CachedUpdates = False
    ParamCheck = True
    PrecommittedReads = False
    Left = 443
    Top = 580
  end
  object qryConDBgrid: TIBQuery
    Database = DM1.DATA2
    Transaction = DM1.TRANS2
    BufferChunks = 1000
    CachedUpdates = False
    ParamCheck = True
    PrecommittedReads = False
    Left = 91
    Top = 532
  end
  object qryExecutar: TIBQuery
    Database = DM1.DATA2
    Transaction = DM1.TRANS2
    BufferChunks = 1000
    CachedUpdates = False
    ParamCheck = True
    PrecommittedReads = False
    Left = 19
    Top = 444
  end
  object DSConDBGrid: TDataSource
    DataSet = qryConDBgrid
    Left = 147
    Top = 508
  end
  object qryLog: TIBQuery
    Database = DM1.DATA2
    Transaction = DM1.TRANS2
    BufferChunks = 1000
    CachedUpdates = False
    ParamCheck = True
    SQL.Strings = (
      'select * from log;')
    PrecommittedReads = False
    Left = 24
    Top = 13
    object qryLogID: TIntegerField
      FieldName = 'ID'
      Origin = 'LOG.ID'
      Required = True
    end
    object qryLogTIPO: TIBStringField
      FieldName = 'TIPO'
      Origin = 'LOG.TIPO'
      Size = 150
    end
    object qryLogDATA: TDateField
      FieldName = 'DATA'
      Origin = 'LOG.DATA'
    end
    object qryLogHORA: TTimeField
      FieldName = 'HORA'
      Origin = 'LOG.HORA'
    end
    object qryLogOPERADOR: TIntegerField
      FieldName = 'OPERADOR'
      Origin = 'LOG.OPERADOR'
    end
    object qryLogCODPRO: TIntegerField
      FieldName = 'CODPRO'
      Origin = 'LOG.CODPRO'
    end
    object qryLogQTD: TIBBCDField
      FieldName = 'QTD'
      Origin = 'LOG.QTD'
      Precision = 18
      Size = 4
    end
  end
  object DSLog: TDataSource
    DataSet = qryLog
    Left = 56
    Top = 13
  end
  object qryConItens: TIBQuery
    Database = DM1.DATA2
    Transaction = DM1.TRANS2
    BufferChunks = 1000
    CachedUpdates = False
    ParamCheck = True
    PrecommittedReads = False
    Left = 195
    Top = 564
  end
  object qryConsulta01: TIBQuery
    Database = DM1.DATA2
    Transaction = DM1.TRANS2
    BufferChunks = 1000
    CachedUpdates = False
    ParamCheck = True
    PrecommittedReads = False
    Left = 115
    Top = 596
  end
  object dsQryConsulta: TDataSource
    DataSet = qryConsulta
    Left = 537
    Top = 592
  end
  object qryCompra_IMP: TIBQuery
    Database = DM1.DATA2
    Transaction = DM1.TRANS2
    BufferChunks = 1000
    CachedUpdates = False
    ParamCheck = True
    PrecommittedReads = False
    Left = 723
    Top = 4
  end
  object qryIteCompra_IMP: TIBQuery
    Database = DM1.DATA2
    Transaction = DM1.TRANS2
    BufferChunks = 1000
    CachedUpdates = False
    ParamCheck = True
    PrecommittedReads = False
    Left = 859
    Top = 65535
  end
  object qryForn_IMP: TIBQuery
    Database = DM1.DATA2
    Transaction = DM1.TRANS2
    BufferChunks = 1000
    CachedUpdates = False
    ParamCheck = True
    PrecommittedReads = False
    Left = 963
    Top = 7
  end
  object qryFat_IMP: TIBQuery
    Database = DM1.DATA2
    Transaction = DM1.TRANS2
    BufferChunks = 1000
    CachedUpdates = False
    ParamCheck = True
    PrecommittedReads = False
    Left = 1043
    Top = 7
  end
  object QryFornecedor: TIBQuery
    Database = DM1.DATA2
    Transaction = DM1.TRANS2
    BufferChunks = 1000
    CachedUpdates = False
    ParamCheck = True
    PrecommittedReads = False
    Left = 163
    Top = 4
  end
  object qryproduto: TIBQuery
    Database = DM1.DATA2
    Transaction = DM1.TRANS2
    BufferChunks = 1000
    CachedUpdates = False
    ParamCheck = True
    PrecommittedReads = False
    Left = 243
    Top = 4
  end
  object qryNota: TIBQuery
    Database = DM1.DATA2
    Transaction = DM1.TRANS2
    BufferChunks = 1000
    CachedUpdates = False
    ParamCheck = True
    PrecommittedReads = False
    Left = 323
    Top = 4
  end
  object qryExecutar_del: TIBQuery
    Database = DM1.DATA2
    Transaction = DM1.TRANS2
    BufferChunks = 1000
    CachedUpdates = False
    ParamCheck = True
    PrecommittedReads = False
    Left = 307
    Top = 436
  end
  object qryvalor: TIBQuery
    Database = DM1.DATA2
    Transaction = DM1.TRANS2
    BufferChunks = 1000
    CachedUpdates = False
    ParamCheck = True
    PrecommittedReads = False
    Left = 11
    Top = 364
  end
  object qryConIte: TIBQuery
    Database = DM1.DATA2
    Transaction = DM1.TRANS2
    BufferChunks = 1000
    CachedUpdates = False
    ParamCheck = True
    PrecommittedReads = False
    Left = 595
    Top = 540
  end
  object qryExec: TIBQuery
    Database = DM1.DATA2
    Transaction = DM1.TRANS2
    BufferChunks = 1000
    CachedUpdates = False
    ParamCheck = True
    PrecommittedReads = False
    Left = 819
    Top = 532
  end
  object dsQryConIte: TDataSource
    DataSet = qryConIte
    Left = 665
    Top = 536
  end
  object qrySinal: TIBQuery
    Database = DM1.DATA2
    Transaction = DM1.TRANS2
    BufferChunks = 1000
    CachedUpdates = False
    ParamCheck = True
    PrecommittedReads = False
    Left = 99
    Top = 332
  end
  object qryCodigo: TIBQuery
    Database = DM1.DATA2
    Transaction = DM1.TRANS2
    BufferChunks = 1000
    CachedUpdates = False
    ParamCheck = True
    PrecommittedReads = False
    Left = 195
    Top = 436
  end
  object qryBuscaQTD: TIBQuery
    Database = DM1.DATA2
    Transaction = DM1.TRANS2
    BufferChunks = 1000
    CachedUpdates = False
    ParamCheck = True
    PrecommittedReads = False
    Left = 1008
    Top = 392
  end
  object qryAltera: TIBQuery
    Database = DM1.DATA2
    Transaction = DM1.TRANS2
    BufferChunks = 1000
    CachedUpdates = False
    ParamCheck = True
    PrecommittedReads = False
    Left = 1008
    Top = 443
  end
  object qrySomaQtd: TIBQuery
    Database = DM1.DATA2
    Transaction = DM1.TRANS2
    BufferChunks = 1000
    CachedUpdates = False
    ParamCheck = True
    PrecommittedReads = False
    Left = 915
    Top = 556
  end
  object qryDefensivo: TIBQuery
    Database = DM1.DATA2
    Transaction = DM1.TRANS2
    BufferChunks = 1000
    CachedUpdates = False
    ParamCheck = True
    PrecommittedReads = False
    Left = 411
    Top = 468
  end
  object qryConDefensivo: TIBQuery
    Database = DM1.DATA2
    Transaction = DM1.TRANS2
    BufferChunks = 1000
    CachedUpdates = False
    ParamCheck = True
    PrecommittedReads = False
    Left = 499
    Top = 468
  end
end
