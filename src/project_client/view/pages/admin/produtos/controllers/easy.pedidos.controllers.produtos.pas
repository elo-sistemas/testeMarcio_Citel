unit easy.pedidos.controllers.produtos;

interface


uses
  easy.pedidos.model.produtos,
  easy.pedidos.dao.produtos;

type
  TProdutosControllers = class

  private
    {private declarations}
    FDAOProdutos: TDaoProdutos;

  public
    {public declarations}
    constructor Create(ADAOProdutos: TDaoProdutos);

    procedure prc_Insert(const AEntidade: TProdutos);
    procedure prc_Update(const AEntidade: TProdutos);
    procedure prc_Delete(const ACodigo: Integer);
    function fnc_GetById(const ACodigo: Integer): TProdutos;

  end;

implementation

{ TProdutosControllers }

constructor TProdutosControllers.Create(ADAOProdutos: TDaoProdutos);
begin
   FDAOProdutos := ADAOProdutos;

end;

function TProdutosControllers.fnc_GetById(const ACodigo: Integer): TProdutos;
begin
   Result := FDAOProdutos.fnc_GetById(ACodigo);

end;

procedure TProdutosControllers.prc_Delete(const ACodigo: Integer);
begin
   FDAOProdutos.prc_Delete(ACodigo);

end;

procedure TProdutosControllers.prc_Insert(const AEntidade: TProdutos);
begin
   if AEntidade.Codigo = 0 then
      FDAOProdutos.prc_Insert(AEntidade)

end;

procedure TProdutosControllers.prc_Update(const AEntidade: TProdutos);
begin
   if AEntidade.Codigo > 0 then
      FDAOProdutos.prc_Update(AEntidade)

end;

end.
