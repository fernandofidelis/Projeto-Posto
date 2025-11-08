inherited frmLocTanque: TfrmLocTanque
  Caption = 'Tanques'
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
        FieldName = 'ID_TANQUE'
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TIPO_COMBUSTIVEL'
        Width = 200
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CAPACIDADE_LITROS'
        Width = 110
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ESTOQUE'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'VALOR'
        Width = 90
        Visible = True
      end>
  end
  inherited pnlBottom: TPanel
    StyleElements = [seFont, seClient, seBorder]
    inherited btnExcluir: TButton
      OnClick = btnExcluirClick
    end
  end
  inherited cdsDados: TClientDataSet
    object cdsDadosID_TANQUE: TIntegerField
      DisplayLabel = 'Id. Tanque'
      FieldName = 'ID_TANQUE'
    end
    object cdsDadosTIPO_COMBUSTIVEL: TStringField
      DisplayLabel = 'Tipo de combust'#237'vel'
      FieldName = 'TIPO_COMBUSTIVEL'
    end
    object cdsDadosCAPACIDADE_LITROS: TFloatField
      DisplayLabel = 'Capacidade litros'
      FieldName = 'CAPACIDADE_LITROS'
    end
    object cdsDadosESTOQUE: TFloatField
      DisplayLabel = 'Estoque'
      FieldName = 'ESTOQUE'
    end
    object cdsDadosVALOR: TFloatField
      DisplayLabel = 'Valor'
      FieldName = 'VALOR'
      DisplayFormat = '0.000'
    end
  end
end
