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
    procedure SauvegarderStringGrid(Grid:TStringGrid);
    procedure ChargerStringGrid(Grid: TStringGrid);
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
  FDQuery1.SQL.Text := 'INSERT INTO candidatures (entreprise,poste, date_envoi, statut) VALUES (:p1, :p2, :p3, :p4)';
  FDQuery1.ParamByName('p1').DataType := ftString;
  FDQuery1.ParamByName('p1').DataType := ftString;
  FDQuery1.ParamByName('p2').DataType := ftString;
  FDQuery1.ParamByName('p3').DataType := ftString;
  FDQuery1.ParamByName('p4').DataType := ftString;
  FDQuery1.ParamByName('p1').AsString := TCompany.text;
  FDQuery1.ParamByName('p2').AsString := TPoste.text;
  FDQuery1.ParamByName('p3').AsString := DateToStr(DTDate.Date);
  FDQuery1.ParamByName('p4').AsString := cbStatus.Text;
  FDQuery1.ExecSQL;
  ChargerStringGrid(SGPostes);
end;

procedure TForm1.SauvegarderStringGrid(Grid: TStringGrid);
var
  Lignes, Colonnes: TStringList;
  i, j: Integer;
begin
  Lignes := TStringList.Create;
  Colonnes := TStringList.Create;
  try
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
      for i := 1 to Grid.RowCount - 1 do
      begin
        FDQuery1.ParamByName('p1').AsString := Grid.Cells[0, i];
        FDQuery1.ParamByName('p2').AsString := Grid.Cells[1, i];
        FDQuery1.ParamByName('p3').AsString := Grid.Cells[2, i];
        FDQuery1.ParamByName('p4').AsString := Grid.Cells[4, i];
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
  FDQuery1.SQL.Text := 'delete from candidatures where entreprise = :p1 and poste = :p2';
  FDQuery1.ParamByName('p1').DataType := ftString;
  FDQuery1.ParamByName('p2').DataType := ftString;
  FDQuery1.ParamByName('p1').AsString := sgPostes.Cells[0, LigneSelectionnee];
  FDQuery1.ParamByName('p2').AsString := sgPostes.Cells[1, LigneSelectionnee];
  FDQuery1.ExecSQL;
  ChargerStringGrid(SGPostes);
end;

procedure TForm1.ChargerStringGrid(Grid: TStringGrid);
var
  Lignes, Colonnes: TStringList;
  i, j: Integer;
begin

  Lignes := TStringList.Create;
  Colonnes := TStringList.Create;
  try
    Colonnes.Delimiter := ';';
    Colonnes.StrictDelimiter := True;
    FDQuery1.close;
    FDQuery1.SQL.Text := 'SELECT * FROM CANDIDATURES';
    FDQuery1.Open;
    i:=1;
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
   FDQuery1.close;
  end;
end;

procedure TForm1.FormShow(Sender: TObject);
begin
  FDConnection1.Connected := True;
  FDConnection1.ExecSQL(
  'CREATE TABLE IF NOT EXISTS candidatures (' +
  'id INTEGER PRIMARY KEY AUTOINCREMENT, ' +
  'entreprise TEXT, poste TEXT, date_envoi TEXT, statut TEXT)');
  ChargerStringGrid(SGPostes);
  SGPostes.cells[0,0] := 'Entreprise';
  SGPOstes.cells[1,0] := 'Poste';
  SGPOstes.cells[2,0] := 'Date';
  SGPostes.Cells[3,0] := 'Statut';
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
