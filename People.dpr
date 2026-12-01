program People;

uses
  Vcl.Forms,
  FPeople in 'FPeople.pas' {Form2},
  DBModule in 'DBModule.pas' {dmPeople: TDataModule},
  uPeopleController in 'uPeopleController.pas',
  u_Source in 'u_Source.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TdmPeople, dmPeople);
  if not TdmPeople.isConnected then
    begin
      Application.Terminate;
      Exit;
    end;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm2, Form2);
  Application.Run;
end.
