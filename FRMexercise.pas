unit FRMexercise;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, pngimage, jpeg, ExtCtrls, StdCtrls;

type
  TFRMexecrise = class(TForm)
    IMGbackground123: TImage;
    IMGdashdash2: TImage;
    IMGbarbar2: TImage;
    IMGhomesssssss: TImage;
    IMGkclaoiresss: TImage;
    IMGrecipessss: TImage;
    IMGprofilessssss: TImage;
    IMGexercisessss: TImage;
    LBLexercise: TLabel;
    LBLact: TLabel;
    LBLduration: TLabel;
    LBLweight: TLabel;
    EDTresult: TEdit;
    BTNcalc: TButton;
    EDTime: TEdit;
    EDTwight: TEdit;
    CMBact: TComboBox;
    LBLresults: TLabel;
    BTNclr: TButton;
    procedure IMGhomesssssssClick(Sender: TObject);
    procedure IMGrecipessssClick(Sender: TObject);
    procedure IMGprofilessssssClick(Sender: TObject);
    procedure BTNcalcClick(Sender: TObject);
    procedure IMGkclaoiresssClick(Sender: TObject);
    procedure BTNclrClick(Sender: TObject);
    procedure exercisecalc;
  private
    { Private declarations }
  public
    { Public declarations }
  var Rtime,Rmass:real;
     Rexercise: Real ;

  end;



var
  FRMexecrise: TFRMexecrise;

implementation
    uses HMpage, Recipe,Profile,Kcalories;
{$R *.dfm}

procedure TFRMexecrise.BTNcalcClick(Sender: TObject);
begin
exercisecalc;
end;

procedure TFRMexecrise.BTNclrClick(Sender: TObject);
begin
Rexercise:=0;
end;

procedure TFRMexecrise.exercisecalc;
begin
Rtime:=StrToFloat(Edtime.Text);
Rmass:= StrToFloat(Edtwight.Text);

if CMBact.ItemIndex=0 then
begin
  Rexercise:=(Rtime*Rmass*4)/200+Rexercise;
end;

if CMBact.ItemIndex=1 then
begin
  Rexercise:=(Rtime*Rmass*8)/200+Rexercise;
end;

if CMBact.ItemIndex=2 then
begin
  Rexercise:=(Rtime*Rmass*4)/200+Rexercise;
end;

if CMBact.ItemIndex=3 then
begin
  Rexercise:=(Rtime*Rmass*4.5)/200+Rexercise;
end;

if CMBact.ItemIndex=4 then
begin
  Rexercise:=(Rtime*Rmass*6)/200+Rexercise;
end;

if CMBact.ItemIndex=5 then
begin
  Rexercise:=(Rtime*Rmass*8)/200+Rexercise;
end;

if CMBact.ItemIndex=6 then
begin
  Rexercise:=(Rtime*Rmass*6)/200+Rexercise;
end;



EDTresult.Text:= FloatTostr(Rexercise)+ ' Calories';
end;

procedure TFRMexecrise.IMGhomesssssssClick(Sender: TObject);
begin
self.Close;
Hmpage.FRMhmpg.Show;
end;

procedure TFRMexecrise.IMGkclaoiresssClick(Sender: TObject);
begin
self.Close;
Kcalories.FRMcalories.Show;
end;

procedure TFRMexecrise.IMGprofilessssssClick(Sender: TObject);
begin
self.Close;
Profile.FRMprofile.Show;
end;

procedure TFRMexecrise.IMGrecipessssClick(Sender: TObject);
begin
Self.Close;
Recipe.Form2.Show;
end;

end.
