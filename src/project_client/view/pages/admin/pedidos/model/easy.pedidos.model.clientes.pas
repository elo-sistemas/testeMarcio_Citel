unit easy.pedidos.model.clientes;

interface

type
  TClientes = class
     private
    Fcodigo: integer;
    Fnome: string;
    Fcidade: string;
    Fuf: string;
       {private declarations}

     public
       {public declarations}
       property codigo: integer read Fcodigo write Fcodigo;
       property nome: string read Fnome write Fnome;
       property cidade: string read Fcidade write Fcidade;
       property uf: string read Fuf write Fuf;
  end;

implementation

end.
