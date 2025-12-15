unit Cheesemac;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, pngimage, StdCtrls, ComCtrls, jpeg, ExtCtrls;

type
  TFRMcheesemac = class(TForm)
    IMGback22: TImage;
    Displayrecipe1: TRichEdit;
    IMGbakbtn: TImage;
    procedure IMGbakbtnClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FRMcheesemac: TFRMcheesemac;

implementation
uses recipe;
{$R *.dfm}

procedure TFRMcheesemac.IMGbakbtnClick(Sender: TObject);
begin
self.Close;
recipe.Form2.Show;

end;

end.
