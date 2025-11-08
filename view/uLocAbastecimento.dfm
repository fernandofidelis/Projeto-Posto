object frmLocAbastecimento: TfrmLocAbastecimento
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Cadastro de Abastecimentos'
  ClientHeight = 423
  ClientWidth = 700
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  TextHeight = 15
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 700
    Height = 172
    Align = alTop
    TabOrder = 0
    DesignSize = (
      700
      172)
    object lblLitros: TLabel
      Left = 285
      Top = 66
      Width = 29
      Height = 15
      Caption = 'Litros'
    end
    object lblValorLitro: TLabel
      Left = 469
      Top = 66
      Width = 56
      Height = 15
      Caption = 'Valor/Litro'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI Semibold'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblImposto: TLabel
      Left = 237
      Top = 98
      Width = 78
      Height = 15
      Caption = 'Imposto (13%)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI Semibold'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblValorTotal: TLabel
      Left = 498
      Top = 98
      Width = 26
      Height = 15
      Caption = 'Total'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI Semibold'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblBomba: TLabel
      Left = 10
      Top = 11
      Width = 121
      Height = 15
      Caption = 'Selecione uma Bomba:'
    end
    object Label2: TLabel
      Left = 276
      Top = 34
      Width = 38
      Height = 15
      Caption = 'Bomba'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI Semibold'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object edtLitros: TEdit
      Left = 333
      Top = 62
      Width = 100
      Height = 23
      MaxLength = 999
      TabOrder = 0
      OnExit = edtLitrosExit
    end
    object edtValorLitro: TEdit
      Left = 541
      Top = 62
      Width = 100
      Height = 23
      TabStop = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI Semibold'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
      OnExit = edtValorLitroExit
    end
    object edtImposto: TEdit
      Left = 333
      Top = 94
      Width = 100
      Height = 23
      TabStop = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI Semibold'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
    end
    object edtValorTotal: TEdit
      Left = 541
      Top = 94
      Width = 100
      Height = 23
      TabStop = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI Semibold'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
    end
    object dbGridBombas: TDBCtrlGrid
      Left = 9
      Top = 27
      Width = 201
      Height = 134
      AllowDelete = False
      AllowInsert = False
      ColCount = 2
      DataSource = dsBombas
      PanelHeight = 67
      PanelWidth = 92
      TabOrder = 4
      RowCount = 2
      SelectedColor = clGradientActiveCaption
      OnClick = dbGridBombasClick
      object dbTxtNumero: TDBText
        Left = 54
        Top = 7
        Width = 32
        Height = 15
        DataField = 'NUMERO_BOMBA'
        DataSource = dsBombas
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object dbTxtTanque: TDBText
        Left = 0
        Top = 36
        Width = 92
        Height = 31
        Align = alBottom
        Alignment = taCenter
        DataField = 'TIPO_COMBUSTIVEL'
        DataSource = dsBombas
        WordWrap = True
        ExplicitTop = 30
        ExplicitWidth = 95
      end
      object Label1: TLabel
        Left = 7
        Top = 7
        Width = 42
        Height = 15
        Caption = 'Bomba:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object btnSalvar: TButton
      Left = 467
      Top = 134
      Width = 80
      Height = 25
      Anchors = [akTop]
      Caption = 'Salvar'
      TabOrder = 5
      OnClick = btnSalvarClick
    end
    object btnCancelar: TButton
      Left = 561
      Top = 134
      Width = 80
      Height = 25
      Caption = 'Cancelar'
      TabOrder = 6
      OnClick = btnCancelarClick
    end
    object edtBomba: TEdit
      Left = 333
      Top = 30
      Width = 308
      Height = 23
      TabStop = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI Semibold'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 7
      OnExit = edtLitrosExit
    end
  end
  object grdAbast: TDBGrid
    Left = 0
    Top = 172
    Width = 700
    Height = 191
    Align = alClient
    DataSource = dsAbastecimentos
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    OnDrawColumnCell = grdAbastDrawColumnCell
    Columns = <
      item
        Expanded = False
        FieldName = 'ID_ABASTECIMENTO'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DATA_HORA'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ID_BOMBA'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'QUANTIDADE_LITROS'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'VALOR_LITRO'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'IMPOSTO'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'VALOR_TOTAL'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'STATUS'
        Visible = True
      end>
  end
  object pnlBottom: TPanel
    Left = 0
    Top = 363
    Width = 700
    Height = 60
    Align = alBottom
    TabOrder = 2
    object btnNovo: TButton
      Left = 10
      Top = 15
      Width = 80
      Height = 25
      Caption = 'Novo'
      TabOrder = 0
      OnClick = btnNovoClick
    end
    object btnCancelarAbast: TButton
      Left = 98
      Top = 15
      Width = 80
      Height = 25
      Caption = 'Cancelar'
      TabOrder = 1
      OnClick = btnCancelarAbastClick
    end
  end
  object cdsAbastecimentos: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 200
    Top = 232
    object cdsAbastecimentosID_ABASTECIMENTO: TIntegerField
      DisplayLabel = 'Id.'
      FieldName = 'ID_ABASTECIMENTO'
    end
    object cdsAbastecimentosDATA_HORA: TDateTimeField
      DisplayLabel = 'Data e Hora'
      FieldName = 'DATA_HORA'
    end
    object cdsAbastecimentosID_BOMBA: TIntegerField
      DisplayLabel = 'Id. Bomba'
      FieldName = 'ID_BOMBA'
    end
    object cdsAbastecimentosNUMERO_BOMBA: TIntegerField
      FieldName = 'NUMERO_BOMBA'
    end
    object cdsAbastecimentosQUANTIDADE_LITROS: TFloatField
      DisplayLabel = 'Litros'
      FieldName = 'QUANTIDADE_LITROS'
    end
    object cdsAbastecimentosTIPO_COMBUSTIVEL: TStringField
      FieldName = 'TIPO_COMBUSTIVEL'
    end
    object cdsAbastecimentosVALOR_LITRO: TFloatField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'VALOR_LITRO'
    end
    object cdsAbastecimentosIMPOSTO: TFloatField
      DisplayLabel = 'Valor Imposto'
      FieldName = 'IMPOSTO'
    end
    object cdsAbastecimentosVALOR_TOTAL: TFloatField
      DisplayLabel = 'Valor Total'
      FieldName = 'VALOR_TOTAL'
    end
    object cdsAbastecimentosSTATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
    end
  end
  object dsAbastecimentos: TDataSource
    DataSet = cdsAbastecimentos
    OnDataChange = dsAbastecimentosDataChange
    Left = 328
    Top = 232
  end
  object cdsBombas: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 504
    Top = 224
    object cdsBombasID_BOMBA: TIntegerField
      FieldName = 'ID_BOMBA'
    end
    object cdsBombasNUMERO_BOMBA: TIntegerField
      FieldName = 'NUMERO_BOMBA'
    end
    object cdsBombasTIPO_COMBUSTIVEL: TStringField
      FieldName = 'TIPO_COMBUSTIVEL'
    end
    object cdsBombasVALOR: TFloatField
      FieldName = 'VALOR'
    end
  end
  object dsBombas: TDataSource
    DataSet = cdsBombas
    Left = 488
    Top = 280
  end
end
