unit easy.pedidos.controllers.clientes;

interface

uses
  easy.pedidos.model.clientes,
  easy.pedidos.dao.clientes;

type
  TClientesController = class

  private
    {private declarations}
    FDAOClientes: TDaoClientes;

  public
    {public declarations}
    constructor Create(ADAOClientes: TDaoClientes);

    procedure prc_Insert(const AEntidade: TClientes);
    procedure prc_Update(const AEntidade: TClientes);
    procedure prc_Delete(const ACodigo: Integer);
    function fnc_GetById(const ACodigo: Integer): TClientes;

  end;


implementation

{ TClientesController }

constructor TClientesController.Create(ADAOClientes: TDaoClientes);
begin
   FDAOClientes := ADAOClientes;

end;

function TClientesController.fnc_GetById(const ACodigo: Integer): TClientes;
begin
   Result := FDAOClientes.fnc_GetById(ACodigo);

end;

procedure TClientesController.prc_Delete(const ACodigo: Integer);
begin
   FDAOClientes.prc_Delete(ACodigo);

end;

procedure TClientesController.prc_Insert(const AEntidade: TClientes);
begin
   if AEntidade.Codigo = 0 then
      FDAOClientes.prc_Insert(AEntidade)

end;

procedure TClientesController.prc_Update(const AEntidade: TClientes);
begin
   if AEntidade.Codigo > 0 then
      FDAOClientes.prc_Update(AEntidade);

end;

end.
