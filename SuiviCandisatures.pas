unit SuiviCandisatures;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.Grids;

type
  TForm1 = class(TForm)
    Label1: TLabel;
    Button1: TButton;
    EdtCompagnie: TEdit;
    ListBox1: TListBox;
    Button2: TButton;
    EdtPoste: TEdit;
    Label2: TLabel;
    DTEnvoi: TDateTimePicker;
    Label3: TLabel;
    Label4: TLabel;
    cbStatus: TComboBox;
    Label5: TLabel;
    SgPostes: TStringGrid;
    procedure Button1Click(Sender: TObject);
    procedure BtnSupprimerClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure RemplirGrille();
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.BtnSupprimerClick(Sender: TObject);
begin
  ListBox1.Items.Delete(ListBox1.ItemIndex);
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
  if Trim(edtCompagnie.Text) <> '' then
  begin
    ListBox1.Items.Add(edtCompagnie.Text + ';' + edtPoste.Text + ';' + FormatDateTime('dd/mm/yyyy', dtEnvoi.Date)+ ';'+ cbStatus.Text);
    edtCompagnie.Clear;
    edtPoste.Clear;
    cbStatus.Clear;
    edtCompagnie.SetFocus;
  end;
  RemplirGrille;
end;

procedure TForm1.RemplirGrille;
var
 i : Integer;
 Morceaux : TStringList;
begin
    SgPostes.ColWidths[0] := 180;  // Entreprise
    SgPostes.ColWidths[1] := 260;  // Poste
    SgPostes.ColWidths[2] := 100;  // Date d'envoi
    SgPostes.ColWidths[3] := 110;
    SgPostes.Cells[0, 0] := 'Entreprise';
    SgPostes.Cells[1, 0] := 'Poste';
    SgPostes.Cells[2, 0] := 'Date d''envoi';
    SgPostes.Cells[3, 0] := 'Statut';
     Morceaux := TStringList.Create;
  try
    Morceaux.Delimiter := ';';
    Morceaux.StrictDelimiter := True;
    for I := 0 to ListBox1.Items.Count - 1 do
    begin
      Morceaux.DelimitedText := ListBox1.Items[I];
      if Morceaux.Count >= 4 then
      begin
        SgPostes.Cells[0, I + 1] := Morceaux[0];
        SgPostes.Cells[1, I + 1] := Morceaux[1];
        SgPostes.Cells[2, I + 1] := Morceaux[2];
        SgPostes.Cells[3, I + 1] := Morceaux[3];
      end;
    end;
  finally
    Morceaux.Free;
  end;


end;


procedure TForm1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
 ListBox1.Items.SaveToFile(ExtractFilePath(Application.ExeName) + 'candidatures.txt');
end;

procedure TForm1.FormShow(Sender: TObject);
begin

  ListBox1.Items.clear;
  edtCompagnie.Clear;
  edtPoste.Clear;
  cbStatus.Clear;
  edtCompagnie.SetFocus;
  if fileExists(ExtractFilePath(Application.ExeName) + 'candidatures.txt') then
    ListBox1.Items.LoadFromFile(ExtractFilePath(Application.ExeName) + 'candidatures.txt') ;
  RemplirGrille();
end;

end.
