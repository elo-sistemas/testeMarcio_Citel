unit easy.view.pedidos.menu.principal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Imaging.pngimage, Vcl.ExtCtrls,
  Vcl.StdCtrls, easy.frame.pedidos, uFrameManager;

type
  TeasyViewPedidosMenuPrincipal = class(TForm)
    pnlTop: TPanel;
    ShapeMenor: TShape;
    ShapeMaior: TShape;
    PanelShape: TPanel;
    PanelLeft: TPanel;
    pnlCenter: TPanel;
    pnlControle: TPanel;
    pnlSair: TPanel;
    Label1: TLabel;
    pnlconfig: TPanel;
    ShapeLinha: TShape;
    lblPrincipal: TLabel;
    lblPedidos: TLabel;
    pnlLayout: TPanel;
    memDescricao: TMemo;
    imgLogo: TImage;
    imgLogoPrincipal: TImage;
    Label2: TLabel;
    procedure Label1Click(Sender: TObject);
    procedure lblPedidosClick(Sender: TObject);
    procedure lblPrincipalClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
      FFrameManager: TFrameManager;

      FFramePedidos: TeasyFramePedidos;

      procedure prc_Mover_Indicador(ALabel: TLabel);
      procedure prc_Voltar_Ao_Menu_Principal;
      procedure prc_Centralizar_Imagem;

  public
    { Public declarations }
  end;

var
  easyViewPedidosMenuPrincipal: TeasyViewPedidosMenuPrincipal;

implementation

{$R *.dfm}


procedure TeasyViewPedidosMenuPrincipal.FormCreate(Sender: TObject);
begin
   FFrameManager := TFrameManager.Create(pnlLayout);
   FFramePedidos := TeasyFramePedidos.Create(Self);

end;

procedure TeasyViewPedidosMenuPrincipal.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
   if Key = VK_RETURN then
   begin
      Key := 0;
      Perform(WM_NEXTDLGCTL, 0, 0);

   end;

end;

procedure TeasyViewPedidosMenuPrincipal.FormResize(Sender: TObject);
begin
   prc_Centralizar_Imagem;

end;

procedure TeasyViewPedidosMenuPrincipal.FormShow(Sender: TObject);
begin
   prc_Mover_Indicador(lblPrincipal);
   prc_Centralizar_Imagem;

end;

procedure TeasyViewPedidosMenuPrincipal.Label1Click(Sender: TObject);
begin
   Application.Terminate;

end;

procedure TeasyViewPedidosMenuPrincipal.lblPedidosClick(Sender: TObject);
begin
   prc_Mover_Indicador(lblPedidos);

   FFrameManager.Abrir(FFramePedidos);
   FFramePedidos.Parent       := pnlLayout;
   FFramePedidos.prc_Configuracao_Inicial;
   imgLogoPrincipal.Visible   := False;
   FFramePedidos.OnVoltarMenu := prc_Voltar_Ao_Menu_Principal;

end;

procedure TeasyViewPedidosMenuPrincipal.lblPrincipalClick(Sender: TObject);
begin
   prc_Mover_Indicador(lblPrincipal);
   FFramePedidos.Visible  := False;
   imgLogoPrincipal.Visible := True;

end;

procedure TeasyViewPedidosMenuPrincipal.prc_Centralizar_Imagem;
begin
   imgLogoPrincipal.Left := (pnlLayout.Width - imgLogoPrincipal.Width) div 2;
   imgLogoPrincipal.top  := (pnlLayout.Height - imgLogoPrincipal.Height) div 2;

end;

procedure TeasyViewPedidosMenuPrincipal.prc_Mover_Indicador(ALabel: TLabel);

const
  LARGURA_FIXA = 120;

begin
   ShapeLinha.Width := LARGURA_FIXA;
   ShapeLinha.Left := ALabel.Left + (ALabel.Width div 2) - (LARGURA_FIXA div 2);

end;


procedure TeasyViewPedidosMenuPrincipal.prc_Voltar_Ao_Menu_Principal;
begin
   FFrameManager.Voltar;
   imgLogoPrincipal.Visible := True;

end;

end.

.
