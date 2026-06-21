unit UnitFrmIdiomas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.ExtCtrls, Vcl.DBCtrls,
  Vcl.Grids, Vcl.DBGrids, JvExControls, JvGradientHeaderPanel;

type
  TfrmIdioma = class(TForm)
    JvGradientHeaderPanel1: TJvGradientHeaderPanel;
    DBGrid1: TDBGrid;
    DBNavigator1: TDBNavigator;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmIdioma: TfrmIdioma;

implementation

{$R *.dfm}

uses UnitDmBase;

procedure TfrmIdioma.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  frmIdioma := nil;
end;

end.
