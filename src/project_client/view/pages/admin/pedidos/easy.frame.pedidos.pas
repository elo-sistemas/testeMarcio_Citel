unit easy.frame.pedidos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, easy.frame.pedidos.padrao, Vcl.ExtCtrls,
  Vcl.Imaging.pngimage, Vcl.StdCtrls, Vcl.ComCtrls, System.ImageList,
  Vcl.ImgList, Vcl.Buttons, Data.DB, Vcl.Grids, Vcl.DBGrids, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type

  TeasyFramePedidos = class(TeasyFramePedidosPadrao)
    pnlTop: TPanel;
    Label1: TLabel;
    pnlPedido: TPanel;
    Label2: TLabel;
    edtNumeroPedido: TEdit;
    dtpkDataEmissao: TDateTimePicker;
    Label3: TLabel;
    pnlCliente: TPanel;
    Label4: TLabel;
    edtCodigoCliente: TEdit;
    Label6: TLabel;
    edtNome: TEdit;
    edtCidade: TEdit;
    Label5: TLabel;
    edtUf: TEdit;
    pnlProdutos: TPanel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    edtCodigoProduto: TEdit;
    edtDescricao: TEdit;
    edtQuantidadeProduto: TEdit;
    edtValorUnitarioProduto: TEdit;
    Label10: TLabel;
    Label11: TLabel;
    edtTotal: TEdit;
    spbAtualizar: TSpeedButton;
    ImageList1: TImageList;
    dbgrPedido: TDBGrid;
    Label12: TLabel;
    pnlTotal: TPanel;
    Label13: TLabel;
    lblTotal: TLabel;
    ShapeDivCliente: TShape;
    ShapeDivProduto: TShape;
    sbpGravarPedido: TSpeedButton;
    spbPesquisar: TSpeedButton;
    spbDeletar: TSpeedButton;
    memPedidos: TFDMemTable;
    dtsoPedidos: TDataSource;
    memPedidoscodigo: TIntegerField;
    memPedidosdescricao: TStringField;
    memPedidosquantidade: TIntegerField;
    memPedidosvalor_total: TCurrencyField;
    memPedidosvalor_unitario: TCurrencyField;
    sbpNovoPedido: TSpeedButton;
    memPedidosid: TIntegerField;
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure edtCodigoProdutoExit(Sender: TObject);
    procedure edtValorUnitarioProdutoExit(Sender: TObject);
    procedure spbAtualizarClick(Sender: TObject);
    procedure sbpGravarPedidoClick(Sender: TObject);
    procedure spbPesquisarClick(Sender: TObject);
    procedure sbpNovoPedidoClick(Sender: TObject);
    procedure dbgrPedidoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure spbDeletarClick(Sender: TObject);
  private
    { Private declarations }

    //cllientes
    procedure prc_Pesquisar_Clientes;
    procedure prc_Gravar_Clientes;
    procedure prc_Update_Clientes;
    procedure prc_Delete_Clientes(const ACodigo: Integer);

    //produtos
    procedure prc_Pesquisar_Produtos;
    procedure prc_Gravar_Produtos;
    procedure prc_Update_Produtos;
    procedure prc_Delete_Produtos(const ACodigo: Integer);

    //vendas (emissão do pedido)
    procedure prc_Gravar_Pedidos;
    procedure prc_Alterar_Pedidos;

    function fnc_Calcular_Total(const AQuantidade: integer; const AValorUnitario: Currency): Currency;
    function fnc_Calcular_Total_Pedido: Currency;
    procedure prc_pesquisar_pedido;

  public
    { Public declarations }
    procedure prc_LimparCampos(const AControle: Integer);
    procedure prc_Configuracao_Inicial;

  end;

var
  easyFramePedidos: TeasyFramePedidos;

implementation

