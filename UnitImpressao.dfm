object FrUnitImpressao: TFrUnitImpressao
  Left = 0
  Top = 0
  Caption = 'FrUnitImpressao'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object RLReport1: TRLReport
    Left = -16
    Top = 8
    Width = 794
    Height = 1123
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = []
    object RLBand1: TRLBand
      Left = 38
      Top = 38
      Width = 718
      Height = 16
      BandType = btTitle
    end
    object edtTitulo: TRLLabel
      Left = 226
      Top = 39
      Width = 224
      Height = 16
      Caption = 'RELAT'#211'RIO DE ABASTECIMENTOS'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object sysInfo: TRLSystemInfo
      Left = 533
      Top = 38
      Width = 39
      Height = 16
      Text = ''
    end
    object RLBand2: TRLBand
      Left = 38
      Top = 54
      Width = 718
      Height = 16
      BandType = btColumnHeader
      object RLLabel2: TRLLabel
        Left = 3
        Top = 1
        Width = 31
        Height = 16
        Caption = 'Data'
      end
      object RLLabel3: TRLLabel
        Left = 192
        Top = 0
        Width = 45
        Height = 16
        Caption = 'Bomba'
      end
      object RLLabel4: TRLLabel
        Left = 344
        Top = 0
        Width = 43
        Height = 16
        Caption = 'Listros'
      end
      object RLLabel5: TRLLabel
        Left = 494
        Top = 0
        Width = 34
        Height = 16
        Caption = 'Valor'
      end
    end
    object RLBand3: TRLBand
      Left = 38
      Top = 70
      Width = 718
      Height = 16
      object edtBomba: TRLDBText
        Left = 179
        Top = -2
        Width = 63
        Height = 16
        Text = ''
      end
      object edtDate: TRLDBText
        Left = 3
        Top = -2
        Width = 49
        Height = 16
        Text = ''
      end
      object edtLitros: TRLDBText
        Left = 338
        Top = 1
        Width = 54
        Height = 16
        Text = ''
      end
      object edtValor: TRLDBText
        Left = 485
        Top = 0
        Width = 52
        Height = 16
        Text = ''
      end
    end
    object RLBand4: TRLBand
      Left = 38
      Top = 86
      Width = 718
      Height = 16
      BandType = btSummary
      object edtTotalGeral: TRLLabel
        Left = 0
        Top = 0
        Width = 99
        Height = 16
        Caption = 'TOTAL GERAL:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object RLDBResult1: TRLDBResult
        Left = 102
        Top = 0
        Width = 43
        Height = 16
        DisplayMask = 'R$ #,##0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Info = riSum
        ParentFont = False
        Text = ''
      end
    end
  end
end
