unit Porridge;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, pngimage, jpeg, ExtCtrls;

type
  TFRMbulkporridege = class(TForm)
    IMGback6x: TImage;
    IMGback33: TImage;
    Richporridge: TRichEdit;
    procedure IMGback33Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FRMbulkporridege: TFRMbulkporridege;

implementation
             uses Recipe;
{$R *.dfm}

procedure TFRMbulkporridege.IMGback33Click(Sender: TObject);
begin
recipe.Form2.Show;
self.Close;
end;

end.
