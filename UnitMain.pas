unit UnitMain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Data.DB, Vcl.Grids,
  Vcl.DBGrids, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.WinXCtrls, Vcl.Buttons,
  Vcl.DBCtrls, JvExControls, JvGradientHeaderPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxDropDownEdit,
  cxCalendar, cxDBEdit, cxMemo, cxTextEdit, cxMaskEdit, cxSpinEdit,
  System.Actions, Vcl.ActnList, Vcl.ToolWin, System.ImageList, Vcl.ImgList,
  cxImageList;

type
  TfrmMain = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    Panel1: TPanel;
    DBGrid1: TDBGrid;
    SearchBox: TSearchBox;
    Label1: TLabel;
    check2000: TCheckBox;
    lblQuantidadeRetornada: TLabel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ActionList1: TActionList;
    acIdioma: TAction;
    cxImageList1: TcxImageList;
    procedure SearchBoxKeyPress(Sender: TObject; var Key: Char);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure acIdiomaExecute(Sender: TObject);
  private
    { Private declarations }
    procedure Pesquisar(texto:string);
  public
    { Public declarations }
  end;

var
  frmMain: TfrmMain;

implementation

{$R *.dfm}

uses UnitDmBase, UnitDetalheFilme, UnitFrmIdiomas;

procedure TfrmMain.acIdiomaExecute(Sender: TObject);
begin

 if not Assigned(frmIdioma) then
    frmIdioma := TfrmIdioma.Create(Application);

  frmIdioma.Show;
  frmIdioma.BringToFront;


end;

procedure TfrmMain.DBGrid1DblClick(Sender: TObject);
begin
 if not Assigned(FormDetalheFilme) then
    FormDetalheFilme := TFormDetalheFilme.Create(Application);

  FormDetalheFilme.Show;
  FormDetalheFilme.BringToFront;
end;

procedure TfrmMain.Pesquisar(texto: string);
begin
try
  dmBase.QAtores.Close;
  dmbase.qFilmes.Close;
  dmbase.qFilmes.ParamByName('titulo').AsString := '%' + texto + '%';
  // MACRO
  if check2000.Checked then
    dmbase.qFilmes.MacroByName('FILTRO').AsRaw := 'AND ano_lancamento < 2000'
  else
    dmbase.qFilmes.MacroByName('FILTRO').AsRaw := '';
 dmbase.qFilmes.Open;
 dmBase.QAtores.Open;
 lblQuantidadeRetornada.Caption:= 'Retorno:'+dmbase.QFilmes.FieldByName('campoAgregado').AsString;
finally
  if dmBase.qFilmes.IsEmpty then
  Application.MessageBox('Nenhum registro encontrato','Informação',MB_ICONINFORMATION);

end;

end;


procedure TfrmMain.SearchBoxKeyPress(Sender: TObject; var Key: Char);
begin
 if Key = #13 then
  begin
    if Trim(SearchBox.Text) = '' then
    begin
      ShowMessage('Informe um texto para pesquisa.');
      SearchBox.SetFocus;
      Exit;
    end;
    Pesquisar(Trim(SearchBox.Text));
    Key := #0;
  end;
end;

end.
