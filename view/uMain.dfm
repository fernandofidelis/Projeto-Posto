object frmMain: TfrmMain
  Left = 0
  Top = 0
  Caption = 'Fortes - Posto'
  ClientHeight = 659
  ClientWidth = 934
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  Position = poScreenCenter
  WindowState = wsMaximized
  DesignSize = (
    934
    659)
  TextHeight = 15
  object GroupBox1: TGroupBox
    Left = 587
    Top = 8
    Width = 339
    Height = 303
    Anchors = [akTop, akRight]
    Caption = 'Estoque atual dos tanques'
    TabOrder = 0
    object dbGridBombas: TDBCtrlGrid
      Left = 2
      Top = 17
      Width = 335
      Height = 284
      Align = alClient
      AllowDelete = False
      AllowInsert = False
      ColCount = 2
      DataSource = dsEstoque
      PanelHeight = 142
      PanelWidth = 159
      TabOrder = 0
      RowCount = 2
      object Label1: TLabel
        Left = 40
        Top = 16
        Width = 43
        Height = 15
        Alignment = taRightJustify
        Caption = 'Tanque:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object DBText1: TDBText
        Left = 88
        Top = 16
        Width = 65
        Height = 17
        DataField = 'ID_TANQUE'
        DataSource = dsEstoque
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label2: TLabel
        Left = 18
        Top = 63
        Width = 65
        Height = 15
        Alignment = taRightJustify
        Caption = 'Capacidade:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object DBText2: TDBText
        Left = 88
        Top = 64
        Width = 65
        Height = 17
        DataField = 'CAPACIDADE_LITROS'
        DataSource = dsEstoque
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label3: TLabel
        Left = 36
        Top = 88
        Width = 47
        Height = 15
        Alignment = taRightJustify
        Caption = 'Estoque:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object DBText3: TDBText
        Left = 88
        Top = 88
        Width = 65
        Height = 17
        DataField = 'ESTOQUE_LITROS'
        DataSource = dsEstoque
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label4: TLabel
        Left = 14
        Top = 39
        Width = 69
        Height = 15
        Alignment = taRightJustify
        Caption = 'Combust'#237'vel'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object DBText4: TDBText
        Left = 88
        Top = 40
        Width = 65
        Height = 17
        DataField = 'TIPO_COMBUSTIVEL'
        DataSource = dsEstoque
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label5: TLabel
        Left = 11
        Top = 112
        Width = 72
        Height = 15
        Alignment = taRightJustify
        Caption = '% dispon'#237'vel:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object DBText5: TDBText
        Left = 88
        Top = 112
        Width = 65
        Height = 17
        DataField = 'DISPONIVEL'
        DataSource = dsEstoque
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
  end
  object MainMenu1: TMainMenu
    Left = 232
    Top = 48
    object mnCadastro: TMenuItem
      Caption = 'Cadastro'
      object Cadastro2: TMenuItem
        Tag = 1
        Caption = 'Tanque'
        OnClick = Cadastro2Click
      end
      object Bombas1: TMenuItem
        Tag = 2
        Caption = 'Bombas'
        OnClick = Cadastro2Click
      end
    end
    object Movimentao1: TMenuItem
      Caption = 'Movimenta'#231#227'o'
      object Movimentao2: TMenuItem
        Tag = 3
        Caption = 'Abasctecimento'
        OnClick = Cadastro2Click
      end
    end
    object Relatrios1: TMenuItem
      Caption = 'Relat'#243'rios'
      object Relatrios2: TMenuItem
        Tag = 4
        Caption = 'Abastecimentos'
        OnClick = Cadastro2Click
      end
    end
  end
  object dsEstoque: TDataSource
    DataSet = cdsEstoque
    Left = 664
    Top = 296
  end
  object cdsEstoque: TClientDataSet
    Aggregates = <>
    Params = <>
    OnCalcFields = cdsEstoqueCalcFields
    Left = 728
    Top = 296
    object cdsEstoqueID_TANQUE: TIntegerField
      FieldName = 'ID_TANQUE'
    end
    object cdsEstoqueTIPO_COMBUSTIVEL: TStringField
      FieldName = 'TIPO_COMBUSTIVEL'
    end
    object cdsEstoqueCAPACIDADE_LITROS: TFloatField
      FieldName = 'CAPACIDADE_LITROS'
      DisplayFormat = '#,##0.000'
    end
    object cdsEstoqueESTOQUE_LITROS: TFloatField
      FieldName = 'ESTOQUE_LITROS'
      DisplayFormat = '#,##0.000'
    end
    object cdsEstoqueDISPONIVEL: TFloatField
      FieldKind = fkCalculated
      FieldName = 'DISPONIVEL'
      DisplayFormat = '#,##0.00'
      Calculated = True
    end
  end
  object tmEstoque: TTimer
    Interval = 500
    OnTimer = tmEstoqueTimer
    Left = 520
    Top = 32
  end
  object tmCorEstoque: TTimer
    Enabled = False
    Interval = 5000
    OnTimer = tmCorEstoqueTimer
    Left = 520
    Top = 88
  end
end
