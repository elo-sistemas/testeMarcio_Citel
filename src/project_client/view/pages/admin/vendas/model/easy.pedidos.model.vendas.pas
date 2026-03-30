unit easy.pedidos.model.vendas;

interface

uses
  easy.pedidos.itens.model.vendas,
  System.Generics.Collections;

type
  TVendas = class

    private
    Fnumero_pedido: integer;
    Fcodigo_cliente: integer;
    Fvalor_total: double;
    Fdata_emissao: TDateTime;
    Fnome_Cliente: string;
    Fcidade: string;
    Fuf: string;
    Fcodigo_produto: integer;
    Fdescricao: string;
    {private declarations}

    public
      {public declarations}
      Itens: TObjectList<TPedidosItens>;

      constructor Create;
      destructor Destroy; override;

      property numero_pedido: integer read Fnumero_pedido write Fnumero_pedido;
      property codigo_cliente: integer read Fcodigo_cliente write Fcodigo_cliente;
      property data_emissao: TDateTime read Fdata_emissao write Fdata_emissao;
      property valor_total: double read Fvalor_total write Fvalor_total;

      property nome_Cliente: string read Fnome_Cliente write Fnome_Cliente;
      property cidade: string read Fcidade write Fcidade;
      property uf: string read Fuf write Fuf;

  end;

implementation

{ TVendas }

constructor TVendas.Create;
begin
   Itens := TObjectList<TPedidosItens>.Create;

end;

destructor TVendas.Destroy;
begin
   Itens.Free;
  inherited;
end;

end.
