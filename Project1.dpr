program Project1;

uses
  Forms,
  LANDPAGE in 'LANDPAGE.pas' {FRMland},
  SIGNin in 'SIGNin.pas' {FRMsignin},
  LOgin in 'LOgin.pas' {Form1},
  DM_DMpas in 'DM_DMpas.pas' {DataModule1: TDataModule},
  HMpage in 'HMpage.pas' {FRMhmpg},
  Profile in 'Profile.pas' {FRMprofile},
  RECIPE in 'RECIPE.pas' {Form2},
  Cheesemac in 'Cheesemac.pas' {FRMcheesemac},
  Chcikenparm in 'Chcikenparm.pas' {FRMchickenparm},
  FRMexercise in 'FRMexercise.pas' {FRMexecrise},
  Kcalories in 'Kcalories.pas' {FRMcalories},
  Smoothie in 'Smoothie.pas' {FRMsmoothie},
  Porridge in 'Porridge.pas' {FRMbulkporridege},
  Aboutus in 'Aboutus.pas' {FRMaboutus};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFRMland, FRMland);
  Application.CreateForm(TFRMsignin, FRMsignin);
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TDataModule1, DataModule1);
  Application.CreateForm(TFRMhmpg, FRMhmpg);
  Application.CreateForm(TFRMprofile, FRMprofile);
  Application.CreateForm(TForm2, Form2);
  Application.CreateForm(TFRMcheesemac, FRMcheesemac);
  Application.CreateForm(TFRMchickenparm, FRMchickenparm);
  Application.CreateForm(TFRMexecrise, FRMexecrise);
  Application.CreateForm(TFRMcalories, FRMcalories);
  Application.CreateForm(TFRMsmoothie, FRMsmoothie);
  Application.CreateForm(TFRMbulkporridege, FRMbulkporridege);
  Application.CreateForm(TFRMaboutus, FRMaboutus);
  Application.Run;
end.
