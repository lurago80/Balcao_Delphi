object FrmBalancaTeste: TFrmBalancaTeste
  Left = 0
  Top = 0
  Caption = 'Teste Balança Toledo (Serial)'
  ClientHeight = 620
  ClientWidth = 980
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Segoe UI'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 980
    Height = 97
    Align = alTop
    TabOrder = 0
    object lblPorta: TLabel
      Left = 12
      Top = 14
      Width = 31
      Height = 15
      Caption = 'Porta'
    end
    object lblBaud: TLabel
      Left = 112
      Top = 14
      Width = 30
      Height = 15
      Caption = 'Baud'
    end
    object lblDataBits: TLabel
      Left = 212
      Top = 14
      Width = 48
      Height = 15
      Caption = 'Data bits'
    end
    object lblParity: TLabel
      Left = 302
      Top = 14
      Width = 34
      Height = 15
      Caption = 'Parity'
    end
    object lblStopBits: TLabel
      Left = 392
      Top = 14
      Width = 46
      Height = 15
      Caption = 'Stop bits'
    end
    object lblPreset: TLabel
      Left = 150
      Top = 67
      Width = 36
      Height = 15
      Caption = 'Preset'
    end
    object cbPorta: TComboBox
      Left = 12
      Top = 34
      Width = 90
      Height = 21
      Style = csDropDownList
      TabOrder = 0
    end
    object cbBaud: TComboBox
      Left = 112
      Top = 34
      Width = 90
      Height = 21
      Style = csDropDownList
      TabOrder = 1
    end
    object cbDataBits: TComboBox
      Left = 212
      Top = 34
      Width = 80
      Height = 21
      Style = csDropDownList
      TabOrder = 2
    end
    object cbParity: TComboBox
      Left = 302
      Top = 34
      Width = 80
      Height = 21
      Style = csDropDownList
      TabOrder = 3
    end
    object cbStopBits: TComboBox
      Left = 392
      Top = 34
      Width = 80
      Height = 21
      Style = csDropDownList
      TabOrder = 4
    end
    object btnAtualizarPortas: TButton
      Left = 12
      Top = 62
      Width = 120
      Height = 25
      Caption = 'Atualizar COMs'
      TabOrder = 5
      OnClick = btnAtualizarPortasClick
    end
    object cbPreset: TComboBox
      Left = 192
      Top = 62
      Width = 280
      Height = 23
      Style = csDropDownList
      TabOrder = 8
    end
    object btnAplicarPreset: TButton
      Left = 478
      Top = 62
      Width = 90
      Height = 25
      Caption = 'Aplicar preset'
      TabOrder = 9
      OnClick = btnAplicarPresetClick
    end
    object btnConectar: TButton
      Left = 496
      Top = 34
      Width = 95
      Height = 25
      Caption = 'Conectar'
      TabOrder = 6
      OnClick = btnConectarClick
    end
    object btnDesconectar: TButton
      Left = 598
      Top = 34
      Width = 95
      Height = 25
      Caption = 'Desconectar'
      TabOrder = 7
      OnClick = btnDesconectarClick
    end
    object lblPesoAtual: TLabel
      Left = 716
      Top = 13
      Width = 61
      Height = 15
      Caption = 'Peso atual:'
    end
    object lblPesoValor: TLabel
      Left = 716
      Top = 34
      Width = 72
      Height = 37
      Caption = '---'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -27
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
    end
  end
  object pnlCommand: TPanel
    Left = 0
    Top = 97
    Width = 980
    Height = 86
    Align = alTop
    TabOrder = 1
    object lblComando: TLabel
      Left = 12
      Top = 19
      Width = 56
      Height = 15
      Caption = 'Comando'
    end
    object edtComando: TEdit
      Left = 74
      Top = 16
      Width = 221
      Height = 23
      TabOrder = 0
      Text = 'P'
    end
    object btnEnviar: TButton
      Left = 301
      Top = 15
      Width = 75
      Height = 25
      Caption = 'Enviar'
      TabOrder = 1
      OnClick = btnEnviarClick
    end
    object chkCR: TCheckBox
      Left = 390
      Top = 19
      Width = 49
      Height = 17
      Caption = 'CR'
      TabOrder = 2
    end
    object chkLF: TCheckBox
      Left = 446
      Top = 19
      Width = 49
      Height = 17
      Caption = 'LF'
      TabOrder = 3
    end
    object btnLerUmaVez: TButton
      Left = 517
      Top = 15
      Width = 100
      Height = 25
      Caption = 'Ler uma vez'
      TabOrder = 4
      OnClick = btnLerUmaVezClick
    end
    object btnLimparLog: TButton
      Left = 623
      Top = 15
      Width = 90
      Height = 25
      Caption = 'Limpar log'
      TabOrder = 5
      OnClick = btnLimparLogClick
    end
    object btnDiagnostico: TButton
      Left = 719
      Top = 15
      Width = 150
      Height = 25
      Caption = 'Diagnóstico automático'
      TabOrder = 6
      OnClick = btnDiagnosticoClick
    end
    object btnExportarLog: TButton
      Left = 875
      Top = 15
      Width = 94
      Height = 25
      Caption = 'Exportar log'
      TabOrder = 7
      OnClick = btnExportarLogClick
    end
    object btnCopiarLog: TButton
      Left = 875
      Top = 49
      Width = 94
      Height = 25
      Caption = 'Copiar log'
      TabOrder = 8
      OnClick = btnCopiarLogClick
    end
    object btnRelatorio: TButton
      Left = 12
      Top = 49
      Width = 140
      Height = 25
      Caption = 'Exportar relatório'
      TabOrder = 9
      OnClick = btnRelatorioClick
    end
    object btnTesteRapido: TButton
      Left = 158
      Top = 49
      Width = 170
      Height = 25
      Caption = 'Teste rápido + autosave'
      TabOrder = 10
      OnClick = btnTesteRapidoClick
    end
    object btnAbrirPasta: TButton
      Left = 334
      Top = 49
      Width = 170
      Height = 25
      Caption = 'Abrir pasta de autosave'
      TabOrder = 11
      OnClick = btnAbrirPastaClick
    end
  end
  object mmLog: TMemo
    Left = 0
    Top = 153
    Width = 980
    Height = 448
    Align = alClient
    ScrollBars = ssVertical
    TabOrder = 2
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 601
    Width = 980
    Height = 19
    Panels = <>
    SimplePanel = True
  end
  object TimerLeitura: TTimer
    Enabled = False
    Interval = 250
    OnTimer = TimerLeituraTimer
    Left = 24
    Top = 224
  end
  object SaveDialogLog: TSaveDialog
    Left = 88
    Top = 224
  end
end
