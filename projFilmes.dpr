program projFilmes;

uses
  Vcl.Forms,
  UnitMain in 'UnitMain.pas' {frmMain},
  UnitDmBase in 'UnitDmBase.pas' {dmBase: TDataModule},
  UnitDetalheFilme in 'UnitDetalheFilme.pas' {FormDetalheFilme},
  UnitFrmIdiomas in 'UnitFrmIdiomas.pas' {frmIdioma};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmMain, frmMain);
  Application.CreateForm(TdmBase, dmBase);
  Application.Run;
end.
