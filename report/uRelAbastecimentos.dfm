object frmRelAbastecimento: TfrmRelAbastecimento
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Relat'#243'rio de Abastecimentos'
  ClientHeight = 123
  ClientWidth = 472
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
  object pnlFiltros: TPanel
    Left = 0
    Top = 0
    Width = 472
    Height = 63
    Align = alClient
    TabOrder = 0
    ExplicitWidth = 458
    ExplicitHeight = 64
    object lblDataIni: TLabel
      Left = 16
      Top = 20
      Width = 61
      Height = 15
      Caption = 'Data Inicial:'
    end
    object lblDataFim: TLabel
      Left = 240
      Top = 20
      Width = 55
      Height = 15
      Caption = 'Data Final:'
    end
    object dtInicio: TDateTimePicker
      Left = 100
      Top = 16
      Width = 120
      Height = 23
      Date = 45968.000000000000000000
      Time = 0.949046736110176400
      TabOrder = 0
    end
    object dtFim: TDateTimePicker
      Left = 320
      Top = 16
      Width = 120
      Height = 23
      Date = 45968.000000000000000000
      Time = 0.949046736110176400
      TabOrder = 1
    end
    object RLReport1: TRLReport
      Left = 112
      Top = 176
      Width = 794
      Height = 1123
      DataSource = dsRelatorio
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      Visible = False
      object RLBandHeader: TRLBand
        Left = 38
        Top = 38
        Width = 718
        Height = 73
        BandType = btHeader
        Borders.Sides = sdCustom
        Borders.DrawLeft = False
        Borders.DrawTop = False
        Borders.DrawRight = False
        Borders.DrawBottom = True
        object RLLabelTitulo: TRLLabel
          Left = 247
          Top = 10
          Width = 224
          Height = 19
          Alignment = taCenter
          Caption = 'Relat'#243'rio de Abastecimentos'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object RLSystemInfo1: TRLSystemInfo
          Left = 676
          Top = 10
          Width = 39
          Height = 16
          Alignment = taRightJustify
          Text = ''
        end
        object RLSystemInfo2: TRLSystemInfo
          Left = 628
          Top = 30
          Width = 87
          Height = 16
          Alignment = taRightJustify
          Info = itPageNumber
          Text = ''
        end
        object qrlPeriodo: TRLLabel
          Left = 328
          Top = 42
          Width = 62
          Height = 16
          Alignment = taCenter
        end
      end
      object RLBandFooter: TRLBand
        Left = 38
        Top = 225
        Width = 718
        Height = 30
        GreenBarColor = clWhite
        BandType = btSummary
        Borders.Sides = sdCustom
        Borders.DrawLeft = False
        Borders.DrawTop = False
        Borders.DrawRight = False
        Borders.DrawBottom = False
        Color = clWhite
        ParentColor = False
        Transparent = False
        object RLLabelTotal: TRLLabel
          Left = 484
          Top = 5
          Width = 99
          Height = 16
          Caption = 'Total do Geral:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = False
        end
        object RLDBResultTotal: TRLDBResult
          Left = 615
          Top = 5
          Width = 100
          Height = 15
          Alignment = taRightJustify
          AutoSize = False
          DataField = 'VALOR_TOTAL'
          DataSource = dsRelatorio
          DisplayMask = 'R$ ,0.00'
          Info = riSum
          Text = ''
          Transparent = False
        end
      end
      object RLBand1: TRLBand
        Left = 38
        Top = 111
        Width = 718
        Height = 22
        BandType = btColumnHeader
        Borders.Sides = sdCustom
        Borders.DrawLeft = False
        Borders.DrawTop = False
        Borders.DrawRight = False
        Borders.DrawBottom = True
        object RLLabel7: TRLLabel
          Left = 495
          Top = 1
          Width = 60
          Height = 16
          Alignment = taRightJustify
          AutoSize = False
          Caption = 'Valor'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object RLGroup1: TRLGroup
        Left = 38
        Top = 133
        Width = 718
        Height = 92
        DataFields = 'DATA'
        object RLBandDetail: TRLBand
          Left = 0
          Top = 44
          Width = 718
          Height = 21
          object RLDBTextTanque: TRLDBText
            Left = 203
            Top = 1
            Width = 60
            Height = 15
            DataField = 'TANQUE'
            DataSource = dsRelatorio
            Text = ''
          end
          object RLDBTextBomba: TRLDBText
            Left = 263
            Top = 1
            Width = 60
            Height = 15
            DataField = 'BOMBA'
            DataSource = dsRelatorio
            Text = ''
          end
          object RLDBTextValor: TRLDBText
            Left = 615
            Top = 1
            Width = 100
            Height = 15
            Alignment = taRightJustify
            AutoSize = False
            DataField = 'VALOR_TOTAL'
            DataSource = dsRelatorio
            DisplayMask = 'R$ ,0.00'
            Text = ''
          end
          object RLDBText1: TRLDBText
            Left = 151
            Top = 1
            Width = 60
            Height = 16
            AutoSize = False
            DataField = 'DATA_HORA'
            DataSource = dsRelatorio
            Text = ''
          end
          object RLDBText2: TRLDBText
            Left = 323
            Top = 1
            Width = 112
            Height = 16
            AutoSize = False
            DataField = 'COMBUSTIVEL'
            DataSource = dsRelatorio
            Text = ''
          end
          object RLDBText3: TRLDBText
            Left = 435
            Top = 1
            Width = 60
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            DataField = 'QTDE'
            DataSource = dsRelatorio
            DisplayMask = 'R$ ,0.00'#39
            Text = ''
          end
          object RLDBText4: TRLDBText
            Left = 495
            Top = 1
            Width = 60
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            DataField = 'VALOR'
            DataSource = dsRelatorio
            DisplayMask = 'R$ ,0.00'#39
            Text = ''
          end
          object RLDBText5: TRLDBText
            Left = 555
            Top = 1
            Width = 60
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            DataField = 'IMPOSTO'
            DataSource = dsRelatorio
            DisplayMask = 'R$ ,0.00'#39
            Text = ''
          end
        end
        object RLBand2: TRLBand
          Left = 0
          Top = 0
          Width = 718
          Height = 44
          BandType = btHeader
          Color = 16771801
          ParentColor = False
          Transparent = False
          object RLDBText6: TRLDBText
            Left = 46
            Top = 0
            Width = 38
            Height = 16
            DataField = 'DATA'
            DataSource = dsRelatorio
            Text = ''
            Transparent = False
          end
          object RLLabel9: TRLLabel
            Left = 3
            Top = 0
            Width = 37
            Height = 16
            Caption = 'Data:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
            Transparent = False
          end
          object RLLabel1: TRLLabel
            Left = 151
            Top = 23
            Width = 60
            Height = 16
            AutoSize = False
            Caption = 'Hora'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
            Transparent = False
          end
          object RLLabel2: TRLLabel
            Left = 211
            Top = 23
            Width = 60
            Height = 16
            AutoSize = False
            Caption = 'Tanque'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
            Transparent = False
          end
          object RLLabel3: TRLLabel
            Left = 271
            Top = 23
            Width = 60
            Height = 16
            AutoSize = False
            Caption = 'Bomba'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
            Transparent = False
          end
          object RLLabel5: TRLLabel
            Left = 331
            Top = 23
            Width = 112
            Height = 16
            AutoSize = False
            Caption = 'Combust'#237'vel'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
            Transparent = False
          end
          object RLLabel6: TRLLabel
            Left = 443
            Top = 23
            Width = 60
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Qtde.'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
            Transparent = False
          end
          object RLLabel8: TRLLabel
            Left = 563
            Top = 23
            Width = 60
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Impostos'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
            Transparent = False
          end
          object RLLabel4: TRLLabel
            Left = 618
            Top = 23
            Width = 100
            Height = 16
            Alignment = taRightJustify
            AutoSize = False
            Caption = 'Valor Total'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
            Transparent = False
          end
        end
        object RLBand3: TRLBand
          Left = 0
          Top = 65
          Width = 718
          Height = 22
          BandType = btColumnFooter
          Borders.Sides = sdCustom
          Borders.DrawLeft = False
          Borders.DrawTop = True
          Borders.DrawRight = False
          Borders.DrawBottom = True
          Color = 16771801
          ParentColor = False
          Transparent = False
          object RLLabel10: TRLLabel
            Left = 484
            Top = 1
            Width = 120
            Height = 15
            Caption = 'Total do Per'#237'odo:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -13
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
            Transparent = False
          end
          object RLDBResult1: TRLDBResult
            Left = 618
            Top = 1
            Width = 100
            Height = 15
            Alignment = taRightJustify
            AutoSize = False
            DataField = 'VALOR_TOTAL'
            DataSource = dsRelatorio
            DisplayMask = 'R$ ,0.00'
            Info = riSum
            Text = ''
            Transparent = False
          end
        end
      end
    end
  end
  object pnlBottom: TPanel
    Left = 0
    Top = 63
    Width = 472
    Height = 60
    Align = alBottom
    TabOrder = 1
    ExplicitTop = 64
    ExplicitWidth = 458
    object btnGerar: TButton
      Left = 240
      Top = 19
      Width = 100
      Height = 25
      Caption = 'Gerar relat'#243'rio'
      TabOrder = 0
      OnClick = btnGerarClick
    end
    object btnSair: TButton
      Left = 360
      Top = 19
      Width = 80
      Height = 25
      Caption = 'Sair'
      TabOrder = 1
      OnClick = btnSairClick
    end
  end
  object cdsRelatorio: TClientDataSet
    Aggregates = <>
    FieldDefs = <>
    IndexDefs = <
      item
        Name = 'cdsRelatorioIndex1'
        Fields = 'DATA'
      end>
    Params = <>
    StoreDefs = True
    Left = 80
    Top = 56
    object cdsRelatorioDATA: TDateField
      FieldName = 'DATA'
    end
    object cdsRelatorioDATA_HORA: TDateTimeField
      FieldName = 'DATA_HORA'
    end
    object cdsRelatorioTANQUE: TStringField
      FieldName = 'TANQUE'
    end
    object cdsRelatorioBOMBA: TStringField
      FieldName = 'BOMBA'
      Size = 10
    end
    object cdsRelatorioCOMBUSTIVEL: TStringField
      FieldName = 'COMBUSTIVEL'
    end
    object cdsRelatorioVALOR_TOTAL: TFloatField
      FieldName = 'VALOR_TOTAL'
    end
    object cdsRelatorioQTDE: TFloatField
      FieldName = 'QTDE'
    end
    object cdsRelatorioVALOR: TFloatField
      FieldName = 'VALOR'
    end
    object cdsRelatorioIMPOSTO: TFloatField
      FieldName = 'IMPOSTO'
    end
  end
  object dsRelatorio: TDataSource
    DataSet = cdsRelatorio
    Left = 8
    Top = 56
  end
end
