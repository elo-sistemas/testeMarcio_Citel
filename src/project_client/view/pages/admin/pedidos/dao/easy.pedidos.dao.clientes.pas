unit easy.pedidos.dao.clientes;

interface

uses
  easy.pedidos.interfaces.clientes,
  easy.pedidos.model.clientes,
  FireDAC.Comp.Client,
  FireDAC.DApt,
  System.SysUtils,
  System.JSON;

type
  TDaoClientes = class(TInterfacedObject, IClientes<TClientes>)

  private
    {private declarations}
     fConn: TFDConnection;
     aQRY: TFDQuery;

    procedure prc_CriarConexao;

  public
    {public declarations}
    constructor Create;
    destructor Destroy; override;

    procedure prc_Insert(const AEntidade: TClientes);
    procedure prc_Update(const AEntidade: TClientes);
    procedure prc_Delete(const ACodigo: Integer);
    function fnc_GetById(const ACodigo: Integer): TClientes;

    function fnc_GetCliente: IClientes<TClientes>;

  end;

implementation

uses
   uFunctions;

{ TDaoClientes }

constructor TDaoClientes.Create;
begin
   fConn := TConnection.CreateConnection;

end;

destructor TDaoClientes.Destroy;
begin
   if (Assigned(fConn) ) then
   begin
      FreeAndNil(fConn);
      aQRY.CachedUpdates := False;

   end;

  inherited;

end;

function TDaoClientes.fnc_GetById(const ACodigo: Integer): TClientes;
begin
   {$REGION 'fnc_GetById'}
   try
      Result := nil; //caso a pesquisa não retorne nada evita accessviolation no lado do client.
      prc_CriarConexao;
      try
         aQRY
           .Close;
         aQRY
           .SQL
             .Clear;
         aQRY.SQL
           .Add('SELECT codigo, nome, cidade, uf  ');
         aQRY.SQL
           .Add('FROM clientes                    ');
         aQRY.SQL
           .Add('WHERE codigo =:parcodigo         ');

         aQRY.ParamByName('parcodigo').AsInteger := ACodigo;
         aQRY.Open;

          if (NOT(aQRY.IsEmpty) ) then
          begin
            Result := TClientes.Create;

            Result.Codigo := aQRY.FieldByName('codigo').AsInteger;
            Result.Nome   := aQRY.FieldByName('nome').AsString;
            Result.Cidade := aQRY.FieldByName('cidade').AsString;
            Result.UF     := aQRY.FieldByName('uf').AsString;

          end;

      Except on
         E: Exception do
            raise Exception.Create('Erro ao pesquisar o registro. Verifique!' + e.Message);

      end;

   finally
      fConn.Connected := False;
      FreeAndNil(aQRY);

   end;
   {$ENDREGION}

end;

function TDaoClientes.fnc_GetCliente: IClientes<TClientes>;
begin
   Result := Self;

end;

procedure TDaoClientes.prc_CriarConexao;
begin
   aQRY               := TFDQuery.Create(nil);
   aQRY.Connection    := FConn;
   aQRY.CachedUpdates := True;

end;

procedure TDaoClientes.prc_Delete(const ACodigo: Integer);
begin
   {$REGION 'prc_Delete'}
   try
      prc_CriarConexao;
      fConn.StartTransaction;
      try
         aQRY
           .Close;
         aQRY
           .SQL
             .Clear;
         aQRY.SQL
           .Add('DELETE FROM clientes     ');
         aQRY.SQL
           .Add('WHERE codigo =:parCodigo ');

            aQRY.ParamByName('parCodigo').AsInteger := ACodigo;

            aQRY.ExecSQL;
            fConn.Commit;


      Except on
         E: Exception do
         begin
            fConn.Rollback;
            raise Exception.Create('Erro ao excluir o registro. Verifique!' + e.Message);

         end;

      end;

   finally
      fConn.Connected := False;
      FreeAndNil(aQRY);

   end;
   {$ENDREGION}

end;

procedure TDaoClientes.prc_Insert(const AEntidade: TClientes);
begin
   {$REGION 'fnc_Insert'}
   try
      prc_CriarConexao;
      fConn.StartTransaction;
      try
         if Assigned(AEntidade) then
         begin
            aQRY
              .Close;
            aQRY
              .SQL
                .Clear;
            aQRY.SQL
              .Add('INSERT INTO clientes ( ');
            aQRY.SQL
              .Add('  codigo,              ');
            aQRY.SQL
              .Add('  nome,                ');
            aQRY.SQL
              .Add('  cidade,              ');
            aQRY.SQL
              .Add('  uf )                 ');

            aQRY.SQL
              .Add('VALUES (               ');
            aQRY.SQL
              .Add('  :codigo,             ');
            aQRY.SQL
              .Add('  :nome,               ');
            aQRY.SQL
              .Add('  :cidade,             ');
            aQRY.SQL
              .Add('  :uf )                ');

            aQRY.ParamByName('codigo').AsInteger := TConnection.GetGenID('codigo', 'clientes');
            aQRY.ParamByName('nome').AsString    := AEntidade.nome;
            aQRY.ParamByName('cidade').AsString  := AEntidade.cidade;
            aQRY.ParamByName('uf').AsString      := AEntidade.uf;

            aQRY.ExecSQL;
            fConn.Commit;

         end;

      Except on
         E: Exception do
         begin
            fConn.Rollback;
            raise Exception.Create('Erro ao gravar o registro. Verifique!' + e.Message);

         end;

      end;


   finally
      fConn.Connected := False;
      FreeAndNil(aQRY);

   end;
   {$ENDREGION}

end;

procedure TDaoClientes.prc_Update(const AEntidade: TClientes);
begin
   {$REGION 'fnc_Update'}
   try
      prc_CriarConexao;
      fConn.StartTransaction;
      try
         if Assigned(AEntidade) then
         begin
            aQRY
              .Close;
            aQRY
              .SQL
                .Clear;
            aQRY.SQL
              .Add('UPDATE clientes SET      ');
            aQRY.SQL
              .Add('  nome =:nome,           ');
            aQRY.SQL
              .Add('  cidade =:cidade,       ');
            aQRY.SQL
              .Add('  uf =:uf                ');
            aQRY.SQL
              .Add('WHERE codigo =:parCodigo ');

            aQRY.ParamByName('parCodigo').AsInteger := AEntidade.codigo;
            aQRY.ParamByName('nome').AsString       := AEntidade.nome;
            aQRY.ParamByName('cidade').AsString     := AEntidade.cidade;
            aQRY.ParamByName('uf').AsString         := AEntidade.uf;

            aQRY.ExecSQL;
            fConn.Commit;

         end;

      Except on
         E: Exception do
         begin
            fConn.Rollback;
            raise Exception.Create('Erro ao alterar o registro. Verifique!' + e.Message);

         end;

      end;

   finally
      fConn.Connected := False;
      FreeAndNil(aQRY);

   end;
   {$ENDREGION}

end;

end.
