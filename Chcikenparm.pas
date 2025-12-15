unit Chcikenparm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, pngimage, StdCtrls, ComCtrls, jpeg, ExtCtrls;

type
  TFRMchickenparm = class(TForm)
    IMGbackbcak: TImage;
    Richchickenparm: TRichEdit;
    IMGbacktohm: TImage;
    procedure IMGbacktohmClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FRMchickenparm: TFRMchickenparm;

implementation
  uses Recipe;
{$R *.dfm}

procedure TFRMchickenparm.IMGbacktohmClick(Sender: TObject);
begin
self.Close;
Recipe.Form2.Show;
end;

end.
