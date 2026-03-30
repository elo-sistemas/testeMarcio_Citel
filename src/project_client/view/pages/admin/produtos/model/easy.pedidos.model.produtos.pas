unit easy.pedidos.model.produtos;

interface
type
  TProdutos = class
     private
    Fcodigo: integer;
    Fdescricao: string;
    Fpreco_venda: double;
       {private declarations}

     public
       {public declarations}
       property codigo: integer read Fcodigo write Fcodigo;
       property descricao: string read Fdescricao write Fdescricao;
       property preco_venda: double read Fpreco_venda write Fpreco_venda;

  end;

implementation

end.
