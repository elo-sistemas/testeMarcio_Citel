program easyPedidos;

uses
  Vcl.Forms,
  easy.view.pedidos.menu.principal in '..\view\pages\admin\easy.view.pedidos.menu.principal.pas' {easyViewPedidosMenuPrincipal},
  easy.frame.pedidos.padrao in '..\view\pages\templates\easy.frame.pedidos.padrao.pas' {easyFramePedidosPadrao: TFrame},
  easy.frame.pedidos in '..\view\pages\admin\pedidos\easy.frame.pedidos.pas' {easyFramePedidos: TFrame},
  uFrameManager in '..\..\..\utils\uFrameManager.pas',
  uFunctions in '..\..\..\utils\uFunctions.pas',
  easy.pedidos.interfaces.clientes in '..\view\pages\admin\pedidos\interfaces\easy.pedidos.interfaces.clientes.pas',
  easy.pedidos.model.clientes in '..\view\pages\admin\pedidos\model\easy.pedidos.model.clientes.pas',
  easy.pedidos.dao.clientes in '..\view\pages\admin\pedidos\dao\easy.pedidos.dao.clientes.pas',
  easy.pedidos.model.produtos in '..\view\pages\admin\produtos\model\easy.pedidos.model.produtos.pas',
  easy.pedidos.controllers.clientes in '..\view\pages\admin\pedidos\controllers\easy.pedidos.controllers.clientes.pas',
  easy.pedidos.interfaces.produtos in '..\view\pages\admin\produtos\interfaces\easy.pedidos.interfaces.produtos.pas',
  easy.pedidos.dao.produtos in '..\view\pages\admin\produtos\dao\easy.pedidos.dao.produtos.pas',
  easy.pedidos.controllers.produtos in '..\view\pages\admin\produtos\controllers\easy.pedidos.controllers.produtos.pas',
  easy.pedidos.model.vendas in '..\view\pages\admin\vendas\model\easy.pedidos.model.vendas.pas',
  easy.pedidos.interfaces.vendas in '..\view\pages\admin\vendas\interfaces\easy.pedidos.interfaces.vendas.pas',
  easy.pedidos.dao.vendas in '..\view\pages\admin\vendas\dao\easy.pedidos.dao.vendas.pas',
  easy.pedidos.controllers.vendas in '..\view\pages\admin\vendas\controllers\easy.pedidos.controllers.vendas.pas',
  easy.pedidos.itens.model.vendas in '..\view\pages\admin\vendas\model\easy.pedidos.itens.model.vendas.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TeasyViewPedidosMenuPrincipal, easyViewPedidosMenuPrincipal);
  Application.Run;
end.
