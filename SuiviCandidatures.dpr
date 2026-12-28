program SuiviCandidatures;

uses
  Vcl.Forms,
  Candidatures in '..\Embarcadero\Studio\Projects\Candidatures.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
