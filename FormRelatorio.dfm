object FrmRelatorio: TFrmRelatorio
  Left = 0
  Top = 0
  Caption = 'FrmRelatorio'
  ClientHeight = 141
  ClientWidth = 548
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnShow = FormShow
  TextHeight = 15
  object pnlGeral: TPanel
    Left = 0
    Top = 0
    Width = 548
    Height = 141
    Align = alClient
    TabOrder = 0
    object lblFiltros: TLabel
      Left = 25
      Top = 24
      Width = 173
      Height = 15
      Caption = 'Filtro Per'#237'odo de Abastecimento:'
    end
    object lblIntevalo: TLabel
      Left = 154
      Top = 47
      Width = 6
      Height = 15
      Caption = #224
    end
    object edtDataInicial: TDateTimePicker
      Left = 24
      Top = 45
      Width = 121
      Height = 23
      Date = 46006.000000000000000000
      Time = 0.687516261576092800
      TabOrder = 0
    end
    object edtDataFinal: TDateTimePicker
      Left = 166
      Top = 45
      Width = 121
      Height = 23
      Date = 46006.000000000000000000
      Time = 0.687985648146423000
      TabOrder = 1
    end
    object btnImprimir: TButton
      Left = 312
      Top = 43
      Width = 113
      Height = 25
      Caption = 'Imprimir'
      TabOrder = 2
      OnClick = btnImprimirClick
    end
  end
  object dtsRelatorio: TDataSource
    DataSet = qryRelatorio
    Left = 456
    Top = 48
  end
  object qryRelatorio: TFDQuery
    Connection = dtmConexao.FDConnection1
    Left = 384
    Top = 80
  end
end
