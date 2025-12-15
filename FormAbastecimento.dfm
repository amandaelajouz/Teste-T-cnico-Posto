object FormAbastecimento: TFormAbastecimento
  Left = 0
  Top = 0
  Caption = 'Posto ABC - Abastecimento'
  ClientHeight = 441
  ClientWidth = 705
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
    Width = 705
    Height = 441
    Align = alClient
    TabOrder = 0
    object DBGrid1: TDBGrid
      Left = 1
      Top = 63
      Width = 703
      Height = 377
      Align = alBottom
      DataSource = dtsGrid
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = 'Segoe UI'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'ID'
          Width = 139
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DATA_ABASTECIMENTO'
          Title.Caption = 'Hora'
          Width = 133
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'BOMBA'
          Title.Caption = 'Bomba'
          Width = 117
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'QTD_LITROS'
          Title.Caption = 'Litros'
          Width = 105
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'VALOR_TOTAL'
          Title.Caption = 'Valor'
          Visible = True
        end>
    end
    object grpConfig: TGroupBox
      Left = 1
      Top = 1
      Width = 703
      Height = 56
      Align = alTop
      TabOrder = 1
      object lblBomba: TLabel
        Left = 11
        Top = 7
        Width = 41
        Height = 15
        Caption = 'Bomba:'
      end
      object lblLitros: TLabel
        Left = 190
        Top = 7
        Width = 32
        Height = 15
        Caption = 'Litros:'
      end
      object lblVlorTotal: TLabel
        Left = 302
        Top = 7
        Width = 81
        Height = 15
        Caption = 'Valor Total (R$):'
      end
      object lblImposto: TLabel
        Left = 438
        Top = 7
        Width = 77
        Height = 15
        Caption = 'Imposto (13%)'
      end
      object cbxBomba: TDBLookupComboBox
        Left = 11
        Top = 28
        Width = 145
        Height = 23
        KeyField = 'ID'
        ListField = 'DESCRICAO'
        ListSource = dtsBombas
        TabOrder = 0
      end
      object edtLitros: TEdit
        Left = 190
        Top = 28
        Width = 91
        Height = 23
        TabOrder = 1
        OnKeyPress = EditNumericoKeyPress
      end
      object edtVlorTotal: TEdit
        Left = 302
        Top = 28
        Width = 121
        Height = 23
        TabOrder = 2
        OnExit = edtVlorTotalExit
        OnKeyPress = EditNumericoKeyPress
      end
      object btnRegistrar: TButton
        Left = 544
        Top = 12
        Width = 145
        Height = 39
        Caption = 'Registrar Abastecimento'
        TabOrder = 3
        OnClick = btnRegistrarClick
      end
      object edtImposto: TEdit
        Left = 438
        Top = 28
        Width = 91
        Height = 23
        ReadOnly = True
        TabOrder = 4
      end
    end
  end
  object sqqGrid: TFDQuery
    Connection = dtmConexao.FDConnection1
    SQL.Strings = (
      'SELECT '
      '  A.ID,'
      '  A.DATA_ABASTECIMENTO,'
      '  B.DESCRICAO AS BOMBA, '
      '  A.QTD_LITROS,'
      '  A.VALOR_TOTAL,'
      '  A.VALOR_IMPOSTO'
      'FROM ABASTECIMENTO A'
      'INNER JOIN BOMBA B ON B.ID = A.ID_BOMBA'
      'ORDER BY A.ID DESC')
    Left = 400
    Top = 160
  end
  object dtsGrid: TDataSource
    DataSet = sqqGrid
    Left = 400
    Top = 224
  end
  object sqqBombas: TFDQuery
    Active = True
    Connection = dtmConexao.FDConnection1
    SQL.Strings = (
      'SELECT ID, DESCRICAO FROM BOMBA')
    Left = 480
    Top = 160
  end
  object dtsBombas: TDataSource
    DataSet = sqqBombas
    Left = 480
    Top = 240
  end
end
