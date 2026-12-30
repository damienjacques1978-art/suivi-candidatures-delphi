unit Candidatures;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.Grids,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf,
  FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async,
  FireDAC.Phys, FireDAC.Phys.SQLite, FireDAC.Phys.SQLiteDef,
  FireDAC.Stan.ExprFuncs, FireDAC.VCLUI.Wait, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, FireDAC.Phys.SQLiteWrapper.Stat, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TForm1 = class(TForm)
    SgPostes: TStringGrid;
    TCompany: TEdit;
    TPoste: TEdit;
    DTDate: TDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Button1: TButton;
    Button2: TButton;
    cbStatus: TComboBox;
    Label4: TLabel;
    FDConnection1: TFDConnection;
    FDQuery1: TFDQuery;
    FDPhysSQLiteDriverLink1: TFDPhysSQLiteDriverLink;
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    procedure SauvegarderStringGrid(Grid:TStringGrid;const NomFichier : string);
    procedure ChargerStringGrid(Grid: TStringGrid; const NomFichier: string);
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);
var
  MaxLg : Integer;
begin
  Maxlg := SGPostes.RowCount;
  SGPostes.RowCount := maxLg+1;
  SGPostes.Cells[0,MaxLg] := TCompany.text;
  SGPostes.Cells[1,MaxLg] := TPoste.text;
  SGPostes.Cells[2,MaxLg] := DateToStr(DTDate.Date);
  SGPostes.Cells[3,MaxLg] := cbStatus.Text;
  SauvegarderStringGrid(SGPostes,'c:\Temp\Valeurs.csv');
end;

procedure TForm1.SauvegarderStringGrid(Grid: TStringGrid; const NomFichier: string);
var
  Lignes, Colonnes: TStringList;
  i, j: Integer;
begin
  Lignes := TStringList.Create;
  Colonnes := TStringList.Create;
  try
    // Définit le séparateur (point-virgule recommandé pour Excel en français)
    try
      if not FDConnection1.Connected then
        FDConnection1.Connected := True;
      FDConnection1.StartTransaction;

      FDQuery1.SQL.Text := 'INSERT INTO candidatures (entreprise,poste, date_envoi, statut) VALUES (:p1, :p2, :p3, :p4)';
      FDQuery1.ParamByName('p1').DataType := ftString;
      FDQuery1.ParamByName('p2').DataType := ftString;
      FDQuery1.ParamByName('p3').DataType := ftString;
      FDQuery1.ParamByName('p4').DataType := ftString;
      FDQuery1.Prepare;
      for i := 0 to Grid.RowCount - 1 do
      begin
        FDQuery1.ParamByName('p1').AsString := Grid.Cells[0, i];
        FDQuery1.ParamByName('p2').AsString := Grid.Cells[1, i];
        FDQuery1.ParamByName('p3').AsString := Grid.Cells[2, i];
        FDQuery1.ParamByName('p3').AsString := Grid.Cells[4, i];
        FDQuery1.ExecSQL;
      end;
      FDConnection1.Commit;
    except
      on E:Exception do
      begin
        FDConnection1.Rollback;
        ShowMessage('Erreur lors de la sauvegarde : ' + E.Message);
      end;
    end;
    Colonnes.Delimiter := ';';
    Colonnes.StrictDelimiter := True; // Évite de couper sur les espaces

    for i := 0 to Grid.RowCount - 1 do
    begin
      Colonnes.Clear;
      for j := 0 to Grid.ColCount - 1 do
        Colonnes.Add(Grid.Cells[j, i]);

      Lignes.Add(Colonnes.DelimitedText);
    end;

    // Sauvegarde en UTF-8 pour conserver les accents
    Lignes.SaveToFile(NomFichier, TEncoding.UTF8);
  finally
    Colonnes.Free;
    Lignes.Free;
  end;

end;
procedure TForm1.Button2Click(Sender: TObject);
var
 LigneSelectionnee,i : Integer;
begin
  LigneSelectionnee := sgPostes.Row;
  for i := LigneSelectionnee to sgPostes.RowCount - 2 do
    sgPostes.Rows[i].Assign(sgPostes.Rows[i + 1]);

  // Réduit le nombre total de lignes (ou vide la dernière s'il n'en reste qu'une)
  if sgPostes.RowCount > sgPostes.FixedRows + 1 then
    sgPostes.RowCount := sgPostes.RowCount - 1
  else
    sgPostes.Rows[LigneSelectionnee].Clear;
  sgPostes.RowCount := sgPostes.RowCount - 1;
  SauvegarderStringGrid(SGPostes,'c:\Temp\Valeurs.csv');
end;

procedure TForm1.ChargerStringGrid(Grid: TStringGrid; const NomFichier: string);
var
  Lignes, Colonnes: TStringList;
  i, j: Integer;
begin


  if not FileExists(NomFichier) then Exit;
  Lignes := TStringList.Create;
  Colonnes := TStringList.Create;
  try
    Colonnes.Delimiter := ';';
    Colonnes.StrictDelimiter := True;
    FDQuery1.SQL.Text := 'SELECT * FROM CANDIDATURES';
    FDQuery1.Open;
    i:=0;
   while not FDQuery1.EOF do
    begin
      Grid.rowcount := Grid.rowCount + 1;
      Grid.cells[0,i] := FDQuery1.FieldByName('entreprise' ).AsString;
      Grid.cells[1,i] := FDQuery1.FieldByName('poste' ).AsString;
      Grid.cells[2,i] := FDQuery1.FieldByName('date_envoi' ).AsString;
      Grid.cells[3,i] := FDQuery1.FieldByName('statut' ).AsString;
      i:=i+1;
      FDQuery1.Next;
    end;

  finally
    Colonnes.Free;
    Lignes.Free;
  end;
end;

procedure TForm1.FormShow(Sender: TObject);
begin
  FDConnection1.Connected := True;
  FDConnection1.ExecSQL(
  'CREATE TABLE IF NOT EXISTS candidatures (' +
  'id INTEGER PRIMARY KEY AUTOINCREMENT, ' +
  'entreprise TEXT, poste TEXT, date_envoi TEXT, statut TEXT)');
  ChargerStringGrid(SGPostes,'c:\Temp\Valeurs.csv');
  SGPostes.ColWidths[0] := 300;  // Entreprise
  SGPostes.ColWidths[1] := 320;  // Poste
  SGPostes.ColWidths[2] := 90;   // Date
  SGPostes.ColWidths[3] := 130; SGPostes.ColWidths[0] := 220;  // Entreprise
  TCompany.Text := '';
  TPoste.Text := '';
  DTDate.Date := now();
  cbStatus.SelText := '';
end;

end.
