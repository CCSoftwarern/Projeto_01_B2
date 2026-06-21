unit UnitDmBase;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MySQL,
  FireDAC.Phys.MySQLDef, FireDAC.VCLUI.Wait, Data.DB, FireDAC.Comp.Client,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt,
  FireDAC.Comp.DataSet,  System.DateUtils;

type
  TdmBase = class(TDataModule)
    conexao: TFDConnection;
    FDPhysMySQLDriverLink1: TFDPhysMySQLDriverLink;
    QFilmes: TFDQuery;
    QAtores: TFDQuery;
    DataSourceQFilmes: TDataSource;
    QFilmesid: TFDAutoIncField;
    QFilmestitulo: TStringField;
    QFilmesid_genero: TIntegerField;
    QFilmesdiretor: TStringField;
    QFilmesano_lancamento: TWordField;
    QFilmesduracao_minutos: TIntegerField;
    QFilmesclassificacao_indicativa: TStringField;
    QFilmesid_idioma: TIntegerField;
    QFilmessinopse: TMemoField;
    QFilmesdata_cadastro: TSQLTimeStampField;
    QGeneros: TFDQuery;
    QIdiomas: TFDQuery;
    QAtoresid: TFDAutoIncField;
    QAtoresid_filme: TIntegerField;
    QAtoresnome: TStringField;
    QAtoresdata_cadastro: TSQLTimeStampField;
    QFilmesdifAnos: TIntegerField;
    QFilmescampoAgregado: TAggregateField;
    DataSourceFilmes: TDataSource;
    DataSourceIdiomas: TDataSource;
    procedure QFilmesCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmBase: TdmBase;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UnitMain;

{$R *.dfm}

procedure TdmBase.QFilmesCalcFields(DataSet: TDataSet);
var
 Ano: Word;
 difAno:integer;
begin
 try

  Ano := YearOf(Date);

  difAno:= Ano - QFilmesano_lancamento.AsInteger;
  QFilmesdifAnos.Value:= difAno;

 except

 end;
end;

end.
