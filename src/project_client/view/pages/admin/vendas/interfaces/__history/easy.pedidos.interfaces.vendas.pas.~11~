unit easy.pedidos.interfaces.vendas;

interface

uses
  easy.pedidos.model.vendas,
  easy.pedidos.itens.model.vendas,
  System.Generics.Collections;

type
  IVendas<T> = interface
     ['{E3BD30A5-A057-40C6-8611-E5230EB40212}']

     procedure prc_Insert(const AEntidade: T; const Itens: TObjectList<TPedidosItens>);
     procedure prc_Update(const ANumeroPedido: integer; const Itens: TObjectList<TPedidosItens>);
     procedure prc_Delete(const ACodigo, ANumeroPedido: Integer);
     procedure prc_Delete_Pedido(const ANumeroPedido: Integer);
     function fnc_GetById(const ACodigo: Integer): TVendas;

     function fnc_GetVendas: IVendas<T>;

  end;

implementation

end.
