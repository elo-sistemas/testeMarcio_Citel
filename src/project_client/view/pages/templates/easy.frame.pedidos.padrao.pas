unit easy.frame.pedidos.padrao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Imaging.pngimage,
  Vcl.ExtCtrls;

type
  TOnVoltarMenu = procedure of object;

  TeasyFramePedidosPadrao = class(TFrame)
    pnlBottom: TPanel;
    imgSair: TImage;
    Shape1: TShape;
    procedure imgSairClick(Sender: TObject);
  private
    FOnVoltarMenu: TOnVoltarMenu;
    { Private declarations }
  public
    { Public declarations }
    property OnVoltarMenu: TOnVoltarMenu read FOnVoltarMenu write FOnVoltarMenu;

  end;

implementation

{$R *.dfm}

procedure TeasyFramePedidosPadrao.imgSairClick(Sender: TObject);
begin
   if Assigned(FOnVoltarMenu) then
      FOnVoltarMenu;

end;

end.
