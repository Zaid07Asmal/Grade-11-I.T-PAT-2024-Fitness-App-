unit Kcalories;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, pngimage, jpeg, ExtCtrls, StdCtrls, Grids, DBGrids;

type
  TFRMcalories = class(TForm)
    IMGback33: TImage;
    IMGdashdashboard: TImage;
    IMGbar3bar: TImage;
    IMGhome22: TImage;
    IMGkcaloriesk2: TImage;
    IMGfoodrecipes22: TImage;
    IMGexercise33: TImage;
    IMGprofile22: TImage;
    DBgridfood: TDBGrid;
    EDTsearch: TEdit;
    IMGaddcals: TImage;
    lblCALORIES: TLabel;
    Button1: TButton;
    procedure IMGhome22Click(Sender: TObject);
    procedure IMGfoodrecipes22Click(Sender: TObject);
    procedure IMGexercise33Click(Sender: TObject);
    procedure IMGprofile22Click(Sender: TObject);
    procedure EDTsearchChange(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure IMGaddcalsClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure search;
    procedure addfood;
  private
    { Private declarations }
  public
    { Public declarations }
  var Ssearch:String;
  Ramount,RCALS,Rtotal: Real;
  end;

var
  FRMcalories: TFRMcalories;

implementation
     uses HMpage,Recipe,Profile,FRMexercise,DM_DMpas;
{$R *.dfm}

procedure TFRMcalories.addfood;
begin
 with dm_dmpas.DataModule1 do
begin
Ramount:=Strtofloat(inputbox('Enter amount','Amount',''));
Rcals:=(Foodquery['Calories']*Ramount)+Rcals;
end;
end;

procedure TFRMcalories.Button1Click(Sender: TObject);
begin
rCALS:=0;
end;

procedure TFRMcalories.EDTsearchChange(Sender: TObject);
begin
Search;

   

end;

procedure TFRMcalories.FormActivate(Sender: TObject);
begin
   with Dm_DMpas.DataModule1 do
 begin

SSearch:=Edtsearch.Text;
 foodquery.Close;
   foodquery.SQL.Clear;
   foodquery.SQL.add('SELECT *FROM TBLfood');
   foodquery.Open;

end;
end;

procedure TFRMcalories.IMGaddcalsClick(Sender: TObject);
begin
addfood;

end;

procedure TFRMcalories.IMGexercise33Click(Sender: TObject);
begin
self.Close;
FRMexercise.FRMexecrise.Show;
end;

procedure TFRMcalories.IMGfoodrecipes22Click(Sender: TObject);
begin
self.Close;
Recipe.Form2.Show;
end;

procedure TFRMcalories.IMGhome22Click(Sender: TObject);
begin
self.Close;
HMpage.FRMhmpg.Show;
end;

procedure TFRMcalories.IMGprofile22Click(Sender: TObject);
begin
self.Close;
Profile.FRMprofile.Show;
end;

procedure TFRMcalories.search;
begin
with Dm_DMpas.DataModule1 do
 begin

SSearch:=Edtsearch.Text;
 foodquery.Close;
   foodquery.SQL.Clear;
   foodquery.SQL.add('SELECT *FROM TBLfood WHERE Food Like "%'+SSearch+'%"');
   foodquery.Open;

 end;

end;

end.
