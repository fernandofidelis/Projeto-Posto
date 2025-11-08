object frmModeloLoc: TfrmModeloLoc
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'frmModeloLoc'
  ClientHeight = 411
  ClientWidth = 584
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  TextHeight = 15
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 584
    Height = 48
    Align = alTop
    TabOrder = 0
    object lblTipo: TLabel
      Left = 10
      Top = 16
      Width = 78
      Height = 15
      Caption = 'Pesquisa/Filtro'
    end
    object edtLocaliza: TEdit
      Left = 102
      Top = 12
      Width = 470
      Height = 23
      TabOrder = 0
      OnChange = edtLocalizaChange
    end
  end
  object grdDados: TDBGrid
    Left = 0
    Top = 48
    Width = 584
    Height = 321
    Align = alClient
    DataSource = dsDados
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    OnDblClick = btnAlterarClick
  end
  object pnlBottom: TPanel
    Left = 0
    Top = 369
    Width = 584
    Height = 42
    Align = alBottom
    TabOrder = 2
    DesignSize = (
      584
      42)
    object btnNovo: TButton
      Left = 12
      Top = 6
      Width = 80
      Height = 25
      Caption = 'Novo'
      TabOrder = 0
      OnClick = btnNovoClick
    end
    object btnAlterar: TButton
      Left = 98
      Top = 7
      Width = 80
      Height = 25
      Caption = 'Alterar'
      TabOrder = 1
      OnClick = btnAlterarClick
    end
    object btnExcluir: TButton
      Left = 188
      Top = 6
      Width = 80
      Height = 25
      Caption = 'Excluir'
      TabOrder = 2
    end
    object btnFechar: TButton
      Left = 492
      Top = 6
      Width = 80
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Fechar'
      ModalResult = 1
      TabOrder = 3
    end
  end
  object dsDados: TDataSource
    DataSet = cdsDados
    OnDataChange = dsDadosDataChange
    Left = 96
    Top = 144
  end
  object cdsDados: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 168
    Top = 144
  end
end
