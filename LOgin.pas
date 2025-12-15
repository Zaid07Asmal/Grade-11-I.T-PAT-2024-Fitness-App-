unit LOgin;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, GIFImg, ExtCtrls,DM_Dmpas, ComCtrls,HMpage;

type
  TForm1 = class(TForm)
    IMGbackgrnd: TImage;
    EDTemail: TEdit;
    EDTpassword: TEdit;
    EDTnumber: TEdit;
    CMBgender: TComboBox;
    CMBcb: TComboBox;
    Button1: TButton;
    Button2: TButton;
    Label1: TLabel;
    EDTname: TEdit;
    Idate: TDateTimePicker;
    Btnvacktoland: TButton;
    BTNshow2: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    Procedure SIgnup;
    Procedure txtfile;
    procedure BtnvacktolandClick(Sender: TObject);
    procedure BTNshow2Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
 var Sname,Semail,Spassword,Snumber,Sgender,Sborc,Sid:string;
      SDOB: Tdatetime;
      myfile : textfile ;
Sline : String ;


  end;
var
  Form1: TForm1;

implementation
   uses SIGNin,Landpage;
{$R *.dfm}

procedure TForm1.BTNshow2Click(Sender: TObject);
begin
EDTpassword.PasswordChar:=#0;
end;

procedure TForm1.BtnvacktolandClick(Sender: TObject);
begin
Self.Close;
Landpage.FRMland.Show;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin

  SIgnup;

end;

procedure TForm1.Button2Click(Sender: TObject);

begin
txtfile;
end;

procedure TForm1.FormActivate(Sender: TObject);
begin
EDTpassword.PasswordChar:='*'
end;

procedure TForm1.SIgnup;
begin
Sname:= EDTname.Text;
Semail:=Edtemail.Text;
Spassword:=Edtpassword.Text;
Snumber:= Edtnumber.Text;
Sgender:= Cmbgender.Items[CMBgender.ItemIndex];
Sborc:=  CMBcb.Items[CMBcb.ItemIndex];
SDOB:= Idate.DateTime;
Sid:=copy(Sname,1,3)+Copy(Snumber,1,5);


with DM_DMpas.DataModule1 do

if (Sname='') or (Semail='') or (Spassword='') or (Snumber='')   then
begin
Showmessage('Information Incorrect, please fill in correct informartion');
end
else
begin
Adousers.last;
 Adousers.Insert;
 Adousers['UserID']:=Sid;
 Adousers['Name']:=Sname;
 Adousers['Email']:=Semail;
 Adousers['Password']:=Spassword;
 Adousers['Pnumber']:=Snumber;
 Adousers['Gender']:=Sgender;
 Adousers['Cut/Bulk']:=Sborc;
 Adousers['DOB']:=SDOB;
 Adousers.Post;
Showmessage('Registration Succesfull!');
Signin.FRMsignin.Show;
self.Close;

 end;

EDTname.Clear;
EDTemail.Clear;
EDTpassword.Clear;
EDTnumber.Clear;

end;

procedure TForm1.txtfile;
begin
 assignfile(myfile,'ACCInformation.txt');
append(myfile);
Rewrite(myfile);
writeln(myfile,SID+#9+Sname+#9+Semail+#9+Spassword+#9+Snumber+#9+Sgender+#9+Sborc);
closefile(myfile);
end;

end.
