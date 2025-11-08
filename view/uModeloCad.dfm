object frmModeloCad: TfrmModeloCad
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'frmModeloCad'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 624
    Height = 399
    Align = alClient
    TabOrder = 0
    ExplicitWidth = 622
    ExplicitHeight = 391
  end
  object pnlBottom: TPanel
    Left = 0
    Top = 399
    Width = 624
    Height = 42
    Align = alBottom
    TabOrder = 1
    ExplicitTop = 391
    ExplicitWidth = 622
    object btnSalvar: TButton
      Left = 14
      Top = 6
      Width = 80
      Height = 25
      Caption = 'Salvar'
      TabOrder = 0
    end
    object btnCancelar: TButton
      Left = 100
      Top = 6
      Width = 80
      Height = 25
      Caption = 'Cancelar'
      ModalResult = 2
      TabOrder = 1
      OnClick = btnCancelarClick
    end
  end
end
