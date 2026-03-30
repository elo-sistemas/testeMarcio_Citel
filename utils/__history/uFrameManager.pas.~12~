unit uFrameManager;

interface

uses
  System.SysUtils, System.Classes, System.Generics.Collections,
  Vcl.Controls, Vcl.ExtCtrls, Vcl.Forms;

type
  TFrameManager = class
  private
    FContainer: TPanel;
    FHistory: TStack<TFrame>;
    FCurrent: TFrame;

    procedure PrepararVisual(AFrame: TFrame);
  public
    constructor Create(AContainer: TPanel);
    destructor Destroy; override;

    procedure Abrir(AFrame: TFrame);
    procedure Voltar;
    procedure Limpar;
  end;

implementation

uses
   uFunctions;

{ TFrameManager }

constructor TFrameManager.Create(AContainer: TPanel);
begin
  inherited Create;
  FContainer := AContainer;
  FHistory := TStack<TFrame>.Create;
  FCurrent := nil;
end;

destructor TFrameManager.Destroy;
begin
  FHistory.Free;
  inherited;
end;

procedure TFrameManager.Limpar;
var
  I: Integer;
begin
  FHistory.Clear;
  FCurrent := nil;

  for I := 0 to FContainer.ControlCount - 1 do
    FContainer.Controls[I].Visible := False;
end;

procedure TFrameManager.PrepararVisual(AFrame: TFrame);

var
   LScale: Double;

begin
   if AFrame.Parent <> FContainer then
      AFrame.Parent := FContainer;

   AFrame.Align := alNone;

  // tamanho proporcional
  AFrame.Width  := Round(FContainer.ClientWidth * 0.8);
  AFrame.Height := Round(FContainer.ClientHeight * 0.8);

   AFrame.Left := (FContainer.ClientWidth - AFrame.Width) div 2;
   AFrame.Top  := (FContainer.ClientHeight - AFrame.Height) div 2;

   AFrame.Visible := True;
   AFrame.BringToFront;

end;

procedure TFrameManager.Abrir(AFrame: TFrame);
begin
  if Assigned(FCurrent) then
  begin
    FCurrent.Visible := False;
    FHistory.Push(FCurrent);
  end;

  FCurrent := AFrame;

  PrepararVisual(AFrame);

end;

procedure TFrameManager.Voltar;
var
  LPrev: TFrame;
begin
  if FHistory.Count = 0 then
  begin
    if Assigned(FCurrent) then
      FCurrent.Visible := False;

    FCurrent := nil;
    Exit;
  end;

  if Assigned(FCurrent) then
    FCurrent.Visible := False;

  LPrev := FHistory.Pop;
  FCurrent := LPrev;

  if Assigned(FCurrent) then
    FCurrent.Visible := True;
end;

end.
