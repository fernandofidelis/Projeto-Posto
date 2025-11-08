inherited frmCadBomba: TfrmCadBomba
  Caption = 'frmCadBomba'
  ClientHeight = 145
  ClientWidth = 447
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 463
  ExplicitHeight = 184
  TextHeight = 15
  inherited pnlTop: TPanel
    Width = 447
    Height = 103
    StyleElements = [seFont, seClient, seBorder]
    ExplicitWidth = 447
    ExplicitHeight = 103
    object lblTanque: TLabel
      Left = 22
      Top = 45
      Width = 95
      Height = 15
      Caption = 'Tanque Vinculado'
    end
    object lblNumero: TLabel
      Left = 16
      Top = 12
      Width = 101
      Height = 15
      Caption = 'N'#250'mero da Bomba'
    end
    object edtNumero: TEdit
      Left = 150
      Top = 10
      Width = 100
      Height = 23
      TabOrder = 0
    end
    object cbTanque: TComboBox
      Left = 150
      Top = 43
      Width = 250
      Height = 23
      Style = csDropDownList
      TabOrder = 1
    end
  end
  inherited pnlBottom: TPanel
    Top = 103
    Width = 447
    StyleElements = [seFont, seClient, seBorder]
    ExplicitTop = 103
    ExplicitWidth = 447
    inherited btnSalvar: TButton
      OnClick = btnSalvarClick
    end
  end
end
