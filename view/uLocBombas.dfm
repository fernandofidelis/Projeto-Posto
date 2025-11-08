inherited frmLocBombas: TfrmLocBombas
  Caption = 'Bombas'
  StyleElements = [seFont, seClient, seBorder]
  OnClose = FormClose
  TextHeight = 15
  inherited pnlTop: TPanel
    StyleElements = [seFont, seClient, seBorder]
    inherited lblTipo: TLabel
      StyleElements = [seFont, seClient, seBorder]
    end
    inherited edtLocaliza: TEdit
      StyleElements = [seFont, seClient, seBorder]
    end
  end
  inherited grdDados: TDBGrid
    Columns = <
      item
        Expanded = False
        FieldName = 'ID_BOMBA'
        Width = 135
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NUMERO_BOMBA'
        Width = 135
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ID_TANQUE'
        Width = 135
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TIPO_COMBUSTIVEL'
        Width = 135
        Visible = True
      end>
  end
  inherited pnlBottom: TPanel
    StyleElements = [seFont, seClient, seBorder]
    inherited btnAlterar: TButton
      Top = 6
      ExplicitTop = 6
    end
    inherited btnExcluir: TButton
      OnClick = btnExcluirClick
    end
  end
  inherited cdsDados: TClientDataSet
    object cdsDadosID_BOMBA: TIntegerField
      DisplayLabel = 'Id. Bomba'
      FieldName = 'ID_BOMBA'
    end
    object cdsDadosNUMERO_BOMBA: TIntegerField
      DisplayLabel = 'N'#186' Bomba'
      FieldName = 'NUMERO_BOMBA'
    end
    object cdsDadosID_TANQUE: TIntegerField
      DisplayLabel = 'Id. Tanque'
      FieldName = 'ID_TANQUE'
    end
    object cdsDadosTIPO_COMBUSTIVEL: TStringField
      DisplayLabel = 'Tipo Combust'#237'vel'
      FieldName = 'TIPO_COMBUSTIVEL'
    end
  end
end