uses
  easy.pedidos.model.clientes,
  easy.pedidos.controllers.clientes,
  easy.pedidos.dao.clientes,

  easy.pedidos.model.produtos,
  easy.pedidos.controllers.produtos,
  easy.pedidos.dao.produtos,

  easy.pedidos.model.vendas,
  easy.pedidos.controllers.vendas,
  easy.pedidos.dao.vendas, System.Generics.Collections,
  easy.pedidos.itens.model.vendas;

{$R *.dfm}

procedure TeasyFramePedidos.edtValorUnitarioProdutoExit(Sender: TObject);

var
   LQuantidade: Integer;

   LValorUnitario,
   LTotal: Currency;

begin
  inherited;
   if (edtQuantidadeProduto.Text > '0') then
   begin
      if (edtValorUnitarioProduto.Text > '0') then
      begin
         LQuantidade    := StrToInt(edtQuantidadeProduto.Text);
         LValorUnitario := StrToCurrDef(edtValorUnitarioProduto.Text, 0);

         LTotal        := fnc_Calcular_Total(LQuantidade, LValorUnitario);
         edtTotal.Text := FormatFloat('#,##0.00', LTotal);

         spbAtualizar.Click;
      end;

   end;

end;

procedure TeasyFramePedidos.dbgrPedidoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);

var
   LController: TVendasControllers;

   LQuantidade,
   LValorUnitario: Double;

