unit easy.pedidos.itens.model.vendas;

interface

type
  TPedidosItens = class

  private
    Fid: integer;
    Fnumero_pedido: integer;
    Fcodigo_produto: integer;
    Fquantidade: integer;
    Fvalor_unitario: double;
    Fvalor_total: double;
    Fdescricao: string;
    {private declarations}

  public
    {public declarations}
    property id: integer read Fid write Fid;
    property numero_pedido: integer read Fnumero_pedido write Fnumero_pedido;
    property codigo_produto: integer read Fcodigo_produto write Fcodigo_produto;
    property quantidade: integer read Fquantidade write Fquantidade;
    property valor_unitario: double read Fvalor_unitario write Fvalor_unitario;
    property valor_total: double read Fvalor_total write Fvalor_total;
    property descricao: string read Fdescricao write Fdescricao;

  end;

implementation

end.
