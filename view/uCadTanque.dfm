inherited frmCadTanque: TfrmCadTanque
  Caption = 'Cadastro Tanque'
  ClientHeight = 186
  ClientWidth = 457
  StyleElements = [seFont, seClient, seBorder]
  OnCreate = FormCreate
  ExplicitWidth = 473
  ExplicitHeight = 225
  TextHeight = 15
  inherited pnlTop: TPanel
    Width = 457
    Height = 144
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 457
    ExplicitHeight = 144
    object lblTipo: TLabel
      Left = 16
      Top = 16
      Width = 110
      Height = 15
      Caption = 'Tipo de Combust'#237'vel'
    end
    object lblCapacidade: TLabel
      Left = 64
      Top = 47
      Width = 62
      Height = 15
      Caption = 'Capacidade'
    end
    object Label1: TLabel
      Left = 324
      Top = 47
      Width = 26
      Height = 15
      Caption = 'litros'
    end
    object Label2: TLabel
      Left = 97
      Top = 112
      Width = 26
      Height = 15
      Caption = 'Valor'
    end
    object Label3: TLabel
      Left = 84
      Top = 80
      Width = 42
      Height = 15
      Caption = 'Estoque'
    end
    object edtTipoCombustivel: TEdit
      Left = 150
      Top = 12
      Width = 200
      Height = 23
      TabOrder = 0
    end
    object edtCapacidade: TSpinEdit
      Left = 150
      Top = 43
      Width = 168
      Height = 24
      MaxLength = 9999
      MaxValue = 9999
      MinValue = 1
      TabOrder = 1
      Value = 1
    end
    object edtValor: TEdit
      Left = 150
      Top = 108
      Width = 100
      Height = 23
      MaxLength = 9999
      TabOrder = 3
    end
    object edtEstoque: TEdit
      Left = 150
      Top = 76
      Width = 100
      Height = 23
      MaxLength = 9999
      TabOrder = 2
    end
  end
  inherited pnlBottom: TPanel
    Top = 144
    Width = 457
    StyleElements = [seFont, seClient, seBorder]
    ExplicitTop = 144
    ExplicitWidth = 457
    inherited btnSalvar: TButton
      OnClick = btnSalvarClick
    end
  end
end
