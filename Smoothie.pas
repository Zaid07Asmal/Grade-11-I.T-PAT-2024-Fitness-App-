unit Smoothie;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, pngimage, jpeg, ExtCtrls;

type
  TFRMsmoothie = class(TForm)
    IMGback3x: TImage;
    IMGback4x: TImage;
    Richsmoothie: TRichEdit;
    procedure IMGback4xClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FRMsmoothie: TFRMsmoothie;

implementation
         uses recipe;
{$R *.dfm}

procedure TFRMsmoothie.IMGback4xClick(Sender: TObject);
begin
recipe.Form2.Show;
self.Close;
end;

end.
