unit easy.pedidos.interfaces.clientes;

interface

uses
  easy.pedidos.model.clientes;

type
  IClientes<T> = interface
     ['{AABADDDC-5B68-4092-8C97-800051F5074C}']
     procedure prc_Insert(const AEntidade: T);
     procedure prc_Update(const AEntidade: T);
     procedure prc_Delete(const ACodigo: Integer);
     function fnc_GetById(const ACodigo: Integer): TClientes;

     function fnc_GetCliente: IClientes<T>;
  end;

implementation

end.
