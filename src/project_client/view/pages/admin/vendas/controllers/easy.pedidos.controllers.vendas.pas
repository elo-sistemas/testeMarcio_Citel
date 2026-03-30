unit easy.pedidos.controllers.vendas;

interface

uses
  easy.pedidos.model.vendas,
  easy.pedidos.dao.vendas,
  easy.pedidos.itens.model.vendas,
  System.Generics.Collections;

type
  TVendasControllers = class

  private
    {private declarations}
    FDAOVendas: TDaoVendas;

  public
    {public declarations}
    constructor Create(ADAOVendas: TDaoVendas);
    procedure prc_Insert(const AEntidade: TVendas; Itens: TObjectList<TPedidosItens>);
    procedure prc_Delete(const ACodigo, ANumeroPedido: Integer);
    procedure prc_Delete_Pedido(const ANumeroPedido: Integer);
    procedure prc_Update(const ANumeroPedido: integer; const Itens: TObjectList<TPedidosItens>);

    function fnc_GetById(const ACodigo: Integer): TVendas;

  end;

implementation

{ TVendasControllers }

constructor TVendasControllers.Create(ADAOVendas: TDaoVendas);
begin
   FDAOVendas := ADAOVendas;

end;

function TVendasControllers.fnc_GetById(const ACodigo: Integer): TVendas;
begin
   Result := FDAOVendas.fnc_GetById(ACodigo);

end;

procedure TVendasControllers.prc_Delete(const ACodigo, ANumeroPedido: Integer);
begin
   FDAOVendas.prc_Delete(ACodigo, ANumeroPedido);

end;

procedure TVendasControllers.prc_Delete_Pedido(const ANumeroPedido: Integer);
begin
   FDAOVendas.prc_Delete_Pedido(ANumeroPedido);

end;

procedure TVendasControllers.prc_Insert(const AEntidade: TVendas; Itens: TObjectList<TPedidosItens>);
begin
   if AEntidade.numero_pedido = 0 then
      FDAOVendas.prc_Insert(AEntidade, itens);

end;

procedure TVendasControllers.prc_Update(const ANumeroPedido: integer;
  const Itens: TObjectList<TPedidosItens>);
begin
   FDAOVendas.prc_Update(ANumeroPedido, itens);

end;

end.
