unit UnitDetalheFilme;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.DBCtrls, cxDropDownEdit, cxCalendar, cxDBEdit, cxMemo, cxTextEdit,
  cxMaskEdit, cxSpinEdit, JvExControls, JvGradientHeaderPanel, Vcl.StdCtrls,
  Vcl.ExtCtrls;

type
  TFormDetalheFilme = class(TForm)
    Panel2: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    DBText1: TDBText;
    Label13: TLabel;
    JvGradientHeaderPanel1: TJvGradientHeaderPanel;
    cxDBSpinEdit1: TcxDBSpinEdit;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBSpinEdit3: TcxDBSpinEdit;
    cxDBSpinEdit4: TcxDBSpinEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBMemo1: TcxDBMemo;
    cxDBDateEdit1: TcxDBDateEdit;
    DBLookupComboBox1: TDBLookupComboBox;
    DBLookupComboBox2: TDBLookupComboBox;
    DBNavigator1: TDBNavigator;
    DBGrid2: TDBGrid;
    DBNavigator2: TDBNavigator;
    DataSourceAtores: TDataSource;
    DataSourceGeneros: TDataSource;
    DataSourceIdiomas: TDataSource;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormDetalheFilme: TFormDetalheFilme;

implementation

{$R *.dfm}

uses UnitDmBase;

procedure TFormDetalheFilme.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
  FormDetalheFilme := nil;
end;

end.
