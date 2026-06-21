object frmIdioma: TfrmIdioma
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Lista de Idiomas cadastradoos'
  ClientHeight = 516
  ClientWidth = 695
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -16
  Font.Name = 'Segoe UI'
  Font.Style = []
  FormStyle = fsMDIChild
  Visible = True
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 21
  object JvGradientHeaderPanel1: TJvGradientHeaderPanel
    Left = 0
    Top = 0
    Width = 695
    Height = 30
    GradientStyle = grHorizontal
    LabelCaption = 'Lista de idiomas'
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
  object DBGrid1: TDBGrid
    Left = 0
    Top = 30
    Width = 695
    Height = 461
    Align = alClient
    DataSource = dmBase.DataSourceIdiomas
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -16
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'id'
        ReadOnly = True
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'idioma'
        Width = 237
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'data_cadastro'
        ReadOnly = True
        Title.Caption = 'Data de cadastro'
        Visible = True
      end>
  end
  object DBNavigator1: TDBNavigator
    Left = 0
    Top = 491
    Width = 695
    Height = 25
    DataSource = dmBase.DataSourceIdiomas
    Align = alBottom
    TabOrder = 2
    ExplicitLeft = 120
    ExplicitTop = 416
    ExplicitWidth = 240
  end
end
