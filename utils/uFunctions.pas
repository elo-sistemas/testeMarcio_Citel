unit uFunctions;

interface

uses
  System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, System.SysUtils,
  Data.DB, FireDAC.Comp.Client, System.IniFiles, FireDAC.Phys.FBDef,
  FireDAC.Phys.IBBase, FireDAC.Phys.FB,   FireDAC.Stan.Param,
  FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.ConsoleUI.Wait,
  FireDAC.DApt, FireDAC.VCLUI.Wait, VCL.Forms, Vcl.Dialogs, FireDAC.Phys.PG;

type
    TConnection = class
    private

    conn: TFDConnection;

    public
      class procedure CarregarConfig(Connection: TFDConnection);
      class function CreateConnection: TFDConnection;
      class function GetGenID(strCampo: String; strTabela: String): Integer;
      class function LerIni(Chave1, Chave2: String; ValorPadrao: String = ''): String;

    end;

implementation

{ TFunctions }


{ TConnection }

class procedure TConnection.CarregarConfig(Connection: TFDConnection);

var
   LParametro,
   LArq_ini: String;
   LIni: TIniFile;
   Def: IFDStanConnectionDef;

begin
   FDManager.Active := True;

   LArq_ini := ExtractFilePath(ParamStr(0)) + 'conexao.ini';
   if not FileExists(LArq_ini) then
      raise Exception.Create('Arquivo de configuração não encontrado: ' + LArq_ini);

   LIni := TIniFile.Create(LArq_ini);
   try
      if FDManager.ConnectionDefs.FindConnectionDef('PG_Pooled') = nil then
      begin
         Def := FDManager.ConnectionDefs.AddConnectionDef;
         Def.Name := 'PG_Pooled';
         Def.Params.Values['DriverID']  := 'PG';
         Def.Params.Values['Port']      := LIni.ReadString('banco', 'Port', '');
         Def.Params.Values['Database']  := LIni.ReadString('banco', 'Database', '');
         Def.Params.Values['User_Name'] := LIni.ReadString('banco', 'User_Name', '');
         Def.Params.Values['Password']  := LIni.ReadString('banco', 'Password', '');
         Def.Params.Values['Local']     := LIni.ReadString('banco', 'Local', '');

         Def.Params.Values['Pooled']             := 'True';
         Def.Params.Values['POOL_MaximumItems']  := '50';
         Def.Params.Values['POOL_ExpireTimeout'] := '30000';

      end;

      Connection.ConnectionDefName := 'PG_Pooled';
      Connection.LoginPrompt := False;
   finally
      FreeAndNil(LIni);

   end;

end;

class function TConnection.CreateConnection: TFDConnection;
var
   LConn: TFDConnection;
   FDPhysPgDriverLink: TFDPhysPgDriverLink;
begin
   FDPhysPgDriverLink           := TFDPhysPgDriverLink.Create(nil);
   FDPhysPgDriverLink.VendorLib := ExtractFileDir(GetCurrentDir)+'\bin\lib\libpq.dll';

   LConn := TFDConnection.Create(nil);
   CarregarConfig(LConn);
   Result := LConn;

end;

class function TConnection.GetGenID(strCampo, strTabela: String): Integer;

var
   LTempClient: TFDQuery;

Begin
   Result                 := -1;
   LTempClient            := TFDQuery.Create(nil);
   LTempClient.Connection := CreateConnection;

   try

      try
         LTempClient.SQL.Clear;
         LTempClient.SQL.Add('Select COALESCE(Max(' + strCampo + '),0) As Total From ' + strTabela);
         LTempClient.Open;

         Result := LTempClient.FieldByName('Total').AsInteger;

         if (Result = 0) then
           Result := 1
         else
           Result := Result + 1;

         LTempClient.Close;

      except On
         e: Exception do
            raise Exception.Create('Erro ao retornar o registro. Verifique!' +e.Message);
      end;

   finally
     LTempClient.DisposeOf;

   end;

end;

class function TConnection.LerIni(Chave1, Chave2, ValorPadrao: String): String;

var
  LArquivo: String;
  LFileIni: TIniFile;
begin
   LArquivo := ExtractFileDir(GetCurrentDir)+'\bin\' + 'conexao.ini';
   result  := ValorPadrao;
   try
      LFileIni := TIniFile.Create(LArquivo);
      if FileExists(LArquivo) then
         result := LFileIni.ReadString(Chave1, Chave2, ValorPadrao);
   finally
      FreeAndNil(LFileIni);

   end;

end;

end.
