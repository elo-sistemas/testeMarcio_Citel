unit easy.pedidos.dao.vendas;

interface

uses
  easy.pedidos.interfaces.vendas,
  easy.pedidos.model.vendas,
  easy.pedidos.itens.model.vendas,
  System.Generics.Collections,
  FireDAC.Comp.Client,
  System.SysUtils;

type
  TDaoVendas = class(TInterfacedObject, IVendas<TVendas>)
  private
    fConn: TFDConnection;

    aQRY,
    aQRYAux: TFDQuery;

    procedure prc_CriarConexao;

  public
    constructor Create;
    destructor Destroy; override;

    procedure prc_Insert(const AEntidade: TVendas; const Itens: TObjectList<TPedidosItens>);
    procedure prc_Update(const ANumeroPedido: integer; const Itens: TObjectList<TPedidosItens>);
    procedure prc_Delete(const ACodigo, ANumeroPedido: Integer);
    procedure prc_Delete_Pedido(const ANumeroPedido: Integer);
    function fnc_GetById(const ACodigo: Integer): TVendas;
    function fnc_GetVendas: IVendas<TVendas>;
  end;

implementation

uses
  uFunctions;

{ TDaoVendas }

constructor TDaoVendas.Create;
begin
   fConn := TConnection.CreateConnection;

end;

destructor TDaoVendas.Destroy;
begin
   if (Assigned(fConn) ) then
   begin
      FreeAndNil(fConn);
      aQRY.CachedUpdates    := False;
      aQRYaUX.CachedUpdates := False;

   end;

  inherited;
end;

procedure TDaoVendas.prc_CriarConexao;
begin
   aQRY               := TFDQuery.Create(nil);
   aQRY.Connection    := FConn;
   aQRY.CachedUpdates := True;

   aQRYAux               := TFDQuery.Create(nil);
   aQRYAux.Connection    := FConn;
   aQRYAux.CachedUpdates := True;

end;

procedure TDaoVendas.prc_Insert(const AEntidade: TVendas; const Itens: TObjectList<TPedidosItens>);

var
   Item: TPedidosItens;

