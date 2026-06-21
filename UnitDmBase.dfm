object dmBase: TdmBase
  Height = 509
  Width = 807
  PixelsPerInch = 96
  object conexao: TFDConnection
    Params.Strings = (
      'Database=dbfilmes'
      'User_Name=root'
      'DriverID=MySQL')
    Connected = True
    LoginPrompt = False
    Left = 144
    Top = 80
  end
  object FDPhysMySQLDriverLink1: TFDPhysMySQLDriverLink
    VendorLib = 'C:\Filmes\bin\libmysql.dll'
    Left = 344
    Top = 96
  end
  object QFilmes: TFDQuery
    OnCalcFields = QFilmesCalcFields
    AggregatesActive = True
    Connection = conexao
    UpdateOptions.AutoIncFields = 'id'
    SQL.Strings = (
      
        'SELECT * FROM filmes WHERE titulo LIKE :titulo &FILTRO ORDER BY ' +
        'titulo')
    Left = 136
    Top = 184
    ParamData = <
      item
        Name = 'TITULO'
        ParamType = ptInput
        Value = Null
      end>
    MacroData = <
      item
        Value = Null
        Name = 'FILTRO'
        DataType = mdIdentifier
      end>
    object QFilmesid: TFDAutoIncField
      FieldName = 'id'
      Origin = 'id'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object QFilmestitulo: TStringField
      FieldName = 'titulo'
      Origin = 'titulo'
      Required = True
      Size = 200
    end
    object QFilmesid_genero: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'id_genero'
      Origin = 'id_genero'
    end
    object QFilmesdiretor: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'diretor'
      Origin = 'diretor'
      Size = 150
    end
    object QFilmesano_lancamento: TWordField
      AutoGenerateValue = arDefault
      FieldName = 'ano_lancamento'
      Origin = 'ano_lancamento'
    end
    object QFilmesduracao_minutos: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'duracao_minutos'
      Origin = 'duracao_minutos'
    end
    object QFilmesclassificacao_indicativa: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'classificacao_indicativa'
      Origin = 'classificacao_indicativa'
      Size = 10
    end
    object QFilmesid_idioma: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'id_idioma'
      Origin = 'id_idioma'
    end
    object QFilmessinopse: TMemoField
      AutoGenerateValue = arDefault
      FieldName = 'sinopse'
      Origin = 'sinopse'
      BlobType = ftMemo
    end
    object QFilmesdata_cadastro: TSQLTimeStampField
      AutoGenerateValue = arDefault
      FieldName = 'data_cadastro'
      Origin = 'data_cadastro'
    end
    object QFilmesdifAnos: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'difAnos'
      Calculated = True
    end
    object QFilmescampoAgregado: TAggregateField
      FieldName = 'campoAgregado'
      Active = True
      DisplayName = ''
      Expression = 'COUNT(ID)'
    end
  end
  object QAtores: TFDQuery
    IndexFieldNames = 'id_filme'
    MasterSource = DataSourceQFilmes
    MasterFields = 'id'
    DetailFields = 'id_filme'
    Connection = conexao
    UpdateOptions.AutoIncFields = 'id'
    SQL.Strings = (
      'select * from atores')
    Left = 264
    Top = 336
    object QAtoresid: TFDAutoIncField
      FieldName = 'id'
      ReadOnly = True
    end
    object QAtoresid_filme: TIntegerField
      FieldName = 'id_filme'
      Required = True
    end
    object QAtoresnome: TStringField
      FieldName = 'nome'
      Required = True
      Size = 150
    end
    object QAtoresdata_cadastro: TSQLTimeStampField
      FieldName = 'data_cadastro'
    end
  end
  object DataSourceQFilmes: TDataSource
    DataSet = QFilmes
    Left = 192
    Top = 264
  end
  object QGeneros: TFDQuery
    Active = True
    Connection = conexao
    SQL.Strings = (
      'select * from generos')
    Left = 312
    Top = 216
  end
  object QIdiomas: TFDQuery
    Active = True
    Connection = conexao
    UpdateOptions.AutoIncFields = 'id'
    SQL.Strings = (
      'select * from idiomas')
    Left = 376
    Top = 320
  end
  object DataSourceFilmes: TDataSource
    DataSet = QFilmes
    Left = 168
    Top = 320
  end
  object DataSourceIdiomas: TDataSource
    DataSet = QIdiomas
    Left = 376
    Top = 376
  end
end
