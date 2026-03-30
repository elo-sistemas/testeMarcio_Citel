unit easy.pedidos.dao.produtos;

interface

uses
  easy.pedidos.interfaces.produtos,
  easy.pedidos.model.produtos,
  FireDAC.Comp.Client,
  FireDAC.DApt,
  System.SysUtils,
  System.JSON;

type
  TDaoProdutos = class(TInterfacedObject, IProdutos<TProdutos>)

    private
      {private declarations}

     fConn: TFDConnection;
     aQRY: TFDQuery;

    procedure prc_CriarConexao;

    public
      {public declarations}

    constructor Create;
    destructor Destroy; override;

    procedure prc_Insert(const AEntidade: TProdutos);
    procedure prc_Update(const AEntidade: TProdutos);
    procedure prc_Delete(const ACodigo: Integer);
    function fnc_GetById(const ACodigo: Integer): TProdutos;

    function fnc_GetProduto: IProdutos<TProdutos>;

  end;

implementation

uses
   uFunctions;

{ TDaoProdutos }

constructor TDaoProdutos.Create;
begin
   fConn := TConnection.CreateConnection;

end;

destructor TDaoProdutos.Destroy;
begin
   if (Assigned(fConn) ) then
   begin
      FreeAndNil(fConn);
      aQRY.CachedUpdates := False;

   end;

  inherited;

end;

function TDaoProdutos.fnc_GetById(const ACodigo: Integer): TProdutos;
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
           .Add('SELECT codigo, descricao, preco_venda ');
         aQRY.SQL
           .Add('FROM produtos                         ');
         aQRY.SQL
           .Add('WHERE codigo =:parcodigo              ');

         aQRY.ParamByName('parcodigo').AsInteger := ACodigo;
         aQRY.Open;

          if (NOT(aQRY.IsEmpty) ) then
          begin
            Result := TProdutos.Create;

            Result.Codigo      := aQRY.FieldByName('codigo').AsInteger;
            Result.descricao   := aQRY.FieldByName('descricao').AsString;
            Result.preco_venda := aQRY.FieldByName('preco_venda').AsFloat;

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

function TDaoProdutos.fnc_GetProduto: IProdutos<TProdutos>;
begin
   Result := Self;

end;

procedure TDaoProdutos.prc_CriarConexao;
begin
   aQRY               := TFDQuery.Create(nil);
   aQRY.Connection    := FConn;
   aQRY.CachedUpdates := True;

end;

procedure TDaoProdutos.prc_Delete(const ACodigo: Integer);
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
           .Add('DELETE FROM produtos     ');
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

procedure TDaoProdutos.prc_Insert(const AEntidade: TProdutos);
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
              .Add('INSERT INTO produtos ( ');
            aQRY.SQL
              .Add('  codigo,              ');
            aQRY.SQL
              .Add('  descricao,           ');
            aQRY.SQL
              .Add('  preco_venda )        ');

            aQRY.SQL
              .Add('VALUES (               ');
            aQRY.SQL
              .Add('  :codigo,             ');
            aQRY.SQL
              .Add('  :descricao,          ');
            aQRY.SQL
              .Add('  :preco_venda )       ');

            aQRY.ParamByName('codigo').AsInteger    := TConnection.GetGenID('codigo', 'produtos');
            aQRY.ParamByName('descricao').AsString  := AEntidade.descricao;
            aQRY.ParamByName('preco_venda').AsFloat := AEntidade.preco_venda;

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

procedure TDaoProdutos.prc_Update(const AEntidade: TProdutos);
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
              .Add('UPDATE produtos SET         ');
            aQRY.SQL
              .Add('  descricao =:descricao,    ');
            aQRY.SQL
              .Add('  preco_venda =:preco_venda ');
            aQRY.SQL
              .Add('WHERE codigo =:parCodigo    ');

            aQRY.ParamByName('parCodigo').AsInteger := AEntidade.codigo;
            aQRY.ParamByName('descricao').AsString  := AEntidade.descricao;
            aQRY.ParamByName('preco_venda').AsFloat := AEntidade.preco_venda;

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
