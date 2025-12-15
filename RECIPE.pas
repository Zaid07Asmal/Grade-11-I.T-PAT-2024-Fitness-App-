unit RECIPE;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, pngimage, jpeg, ExtCtrls, StdCtrls;

type
  TForm2 = class(TForm)
    IMgbback: TImage;
    Imgbarsss: TImage;
    Imgdasshes: TImage;
    IMGhomebtn: TImage;
    IMGrecipesbt: TImage;
    IMGkcal: TImage;
    IMfitnesss: TImage;
    IMGprfl: TImage;
    IMGcutfd1: TImage;
    IMGcutfd2: TImage;
    IMGbulk1: TImage;
    IMGbulk2: TImage;
    IMGcutfood1: TLabel;
    LBLcutfood2: TLabel;
    LBLporridge: TLabel;
    LBLsmoorhie: TLabel;
    procedure IMGhomebtnClick(Sender: TObject);
    procedure IMGprflClick(Sender: TObject);
    procedure IMGcutfd1Click(Sender: TObject);
    procedure IMGcutfd2Click(Sender: TObject);
    procedure IMGkcalClick(Sender: TObject);
    procedure IMfitnesssClick(Sender: TObject);
    procedure IMGbulk1Click(Sender: TObject);
    procedure IMGbulk2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form2: TForm2;

implementation
  uses cheesemac,profile,HMpage,Chcikenparm,Kcalories,FRMexercise,Smoothie,Porridge;
{$R *.dfm}

procedure TForm2.IMfitnesssClick(Sender: TObject);
begin
self.Close;
FRMexercise.FRMexecrise.Show;
end;

procedure TForm2.IMGbulk1Click(Sender: TObject);
begin
self.Close;
Smoothie.FRMsmoothie.Show;
end;

procedure TForm2.IMGbulk2Click(Sender: TObject);
begin
Self.Close;
Porridge.FRMbulkporridege.Show;
end;

procedure TForm2.IMGcutfd1Click(Sender: TObject);
begin
self.Close;
cheesemac.FRMcheesemac.Show;
end;

procedure TForm2.IMGcutfd2Click(Sender: TObject);
begin
self.Close;
Chcikenparm.FRMchickenparm.Show;
end;

procedure TForm2.IMGhomebtnClick(Sender: TObject);
begin
self.Close;
HMpage.FRMhmpg.Show;
end;

procedure TForm2.IMGkcalClick(Sender: TObject);
begin
Self.Close;
Kcalories.FRMcalories.Show;
end;

procedure TForm2.IMGprflClick(Sender: TObject);
begin
Self.Close;
Profile.FRMprofile.Show;
end;

end.
