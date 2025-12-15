unit SIGNin;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, GIFImg, ExtCtrls, StdCtrls,Dm_dmpas,HMpage;

type
  TFRMsignin = class(TForm)
    IMGback: TImage;
    EDTname: TEdit;
    EDTpass: TEdit;
    EDTemail: TEdit;
    Button1: TButton;
    LBLsignin: TLabel;
    BTNshow1: TButton;
    BTNbacktoland: TButton;
    procedure FormActivate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure login;
    procedure BTNshow1Click(Sender: TObject);
    procedure BTNbacktolandClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  var Ipass,Iname,Iemail:string;
  end;

var
  FRMsignin: TFRMsignin;

implementation
        uses landpage;
{$R *.dfm}

procedure TFRMsignin.BTNshow1Click(Sender: TObject);
begin
EDTpass.PasswordChar:=#0;
end;

procedure TFRMsignin.Button1Click(Sender: TObject);
begin
Login;
end;

procedure TFRMsignin.BTNbacktolandClick(Sender: TObject);
begin
Self.Close;
Landpage.FRMland.Show;
end;

procedure TFRMsignin.FormActivate(Sender: TObject);
begin
(IMGback.Picture.Graphic as Tgifimage).Animate:=True;
 EDTpass.PasswordChar:='*';
end;

procedure TFRMsignin.login;
begin
Iname:=EDTname.Text;
Iemail:=Edtemail.Text;
Ipass:=Edtpass.Text;

with DM_DMpas.DataModule1 do
if (Iname='') or (Iemail='') or (Ipass='') then
begin
  showmessage('please fill in all details');
end
else
begin
  if (ADOusers.Locate('Name',Iname,[])) and (ADOusers.Locate('Email',Iemail,[])) and (ADOusers.Locate('Password',Ipass,[])) then
   begin
     self.Hide;
     EDTname.Clear;
     EDTemail.Clear;
     EDTpass.Clear;

     showmessage('LOG IN SUCCESSFUL');
     self.Close;
     HMpage.FRMhmpg.Show;
   end
   else
   begin
     showmessage('DETAILS INCORRECT');
   end;
end;
end;

end.
