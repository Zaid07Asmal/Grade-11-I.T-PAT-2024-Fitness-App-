unit LANDPAGE;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, GIFImg, ExtCtrls, pngimage, StdCtrls,Signin,Login;

type
  TFRMland = class(TForm)
    IMGbackgrnd: TImage;
    IMGlogin: TImage;
    IMGsignup: TImage;
    BTNabutus: TButton;
    procedure FormActivate(Sender: TObject);
    procedure BTNsigninClick(Sender: TObject);
    procedure IMGloginClick(Sender: TObject);
    procedure IMGsignupClick(Sender: TObject);
    procedure BTNabutusClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FRMland: TFRMland;

implementation
    uses FRMexercise,Aboutus;
{$R *.dfm}

procedure TFRMland.BTNabutusClick(Sender: TObject);
begin
self.Close;
Aboutus.FRMaboutus.Show;
end;

procedure TFRMland.BTNsigninClick(Sender: TObject);
begin
FRMland.Hide;
signin.Frmsignin.Show;
end;

procedure TFRMland.FormActivate(Sender: TObject);
begin
(IMGbackgrnd.Picture.Graphic as Tgifimage).Animate:=true;

frmexercise.FRMexecrise.Rexercise:=0;

self.DoubleBuffered:=True;
end;

procedure TFRMland.IMGloginClick(Sender: TObject);
begin
          self.Hide;
Signin.FRMsignin.Show;
end;

procedure TFRMland.IMGsignupClick(Sender: TObject);
begin
self.Hide;
Login.Form1.Show;

end;
end.