begin
   {$REGION 'prc_Insert'}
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
           .Add('INSERT INTO pedidos ( ');
         aQRY.SQL
           .Add('  numero_pedido,            ');
         aQRY.SQL
           .Add('  codigo_cliente,           ');
         aQRY.SQL
           .Add('  data_emissao,             ');
         aQRY.SQL
           .Add('  valor_total )             ');

         aQRY.SQL
           .Add('VALUES (                    ');
         aQRY.SQL
           .Add('  :numero_pedido,           ');
         aQRY.SQL
           .Add('  :codigo_cliente,          ');
         aQRY.SQL
           .Add('  :data_emissao,            ');
         aQRY.SQL
           .Add('  :valor_total )            ');

         aQRY.ParamByName('numero_pedido').AsInteger  := TConnection.GetGenID('numero_pedido', 'pedidos');
         aQRY.ParamByName('codigo_cliente').AsInteger := AEntidade.codigo_cliente;
         aQRY.ParamByName('data_emissao').AsDateTime  := AEntidade.data_emissao;
         aQRY.ParamByName('valor_total').AsFloat      := AEntidade.valor_total;

         aQRY.ExecSQL;

         for Item in Itens do
         begin
            aQRYAux
              .Close;
            aQRYAux
              .SQL
                .Clear;
            aQRYAux.SQL
              .Add('INSERT INTO pedidos_itens ( ');
            aQRYAux.SQL
              .Add('    numero_pedido,          ');
            aQRYAux.SQL
              .Add('    codigo_produto,         ');
            aQRYAux.SQL
              .Add('    quantidade,             ');
            aQRYAux.SQL
              .Add('    valor_unitario,         ');
            aQRYAux.SQL
              .Add('    valor_total )           ');

            aQRYAux.SQL
              .Add('VALUES (                    ');
            aQRYAux.SQL
              .Add('    :numero_pedido,         ');
            aQRYAux.SQL
              .Add('    :codigo_produto,        ');
            aQRYAux.SQL
              .Add('    :quantidade,            ');
            aQRYAux.SQL
              .Add('    :valor_unitario,        ');
            aQRYAux.SQL
              .Add('    :valor_total )          ');

            aQRYAux.ParamByName('numero_pedido').AsInteger  := aQRY.ParamByName('numero_pedido').AsInteger;
            aQRYAux.ParamByName('codigo_produto').AsInteger := Item.codigo_produto;
            aQRYAux.ParamByName('quantidade').AsInteger     := Item.quantidade;
            aQRYAux.ParamByName('valor_unitario').AsFloat   := Item.valor_unitario;
            aQRYAux.ParamByName('valor_total').AsFloat      := Item.valor_total;

            aQRYAux.ExecSQL;

         end;

      end;

      fConn.Commit;
      Except on
         E: Exception do
         begin
            fConn.Rollback;
            raise Exception.Create('Erro ao gravar o pedido. Verifique!' + e.Message);

         end;

   end;
   {$ENDREGION'}

end;

procedure TDaoVendas.prc_Update(const ANumeroPedido: integer; const Itens: TObjectList<TPedidosItens>);

var
   Item: TPedidosItens;

begin
   {$REGION 'prc_Update'}
   prc_CriarConexao;
   fConn.StartTransaction;
   try
      aQRYAux
        .Close;
      aQRYAux
        .SQL
          .Clear;
      aQRYAux.SQL
        .Add('    UPDATE pedidos SET valor_total = (SELECT SUM(valor_total) AS valor_total       ');
      aQRYAux.SQL
        .Add('                                      FROM pedidos_itens itens                     ');
      aQRYAux.SQL
        .Add('                                      WHERE itens.numero_pedido =:parNumeroPedido) ');
      aQRYAux.SQL
        .Add('     WHERE numero_pedido =:parNumeroPedido                                         ');

      aQRYAux.ParamByName('parNumeroPedido').AsInteger := ANumeroPedido;

      aQRYAux.ExecSQL;

      for Item in Itens do
      begin
         aQRY
           .Close;
         aQRY
           .SQL
             .Clear;
         aQRY.SQL
           .Add('UPDATE pedidos_itens SET            ');
         aQRY.SQL
           .Add('  codigo_produto =:codigo_produto,  ');
         aQRY.SQL
           .Add('  quantidade =:quantidade,          ');
         aQRY.SQL
           .Add('  valor_unitario =:valor_unitario,  ');
         aQRY.SQL
           .Add('  valor_total =:valor_total         ');
         aQRY.SQL
           .Add('WHERE numero_pedido =:numero_pedido ');
         aQRY.SQL
           .Add('  AND id =:id                       ');

         aQRY.ParamByName('id').AsInteger             := Item.Id;
         aQRY.ParamByName('numero_pedido').AsInteger  := ANumeroPedido;
         aQRY.ParamByName('codigo_produto').AsInteger := Item.codigo_produto;
         aQRY.ParamByName('quantidade').AsInteger     := Item.quantidade;
         aQRY.ParamByName('valor_unitario').AsFloat   := Item.valor_unitario;
         aQRY.ParamByName('valor_total').AsFloat      := Item.valor_total;

         aQRY.ExecSQL;

      end;

      fConn.Commit;

      Except on
         E: Exception do
         begin
            fConn.Rollback;
            raise Exception.Create('Erro ao alterar os itens do pedido. Verifique!' + e.Message);

         end;

   end;
   {$ENDREGION'}

end;

procedure TDaoVendas.prc_Delete(const ACodigo, ANumeroPedido: Integer);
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
           .Add('DELETE FROM pedidos_itens             ');
         aQRY.SQL
           .Add('WHERE id =:parid                      ');
         aQRY.SQL
           .Add('  AND numero_pedido =:parNumeroPedido ');

         aQRY.ParamByName('parid').AsInteger            := ACodigo;
         aQRY.ParamByName('parNumeroPedido').AsInteger := ANumeroPedido;

         aQRY.ExecSQL;
         fConn.Commit;

      Except on
         E: Exception do
         begin
            fConn.Rollback;
            raise Exception.Create('Erro ao excluir o item do pedido. Verifique!' + e.Message);

         end;

      end;

   finally
      fConn.Connected := False;
      FreeAndNil(aQRY);

   end;
   {$ENDREGION}

end;

procedure TDaoVendas.prc_Delete_Pedido(const ANumeroPedido: Integer);
begin
   {$REGION 'prc_Delete_Pedido'}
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
           .Add('DELETE FROM pedidos_itens             ');
         aQRY.SQL
           .Add('WHERE numero_pedido =:parNumeroPedido ');

         aQRY.ParamByName('parNumeroPedido').AsInteger := ANumeroPedido;
         aQRY.ExecSQL;

         aQRY
           .Close;
         aQRY
           .SQL
             .Clear;
         aQRY.SQL
           .Add('DELETE FROM pedidos             ');
         aQRY.SQL
           .Add('WHERE numero_pedido =:parNumeroPedido ');

         aQRY.ParamByName('parNumeroPedido').AsInteger := ANumeroPedido;
         aQRY.ExecSQL;

         fConn.Commit;

      Except on
         E: Exception do
         begin
            fConn.Rollback;
            raise Exception.Create('Erro ao excluir o pedido. Verifique!' + e.Message);

         end;

      end;

   finally
      fConn.Connected := False;
      FreeAndNil(aQRY);

   end;
   {$ENDREGION}

end;

function TDaoVendas.fnc_GetById(const ACodigo: Integer): TVendas;

var
   LItens: TPedidosItens;

begin
   {$REGION 'fnc_GetById'}
   try
      Result := TVendas.Create;

      prc_CriarConexao;
      try
         aQRY
           .Close;
         aQRY
           .SQL
             .Clear;
         aQRY.SQL
           .Add('SELECT itens.id, pedido.numero_pedido, pedido.data_emissao, pedido.codigo_cliente, ');
         aQRY.SQL
           .Add('       cliente.nome, cliente.cidade, cliente.uf, itens.id, itens.quantidade,       ');
         aQRY.SQL
           .Add('       itens.valor_unitario, itens.valor_total, itens.codigo_produto,              ');
         aQRY.SQL
           .Add('        produto.codigo as codigo_produto, produto.descricao  ');
         aQRY.SQL
           .Add('FROM pedidos pedido                                                                ');
         aQRY.SQL
           .Add('INNER JOIN clientes cliente ON cliente.codigo = pedido.codigo_cliente              ');
         aQRY.SQL
           .Add('INNER JOIN pedidos_itens itens ON itens.numero_pedido = pedido.numero_pedido       ');
         aQRY.SQL
           .Add('INNER JOIN produtos produto ON produto.codigo = itens.codigo_produto                         ');
         aQRY.SQL
           .Add('WHERE pedido.numero_pedido  =:parNumero_Pedido                                     ');

         aQRY.ParamByName('parNumero_Pedido').AsInteger := ACodigo;
         aQRY.Open;

         if not aQRY.IsEmpty then
         begin
            //pedido
            Result.numero_pedido  := aQRY.FieldByName('numero_pedido').AsInteger;
            Result.data_emissao   := aQRY.FieldByName('data_emissao').AsDateTime;

            //cliente
            Result.codigo_cliente := aQRY.FieldByName('codigo_cliente').AsInteger;
            Result.nome_cliente   := aQRY.FieldByName('nome').AsString;
            Result.cidade         := aQRY.FieldByName('cidade').AsString;
            Result.uf             := aQRY.FieldByName('uf').AsString;

            //lista de itens
            Result.Itens := TObjectList<TPedidosItens>.Create;
            while not aQRY.Eof do
            begin
               LItens := TPedidosItens.Create;
               LItens.id              := aQRY.FieldByName('id').AsInteger;
               LItens.codigo_produto  := aQRY.FieldByName('codigo_produto').AsInteger;
               LItens.descricao       := aQRY.FieldByName('descricao').AsString;
               LItens.quantidade      := aQRY.FieldByName('quantidade').AsInteger;
               LItens.valor_unitario  := aQRY.FieldByName('valor_unitario').AsFloat;
               LItens.valor_total     := aQRY.FieldByName('valor_total').AsFloat;

               Result.Itens.Add(LItens);

               aQRY.Next;

            end;


         end;
         Except on
         E: Exception do
            raise Exception.Create('Erro ao pesquisar o pedido. Verifique!' + e.Message);
      end;
   finally
      fConn.Connected := False;
      FreeAndNil(aQRY);

   end;
   {$ENDREGION}

end;

function TDaoVendas.fnc_GetVendas: IVendas<TVendas>;
begin
   Result := Self;

end;

end.
