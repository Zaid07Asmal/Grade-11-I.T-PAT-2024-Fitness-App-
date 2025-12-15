unit Aboutus;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, pngimage, jpeg, ExtCtrls, OleCtrls, WMPLib_TLB;

type
  TFRMaboutus = class(TForm)
    IMGbackback22: TImage;
    IMGbackbackback: TImage;
    WMPaboutus: TWindowsMediaPlayer;
    procedure IMGbackbackbackClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FRMaboutus: TFRMaboutus;

implementation
         uses Landpage;
{$R *.dfm}

procedure TFRMaboutus.IMGbackbackbackClick(Sender: TObject);
begin
self.Close;
Landpage.FRMland.Show;
end;

end.
