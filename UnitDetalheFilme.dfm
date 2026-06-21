object FormDetalheFilme: TFormDetalheFilme
  Left = 0
  Top = 0
  BorderStyle = bsSizeToolWin
  Caption = 'Detalhe Filme'
  ClientHeight = 673
  ClientWidth = 683
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'Segoe UI'
  Font.Style = []
  FormStyle = fsMDIChild
  Position = poOwnerFormCenter
  Visible = True
  WindowState = wsMaximized
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 21
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 683
    Height = 673
    Align = alClient
    BevelOuter = bvNone
    Caption = 'Panel2'
    ShowCaption = False
    TabOrder = 0
    ExplicitLeft = 361
    ExplicitWidth = 677
    ExplicitHeight = 696
    object Label2: TLabel
      Left = 27
      Top = 55
      Width = 13
      Height = 21
      Caption = 'id'
      FocusControl = cxDBSpinEdit1
    end
    object Label3: TLabel
      Left = 154
      Top = 55
      Width = 39
      Height = 21
      Caption = 'T'#237'tulo'
      FocusControl = cxDBTextEdit1
    end
    object Label4: TLabel
      Left = 27
      Top = 120
      Width = 51
      Height = 21
      Caption = 'G'#234'nero'
    end
    object Label5: TLabel
      Left = 214
      Top = 120
      Width = 49
      Height = 21
      Caption = 'Diretor'
      FocusControl = cxDBTextEdit2
    end
    object Label6: TLabel
      Left = 27
      Top = 192
      Width = 28
      Height = 21
      Caption = 'Ano'
      FocusControl = cxDBSpinEdit3
    end
    object Label7: TLabel
      Left = 379
      Top = 192
      Width = 58
      Height = 21
      Caption = 'Dura'#231#227'o'
      FocusControl = cxDBSpinEdit4
    end
    object Label8: TLabel
      Left = 528
      Top = 192
      Width = 106
      Height = 21
      Caption = 'Class Indicativa'
      FocusControl = cxDBTextEdit3
    end
    object Label9: TLabel
      Left = 34
      Top = 252
      Width = 68
      Height = 21
      Caption = 'id_idioma'
    end
    object Label10: TLabel
      Left = 27
      Top = 337
      Width = 53
      Height = 21
      Caption = 'sinopse'
      FocusControl = cxDBMemo1
    end
    object Label11: TLabel
      Left = 235
      Top = 251
      Width = 119
      Height = 21
      Caption = 'Data de cadastro:'
      FocusControl = cxDBDateEdit1
    end
    object Label12: TLabel
      Left = 331
      Top = 337
      Width = 48
      Height = 21
      Caption = 'Atores:'
      FocusControl = cxDBMemo1
    end
    object DBText1: TDBText
      Left = 155
      Top = 220
      Width = 65
      Height = 17
      DataField = 'difAnos'
      DataSource = dmBase.DataSourceFilmes
    end
    object Label13: TLabel
      Left = 181
      Top = 219
      Width = 36
      Height = 21
      Caption = 'anos.'
    end
    object JvGradientHeaderPanel1: TJvGradientHeaderPanel
      Left = 0
      Top = 0
      Width = 683
      Height = 30
      GradientStyle = grHorizontal
      LabelCaption = 'Detalhes do filme'
      LabelFont.Charset = DEFAULT_CHARSET
      LabelFont.Color = clWhite
      LabelFont.Height = -12
      LabelFont.Name = 'Segoe UI'
      LabelFont.Style = []
      LabelAlignment = taLeftJustify
      Align = alTop
      TabOrder = 0
      ExplicitWidth = 677
    end
    object cxDBSpinEdit1: TcxDBSpinEdit
      Left = 27
      Top = 79
      DataBinding.DataField = 'id'
      DataBinding.DataSource = dmBase.DataSourceFilmes
      Enabled = False
      TabOrder = 1
      Width = 121
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 154
      Top = 79
      DataBinding.DataField = 'titulo'
      DataBinding.DataSource = dmBase.DataSourceFilmes
      TabOrder = 2
      Width = 487
    end
    object cxDBTextEdit2: TcxDBTextEdit
      Left = 214
      Top = 144
      DataBinding.DataField = 'diretor'
      DataBinding.DataSource = dmBase.DataSourceFilmes
      TabOrder = 3
      Width = 427
    end
    object cxDBSpinEdit3: TcxDBSpinEdit
      Left = 27
      Top = 216
      DataBinding.DataField = 'ano_lancamento'
      DataBinding.DataSource = dmBase.DataSourceFilmes
      TabOrder = 4
      Width = 121
    end
    object cxDBSpinEdit4: TcxDBSpinEdit
      Left = 379
      Top = 216
      DataBinding.DataField = 'duracao_minutos'
      DataBinding.DataSource = dmBase.DataSourceFilmes
      TabOrder = 5
      Width = 121
    end
    object cxDBTextEdit3: TcxDBTextEdit
      Left = 520
      Top = 213
      DataBinding.DataField = 'classificacao_indicativa'
      DataBinding.DataSource = dmBase.DataSourceFilmes
      TabOrder = 6
      Width = 121
    end
    object cxDBMemo1: TcxDBMemo
      Left = 27
      Top = 361
      DataBinding.DataField = 'sinopse'
      DataBinding.DataSource = dmBase.DataSourceFilmes
      Style.Color = clInfoBk
      TabOrder = 7
      Height = 208
      Width = 286
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 235
      Top = 276
      DataBinding.DataField = 'data_cadastro'
      DataBinding.DataSource = dmBase.DataSourceFilmes
      Enabled = False
      TabOrder = 8
      Width = 246
    end
    object DBLookupComboBox1: TDBLookupComboBox
      Left = 27
      Top = 144
      Width = 181
      Height = 29
      DataField = 'id_genero'
      DataSource = dmBase.DataSourceFilmes
      KeyField = 'id'
      ListField = 'genero'
      ListSource = DataSourceGeneros
      TabOrder = 9
    end
    object DBLookupComboBox2: TDBLookupComboBox
      Left = 28
      Top = 276
      Width = 201
      Height = 29
      DataField = 'id_idioma'
      DataSource = dmBase.DataSourceFilmes
      KeyField = 'id'
      ListField = 'idioma'
      ListSource = DataSourceIdiomas
      TabOrder = 10
    end
    object DBNavigator1: TDBNavigator
      AlignWithMargins = True
      Left = 3
      Top = 609
      Width = 677
      Height = 61
      DataSource = dmBase.DataSourceFilmes
      Align = alBottom
      TabOrder = 11
      ExplicitTop = 632
      ExplicitWidth = 671
    end
    object DBGrid2: TDBGrid
      Left = 328
      Top = 361
      Width = 320
      Height = 176
      DataSource = DataSourceAtores
      TabOrder = 12
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -16
      TitleFont.Name = 'Segoe UI'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'nome'
          Width = 260
          Visible = True
        end>
    end
    object DBNavigator2: TDBNavigator
      Left = 328
      Top = 543
      Width = 320
      Height = 25
      DataSource = DataSourceAtores
      TabOrder = 13
    end
  end
  object DataSourceAtores: TDataSource
    DataSet = dmBase.QAtores
    Left = 808
    Top = 288
  end
  object DataSourceGeneros: TDataSource
    DataSet = dmBase.QGeneros
    Left = 348
    Top = 328
  end
  object DataSourceIdiomas: TDataSource
    DataSet = dmBase.QIdiomas
    Left = 764
    Top = 392
  end
end