begin
   {$REGION 'dbgrPedidoKeyDown'}
   if (memPedidos.FieldByName('id').AsInteger > 0) then
   begin
      if Key = VK_DELETE then
      begin
         if Application.MessageBox('Confirma exclusão do item?', 'Confirmação', MB_YESNO + MB_ICONQUESTION) = IDYES then
         begin
            LController := TVendasControllers.Create(TDaoVendas.Create);
            LController.prc_Delete(memPedidos.FieldByName('id').AsInteger,
                                   StrToInt(edtNumeroPedido.Text) );
            spbPesquisar.Click;

            Application.MessageBox(
             'Item excluído com sucesso.',
             'Aviso',
            MB_OK or MB_ICONWARNING
             );

         end;

      end

      else
      begin
         if (SameText(dbgrPedido.SelectedField.FieldName, 'quantidade')) or
            (SameText(dbgrPedido.SelectedField.FieldName, 'valor_unitario')) then
         begin
            if Assigned(dbgrPedido.SelectedField) and
               ((Key = VK_TAB) or (Key = VK_RETURN)) then
            begin
               Key := 0;

               dbgrPedido.DataSource.DataSet.Edit;
               begin
                  dbgrPedido.DataSource.DataSet.Post;

                  LQuantidade    := memPedidosquantidade.AsFloat;
                  LValorUnitario := memPedidosvalor_unitario.AsFloat;

                  dbgrPedido.DataSource.DataSet.Edit;

                  dbgrPedido.Fields[5].AsFloat := LQuantidade * LValorUnitario;

               end;

               if dbgrPedido.SelectedIndex < dbgrPedido.Columns.Count - 1 then
                  dbgrPedido.SelectedIndex := dbgrPedido.SelectedIndex + 1

               else
               begin
                  dbgrPedido.DataSource.DataSet.Next;
                  dbgrPedido.SelectedIndex := 0;

               end;

            end;

         end;

      end;

   end;
   {$ENDREGION'}

end;

procedure TeasyFramePedidos.edtCodigoClienteExit(Sender: TObject);
begin
  inherited;
   if (edtCodigoCliente.Text <> EmptyStr) then
      prc_Pesquisar_Clientes;

end;

procedure TeasyFramePedidos.edtCodigoProdutoExit(Sender: TObject);
begin
  inherited;
   if (edtCodigoProduto.Text <> EmptyStr) then
      prc_Pesquisar_Produtos;

end;

function TeasyFramePedidos.fnc_Calcular_Total(const AQuantidade: integer;
  const AValorUnitario: Currency): Currency;
begin
   Result := (AQuantidade * AValorUnitario);

end;

function TeasyFramePedidos.fnc_Calcular_Total_Pedido: Currency;
var
   LTotal: Currency;

begin
   memPedidos.DisableControls;
   LTotal := 0;

   memPedidos.First;
   While(NOT(memPedidos.Eof) ) do
   begin
      LTotal := LTotal + memPedidos.FieldByName('valor_total').AsCurrency;
      memPedidos.Next;
   end;

   Result := LTotal;
   memPedidos.EnableControls;

end;

procedure TeasyFramePedidos.prc_Alterar_Pedidos;

var
   LController: TVendasControllers;
   LItens: TObjectList<TPedidosItens>;
   LItem: TPedidosItens;

   LValor: Double;

begin
   {$REGION 'prc_Alterar_Pedidos'}
   LItens  := TObjectList<TPedidosItens>.Create;
   LController := TVendasControllers.Create(TDaoVendas.Create);

   try
      // monta itens do grid/dataset
      memPedidos.First;
      while (NOT(memPedidos.Eof)) do
      begin
         LItem                := TPedidosItens.Create;
         LItem.id             := memPedidos.FieldByName('id').AsInteger;
         LItem.codigo_produto := memPedidos.FieldByName('codigo').AsInteger;
         LItem.quantidade     := memPedidos.FieldByName('quantidade').AsInteger;
         LItem.valor_unitario := memPedidos.FieldByName('valor_unitario').AsFloat;
         LItem.valor_total    := memPedidos.FieldByName('valor_total').AsFloat;

         LItens.Add(LItem);
         memPedidos.Next;

      end;

      LController.prc_Update(StrToInt(edtNumeroPedido.Text), LItens);

      Application.MessageBox(
          'Pedido gravado com sucesso.',
          'Aviso',
         MB_OK or MB_ICONWARNING
          );

   finally

   end;
   {$ENDREGION'}

end;

procedure TeasyFramePedidos.prc_Configuracao_Inicial;

begin
   memPedidos.Active := False ;
   prc_LimparCampos(0);

end;

procedure TeasyFramePedidos.prc_Delete_Clientes(const ACodigo: Integer);
var
   LController: TClientesController;

begin
   {$REGION 'prc_Delete_Clientes'}
   try
      LController := TClientesController.Create(TDaoClientes.Create);
      LController.prc_Delete(StrToInt(edtCodigoCliente.Text));

   finally

   end;
   {$ENDREGION'}

end;

procedure TeasyFramePedidos.prc_Delete_Produtos(const ACodigo: Integer);
var
   LController: TProdutosControllers;

begin
   {$REGION 'prc_Delete_Produtos'}
   try
      LController := TProdutosControllers.Create(TDaoProdutos.Create);
      LController.prc_Delete(StrToInt(edtCodigoProduto.Text));

   finally

   end;
   {$ENDREGION'}

end;

procedure TeasyFramePedidos.prc_Gravar_Clientes;
var
   LClientes: TClientes;
   LController: TClientesController;

begin
   {$REGION 'prc_Gravar_Clientes'}
   LClientes := TClientes.Create;
   try
      LClientes.Codigo := StrToIntDef(edtCodigoCliente.Text, 0);
      LClientes.Nome   := edtNome.Text;
      LClientes.Cidade := edtCidade.Text;
      LClientes.UF     := edtUF.Text;

      LController := TClientesController.Create(TDaoClientes.Create);
      LController.prc_Insert(LClientes);

   finally
      FreeAndNil(LClientes);

   end;
   {$ENDREGION'}

end;

procedure TeasyFramePedidos.prc_Gravar_Pedidos;
var
   LVendas: TVendas;
   LController: TVendasControllers;
   LItens: TObjectList<TPedidosItens>;
   LItem: TPedidosItens;

begin
   {$REGION 'prc_Gravar_Pedidos'}
   LVendas := TVendas.Create;
   LItens  := TObjectList<TPedidosItens>.Create;

   try
      LVendas.codigo_cliente := StrToIntDef(edtCodigoCliente.Text, 0);
      LVendas.data_emissao   := dtpkDataEmissao.DateTime;
      LVendas.valor_total    := StrToFloat(lblTotal.Caption);

      // monta itens do grid/dataset
      memPedidos.First;
      while (NOT(memPedidos.Eof)) do
      begin
         LItem := TPedidosItens.Create;
         LItem.codigo_produto := memPedidos.FieldByName('codigo').AsInteger;
         LItem.quantidade     := memPedidos.FieldByName('quantidade').AsInteger;
         LItem.valor_unitario := memPedidos.FieldByName('valor_unitario').AsFloat;
         LItem.valor_total    := memPedidos.FieldByName('valor_total').AsFloat;

         LItens.Add(LItem);
         memPedidos.Next;
      end;

      LController := TVendasControllers.Create(TDaoVendas.Create);
      LController.prc_Insert(LVendas, LItens);

      Application.MessageBox(
          'Pedido gravado com sucesso.',
          'Aviso',
         MB_OK or MB_ICONWARNING
          );

   finally
      FreeAndNil(LVendas);

   end;
   {$ENDREGION'}

end;

procedure TeasyFramePedidos.prc_Gravar_Produtos;
var
   LProdutos: TProdutos;
   LController: TProdutosControllers;

begin
   {$REGION 'prc_Gravar_Produtos'}
   LProdutos := TProdutos.Create;
   try
      LProdutos.Codigo := StrToIntDef(edtCodigoProduto.Text, 0);
      LProdutos.descricao   := edtDescricao.Text;
      LProdutos.preco_venda := 0.00; //passar o campo para o preço de venda

      LController := TProdutosControllers.Create(TDaoProdutos.Create);
      LController.prc_Insert(LProdutos);

   finally
      FreeAndNil(LProdutos);

   end;
   {$ENDREGION'}

end;

procedure TeasyFramePedidos.prc_LimparCampos(const AControle: integer);
var
   LContador: Integer;

begin
   {$REGION 'prc_LimparCampos'}
   if (AControle = 0) then
   begin
      for LContador := 0 to ComponentCount - 1 do
      begin
         if (Components[LContador] Is TCheckBox) then
            TCheckBox(Components[LContador]).Checked := False;

         if (Components[LContador] is TEdit) then
            TEdit(Components[LContador]).Text := EmptyStr;

         if (Components[LContador] is TComboBox) then
            TComboBox(Components[LContador]).ItemIndex := -1;

         if (Components[LContador] is TMemo) then
            TMemo(Components[LContador]).Text := EmptyStr;

         if (Components[LContador] is TEdit) then
            TEdit(Components[LContador]).Text := EmptyStr;

      end;
   end

   else
   begin
      edtCodigoProduto.Text        := EmptyStr;
      edtDescricao.Text            := EmptyStr;
      edtQuantidadeProduto.Text    := '0';
      edtValorUnitarioProduto.Text := '0';
      edtTotal.Text                := '0';

   end;
   {$ENDREGION}

end;

procedure TeasyFramePedidos.prc_Pesquisar_Clientes;
var
   LClientes: TClientes;
   LController: TClientesController;

begin
   {$REGION 'prc_Pesquisar_Clientes'}
   LController := TClientesController.Create(TDaoClientes.Create);
   LClientes    := TClientes.Create;

   try
      LClientes := LController.fnc_GetById(StrToInt(edtCodigoCliente.Text));
      if Assigned(LClientes) then
      begin
         edtNome.Text   := LClientes.Nome;
         edtCidade.Text := LClientes.Cidade;
         edtUF.Text     := LClientes.UF;
      end

      else
      begin
         prc_LimparCampos(0);
         edtCodigoCliente.SetFocus;

         Application.MessageBox(
           'Cliente não encontrado.',
           'Aviso',
           MB_OK or MB_ICONWARNING
         );

       end;

   finally
      FreeAndNil(LClientes);

   end;
   {$ENDREGION'}

end;

procedure TeasyFramePedidos.prc_pesquisar_pedido;
var
  LVendas: TVendas;
  LController: TVendasControllers;

begin
   {$REGION 'prc_pesquisar_pedido'}
   LController := TVendasControllers.Create(TDaoVendas.Create);
   LVendas     := LController.fnc_GetById(StrToIntDef(edtNumeroPedido.Text, 0));

   if Assigned(LVendas) then
   begin
      if (LVendas.codigo_cliente > 0) then
      begin
         edtCodigoCliente.Text := LVendas.codigo_cliente.ToString;
         edtNome.Text          := LVendas.nome_Cliente;
         edtCidade.Text        := LVendas.cidade;
         edtUf.Text            := LVendas.uf;

         dtpkDataEmissao.Date  := LVendas.data_emissao;
         lblTotal.Caption      := FloatToStr(LVendas.valor_total);

         if (NOT(memPedidos.Active)) then
            memPedidos.Active := True;

         memPedidos.EmptyDataSet;

         for var Item in LVendas.Itens do
         begin
           memPedidos.Append;
           memPedidos.FieldByName('id').AsInteger           := Item.id;
           memPedidos.FieldByName('codigo').AsInteger       := Item.codigo_produto;
           memPedidos.FieldByName('descricao').AsString     := Item.descricao;
           memPedidos.FieldByName('quantidade').AsFloat     := Item.quantidade;
           memPedidos.FieldByName('valor_unitario').AsFloat := Item.valor_unitario;
           memPedidos.FieldByName('valor_total').AsFloat    := Item.valor_total;
           memPedidos.Post;
         end;

         lblTotal.Caption := FormatFloat('#,##0.00', fnc_Calcular_Total_Pedido);

      end

      else
      begin
         prc_Configuracao_Inicial;
         Application.MessageBox(
           'Pedido não encontrado.',
           'Aviso',
           MB_OK or MB_ICONWARNING
         );

      end;

   end;
   {$ENDREGION'}

end;

procedure TeasyFramePedidos.prc_Pesquisar_Produtos;
var
   LProdutos: TProdutos;
   LController: TProdutosControllers;

begin
   {$REGION 'prc_Pesquisar_Produtos'}
   LController := TProdutosControllers.Create(TDaoProdutos.Create);
   LProdutos    := TProdutos.Create;

   try
      LProdutos := LController.fnc_GetById(StrToInt(edtCodigoProduto.Text));
      if Assigned(LProdutos) then
         edtDescricao.Text   := LProdutos.descricao

      else
      begin
         prc_LimparCampos(0);
         edtCodigoProduto.SetFocus;

         Application.MessageBox(
           'Produto não encontrado.',
           'Aviso',
           MB_OK or MB_ICONWARNING
         );

       end;

   finally
      FreeAndNil(LProdutos);

   end;
   {$ENDREGION'}

end;

procedure TeasyFramePedidos.prc_Update_Clientes;
var
   LClientes: TClientes;
   LController: TClientesController;

begin
   {$REGION 'prc_Update_Clientes'}
   LClientes := TClientes.Create;
   try
      LClientes.Codigo := StrToIntDef(edtCodigoCliente.Text, 0);
      LClientes.Nome   := edtNome.Text;
      LClientes.Cidade := edtCidade.Text;
      LClientes.UF     := edtUF.Text;

      LController := TClientesController.Create(TDaoClientes.Create);
      LController.prc_Update(LClientes);

   finally
      FreeAndNil(LClientes);

   end;
   {$ENDREGION'}

end;

procedure TeasyFramePedidos.prc_Update_Produtos;
var
   LProdutos: TProdutos;
   LController: TProdutosControllers;

begin
   {$REGION 'prc_Update_Produtos'}
   LProdutos := TProdutos.Create;
   try
      LProdutos.Codigo := StrToIntDef(edtCodigoProduto.Text, 0);
      LProdutos.descricao   := edtdescricao.Text;
      LProdutos.preco_venda := 0.00; //colocar o campo para o update

      LController := TProdutosControllers.Create(TDaoProdutos.Create);
      LController.prc_Update(LProdutos);

   finally
      FreeAndNil(LProdutos);

   end;
   {$ENDREGION'}

end;

procedure TeasyFramePedidos.sbpGravarPedidoClick(Sender: TObject);
begin
  inherited;
   if (memPedidos.RecordCount > 0) then
   begin
      if (edtNumeroPedido.Text > '0') then
         prc_Alterar_Pedidos

     else
        prc_Gravar_Pedidos;

   end;

end;

procedure TeasyFramePedidos.sbpNovoPedidoClick(Sender: TObject);
begin
  inherited;
   prc_Configuracao_Inicial;
   edtCodigoCliente.SetFocus;

end;

procedure TeasyFramePedidos.spbAtualizarClick(Sender: TObject);

var
  LValor: String;

begin
   {$REGION 'spbAtualizarClick'}
   LValor := Trim(edtTotal.Text);
   LValor := StringReplace(LValor, '.', '', [rfReplaceAll]);

   if (NOT(memPedidos.Active) ) then
      memPedidos.Active := True;

   if (edtCodigoProduto.Text > '0') then
   begin
      memPedidos.Append;
      memPedidos.FieldByName('codigo').AsString           := edtCodigoProduto.Text;
      memPedidos.FieldByName('descricao').AsString        := edtDescricao.Text;
      memPedidos.FieldByName('quantidade').AsInteger      := StrToInt(edtQuantidadeProduto.Text);
      memPedidos.FieldByName('valor_unitario').AsCurrency := StrToCurrDef(edtValorUnitarioProduto.Text,0);
      memPedidos.FieldByName('valor_total').AsFloat       := StrToFloat(LValor);
   end

   else
   begin
      memPedidos.Edit;
      memPedidos.FieldByName('codigo').AsString           := dbgrPedido.Fields[1].AsString;
      memPedidos.FieldByName('descricao').AsString        := dbgrPedido.Fields[2].AsString;
      memPedidos.FieldByName('quantidade').AsInteger      := StrToInt(dbgrPedido.Fields[3].AsString);
      memPedidos.FieldByName('valor_unitario').AsCurrency := StrToCurrDef(dbgrPedido.Fields[4].AsString,0);

   end;
   memPedidos.Post;

   lblTotal.Caption := FormatFloat('#,##0.00', fnc_Calcular_Total_Pedido);

   prc_LimparCampos(1);

   edtCodigoProduto.SetFocus;

  inherited;
  {$ENDREGION'}

end;

procedure TeasyFramePedidos.spbDeletarClick(Sender: TObject);
var
   LController: TVendasControllers;

begin
   {$REGION 'spbDeletarClick'}
   if (edtNumeroPedido.Text > '0') then
   begin
      spbPesquisar.Click;
      if (memPedidos.RecordCount > 0) then
      begin
         if Application.MessageBox('Confirma exclusão do pedido e todos os itens do pedido?', 'Confirmação', MB_YESNO + MB_ICONQUESTION) = IDYES then
         begin
            LController := TVendasControllers.Create(TDaoVendas.Create);
            LController.prc_Delete_Pedido(StrToInt(edtNumeroPedido.Text) );
            prc_Configuracao_Inicial;

            Application.MessageBox(
             'Pedido excluído com sucesso.',
             'Aviso',
            MB_OK or MB_ICONWARNING
             );

             lblTotal.Caption := '0,00';

         end;

      end

   end

   else
   begin
      Application.MessageBox(
         'Digite um número de pedido válido.',
         'Aviso',
         MB_OK or MB_ICONWARNING
         );
   end;
   {$ENDREGION'}

end;

procedure TeasyFramePedidos.spbPesquisarClick(Sender: TObject);
begin
  inherited;
   if (edtNumeroPedido.Text > '0') then
      prc_Pesquisar_Pedido

   else
   begin
      Application.MessageBox(
          'Digite um número de pedido válido.',
          'Aviso',
         MB_OK or MB_ICONWARNING
          );
   end;

end;

end.
