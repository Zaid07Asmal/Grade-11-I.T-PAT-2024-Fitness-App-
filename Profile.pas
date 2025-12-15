unit Profile;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, pngimage, jpeg, ExtCtrls,Landpage, StdCtrls;

type
  TFRMprofile = class(TForm)
    IMGlogout: TImage;
    IMGback: TImage;
    IMGwwhiteback: TImage;
    IMGbars: TImage;
    IMGhomes: TImage;
    IMGfood: TImage;
    IMGcals: TImage;
    IMGexercises: TImage;
    IMGprofile: TImage;
    imgEDIT: TImage;
    CMBinfochange: TComboBox;
    procedure IMGlogoutClick(Sender: TObject);
    procedure IMGhomesClick(Sender: TObject);
    procedure IMGfoodClick(Sender: TObject);
    procedure IMGcalsClick(Sender: TObject);
    procedure IMGexercisesClick(Sender: TObject);
    procedure imgEDITClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure change;
    procedure CMBinfochangeChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  Iemailold,Iemailnew,Ipassold,Ipassnew:string;
  end;

var
  FRMprofile: TFRMprofile;

implementation
   uses recipe,HMpage,Kcalories,Frmexercise,DM_DMpas;
{$R *.dfm}

procedure TFRMprofile.change;
begin

if CMBinfochange.ItemIndex=0 then
begin
Iemailold:=inputbox('Enter old email','','old email');
with DM_dmpas.DataModule1 do
begin
  if ADOusers.Locate('Email',Iemailold,[]) then
  begin
    Iemailnew:=Inputbox('Enter new email','','new email');
    Adousers.Edit;
    Adousers['Email']:= Iemailnew;
  end;
end;
end;

if CMBinfochange.ItemIndex=1 then
begin
Ipassold:=inputbox('Enter old pawssword','','old password');
with DM_dmpas.DataModule1 do
begin
  if ADOusers.Locate('Password',Ipassold,[]) then
  begin
    Ipassnew:=Inputbox('Enter new password','','new password');
    Adousers.Edit;
    Adousers['Password']:= Ipassnew;
  end;
end;
end;



end;

procedure TFRMprofile.CMBinfochangeChange(Sender: TObject);
begin
Change;
end;

procedure TFRMprofile.FormActivate(Sender: TObject);
begin
CMBinfochange.Visible:=false;
end;

procedure TFRMprofile.IMGcalsClick(Sender: TObject);
begin
Kcalories.FRMcalories.Show;
self.Close;
end;

procedure TFRMprofile.imgEDITClick(Sender: TObject);
begin
CMBinfochange.Visible:=true;
end;

procedure TFRMprofile.IMGexercisesClick(Sender: TObject);
begin
self.Close;
FRMexercise.FRMexecrise.Show;
end;

procedure TFRMprofile.IMGfoodClick(Sender: TObject);
begin
self.Close;
recipe.Form2.Show;
end;

procedure TFRMprofile.IMGhomesClick(Sender: TObject);
begin
self.close;
HMpage.FRMhmpg.show;
end;

procedure TFRMprofile.IMGlogoutClick(Sender: TObject);
var Yes: Integer;
begin
self.Close;
  Landpage.FRMland.Show;
  showmessage('YOU HAVE SIGNED OUT');
end;

end.
