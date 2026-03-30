unit easy.pedidos.interfaces.produtos;

interface

uses
  easy.pedidos.model.produtos;

type
  IProdutos<T> = interface
     ['{49B98F71-CCC3-42C2-9CAD-035BCD045F2E}']
     procedure prc_Insert(const AEntidade: T);
     procedure prc_Update(const AEntidade: T);
     procedure prc_Delete(const ACodigo: Integer);
     function fnc_GetById(const ACodigo: Integer): TProdutos;

     function fnc_GetProduto: IProdutos<T>;

  end;

implementation

end.
