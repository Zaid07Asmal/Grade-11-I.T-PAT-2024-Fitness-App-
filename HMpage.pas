unit HMpage;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, pngimage, jpeg, ExtCtrls, StdCtrls;

type
  TFRMhmpg = class(TForm)
    IMGbackgrnd: TImage;
    DashBoard: TImage;
    IMGbar: TImage;
    IMGhome: TImage;
    IMGcalorie: TImage;
    IMGfood: TImage;
    IMGexercise: TImage;
    IMGprofile: TImage;
    LBLgoal: TLabel;
    LBLnet: TLabel;
    LBLexecrise: TLabel;
    LBLcalories: TLabel;
    LBLhi: TLabel;
    LBLnetamnt: TLabel;
    LBLglamount: TLabel;
    LBLFamnt: TLabel;
    LBLeamnt: TLabel;
    IMGcircles: TImage;
    procedure IMGprofileClick(Sender: TObject);
    procedure IMGfoodClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure IMGexerciseClick(Sender: TObject);
    procedure IMGcalorieClick(Sender: TObject);
    procedure Imageandnet;
  private
    { Private declarations }
  public
    { Public declarations }
  var Rgoal,Rnet: Real;
  end;

var
  FRMhmpg: TFRMhmpg;

implementation
  uses RECIPE, Profile,signin,DM_DMpas, FRMexercise,Kcalories;
{$R *.dfm}

procedure TFRMhmpg.FormActivate(Sender: TObject);
begin
Imageandnet;
end;

procedure TFRMhmpg.Imageandnet;
begin
LBLhi.Caption:=('Hello, '+Signin.FRMsignin.Iname);

with Dm_DMpas.DataModule1 do
if (ADOusers.Locate('Name',Signin.FRMsignin.Iname,[])) then
begin
  if ADOusers['Cut/Bulk'] = 'Cut' then
  begin
   Rgoal:= 1900;
  end
  else
  begin
    Rgoal:= 2800;
  end;
end;
Rnet:= Rgoal+(FRMexercise.FRMexecrise.Rexercise)-(Kcalories.FRMcalories.RCALS);
LBLglamount.Caption:=Floattostr(Rgoal);
LBLeamnt.Caption:= FloatToStr(FRMexercise.FRMexecrise.Rexercise);

LBLnetamnt.Caption:= FloatToStr(Rnet);
LBLfamnt.Caption:=FloatTostr(Kcalories.FRMcalories.RCALS);

if (Rnet>Rgoal)or (Rnet=Rgoal) then
begin
  IMGcircles.Picture.LoadFromFile('D:\Postman pat\PAT media\5.png');
end;

if (Rnet<(Rgoal/50))or (Rnet=(Rgoal/50)) then
begin
  IMGcircles.Picture.LoadFromFile('D:\Postman pat\PAT media\2.png');
end;

if (Rnet<(Rgoal/25))or (Rnet=(Rgoal/25)) and (Rgoal<(Rnet/50)) then
begin
  IMGcircles.Picture.LoadFromFile('D:\Postman pat\PAT media\1.png');
end;

if (Rnet<0)or (Rnet=0) then
begin
  IMGcircles.Picture.LoadFromFile('D:\Postman pat\PAT media\3.png');
end;

if (Rnet<(Rgoal/75))or (Rnet=(Rgoal/75)) and (Rgoal>(Rnet/50)) and (Rnet>0) then
begin
  IMGcircles.Picture.LoadFromFile('D:\Postman pat\PAT media\4.png');
end;

end;

procedure TFRMhmpg.IMGcalorieClick(Sender: TObject);
begin
self.Close;
Kcalories.FRMcalories.Show;
end;

procedure TFRMhmpg.IMGexerciseClick(Sender: TObject);
begin
self.Close;
FRMexercise.FRMexecrise.Show;
end;

procedure TFRMhmpg.IMGfoodClick(Sender: TObject);
begin
self.close;
Recipe.Form2.Show;
end;

procedure TFRMhmpg.IMGprofileClick(Sender: TObject);
begin
self.Close;
Profile.FRMprofile.Show;
end;

end.
