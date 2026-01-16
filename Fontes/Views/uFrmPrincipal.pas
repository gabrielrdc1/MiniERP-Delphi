unit uFrmPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.ExtCtrls,
  Data.DB, Vcl.Grids, Vcl.DBGrids, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.ExtDlgs, Vcl.Imaging.jpeg, Vcl.Menus;

type
  TFrmPrincipal = class(TForm)
    PageControl1: TPageControl;
    tsListagem: TTabSheet;
    tsCadastro: TTabSheet;
    dbgProdutos: TDBGrid;
    qryProdutos: TFDQuery;
    dsProdutos: TDataSource;
    imgProduto: TImage;
    dlgFoto: TOpenPictureDialog;
    pnlRodapeListagem: TPanel;
    lblPesquisa: TLabel;
    edtPesquisa: TEdit;
    btnPesquisar: TButton;
    cbxFiltro: TComboBox;
    shpLegendaRed: TShape;
    lblLegRed: TLabel;
    shpLegendaYellow: TShape;
    lblLegYellow: TLabel;
    pmGrid: TPopupMenu;
    DuplicarProduto1: TMenuItem;
    ExportarparaCSV1: TMenuItem;
    dlgSave: TSaveDialog;
    shpLegendaGreen: TShape;
    lblLegGreen: TLabel;
    pnlAcoes: TPanel;
    btnExcluirLista: TButton;
    btnEditar: TButton;
    btnNovo: TButton;
    pnlBotoesCad: TPanel;
    btnGravar: TButton;
    btnCancelar: TButton;
    gbIdentificacao: TGroupBox;
    lblID: TLabel;
    edtID: TEdit;
    lblNome: TLabel;
    edtNome: TEdit;
    lblObs: TLabel;
    memObs: TMemo;
    lblData: TLabel;
    dtpCadastro: TDateTimePicker;
    gbValores: TGroupBox;
    lblPreco: TLabel;
    edtPreco: TEdit;
    lblEstoque: TLabel;
    edtEstoque: TEdit;
    gbFoto: TGroupBox;
    btnCarregarFoto: TButton;
    btnLimparFoto: TButton;
    pnlStatusCadastro: TPanel;
    lblStatusCadastro: TLabel;
    procedure btnNovoClick(Sender: TObject);
    procedure btnPesquisarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbgProdutosDblClick(Sender: TObject);
    procedure btnGravarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCarregarFotoClick(Sender: TObject);
    procedure btnLimparFotoClick(Sender: TObject);
    procedure btnClonarClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure btnExcluirListaClick(Sender: TObject);
    procedure dbgProdutosDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure ExportarparaCSV1Click(Sender: TObject);
    procedure edtPesquisaKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure edtPrecoChange(Sender: TObject);
    procedure imgProdutoDblClick(Sender: TObject);
  private
    procedure CarregarDadosParaEdicao;
    procedure AtualizarGrid;
    procedure ExportarDatasetParaCSV(DataSet: TDataSet; CaminhoArquivo: String);
    procedure ConfigurarLayoutCadastro(Editando: Boolean);
  public
  end;

var
  FrmPrincipal: TFrmPrincipal;

implementation

{$R *.dfm}

uses uDmDados, untFuncoes;

procedure TFrmPrincipal.ConfigurarLayoutCadastro(Editando: Boolean);
begin
  if Editando then
  begin
    pnlStatusCadastro.Color := $00C8E6FF;
    lblStatusCadastro.Font.Color := $00004080;
    lblStatusCadastro.Caption := 'EDITANDO: ' + qryProdutos.FieldByName('NOME').AsString;

    btnGravar.Caption := 'Salvar Alterações';
    btnGravar.Width := 150;
  end else
  begin
    pnlStatusCadastro.Color := $00E2F0D9;
    lblStatusCadastro.Font.Color := $00385723;
    lblStatusCadastro.Caption := 'NOVO CADASTRO';

    btnGravar.Caption := 'Cadastrar';
    btnGravar.Width := 150;
  end;
end;

procedure TFrmPrincipal.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = #13) and (ActiveControl <> btnGravar) and (ActiveControl <> btnPesquisar) and (ActiveControl <> memObs) then
  begin
    Key := #0;
    Perform(WM_NEXTDLGCTL, 0, 0);
  end;
end;

procedure TFrmPrincipal.FormShow(Sender: TObject);
var
  I: Integer;
begin
  AtualizarGrid;
  cbxFiltro.ItemIndex := 0;

  for I := 0 to PageControl1.PageCount - 1 do
    PageControl1.Pages[I].TabVisible := False;

  PageControl1.ActivePageIndex := 0;
end;

procedure TFrmPrincipal.imgProdutoDblClick(Sender: TObject);
var
  FrmZoom: TForm;
  ImgZoom: TImage;
begin
  if (imgProduto.Picture.Graphic = nil) or (imgProduto.Picture.Graphic.Empty) then
    Exit;

  FrmZoom := TForm.Create(nil);
  try
    FrmZoom.Caption := 'Visualização da Foto';
    FrmZoom.Position := poScreenCenter;
    FrmZoom.Width := 800;
    FrmZoom.Height := 600;
    ImgZoom := TImage.Create(FrmZoom);
    ImgZoom.Parent := FrmZoom;
    ImgZoom.Align := alClient;
    ImgZoom.Stretch := True;
    ImgZoom.Proportional := True;
    ImgZoom.Center := True;

    ImgZoom.Picture.Assign(imgProduto.Picture);

    FrmZoom.ShowModal;
  finally
    FrmZoom.Free;
  end;
end;

procedure TFrmPrincipal.AtualizarGrid;
begin
  qryProdutos.Close;
  qryProdutos.SQL.Text := 'SELECT * FROM PRODUTOS ORDER BY ID';
  qryProdutos.Open;
end;

procedure TFrmPrincipal.btnPesquisarClick(Sender: TObject);
begin
  qryProdutos.Close;

  if Trim(edtPesquisa.Text) = '' then
  begin
    qryProdutos.SQL.Text := 'SELECT * FROM PRODUTOS ORDER BY ID';
    qryProdutos.Open;
    Exit;
  end;

  case cbxFiltro.ItemIndex of
    0: qryProdutos.SQL.Text := 'SELECT * FROM PRODUTOS WHERE NOME LIKE ' + QuotedStr('%' + edtPesquisa.Text + '%') + ' ORDER BY NOME';
    1:
    begin
      if StrToIntDef(edtPesquisa.Text, -1) = -1 then
      begin
        ShowMessage('Para buscar por Código, digite apenas números.');
        edtPesquisa.SetFocus;
        Exit;
      end;
      qryProdutos.SQL.Text := 'SELECT * FROM PRODUTOS WHERE ID = ' + edtPesquisa.Text;
    end;
  end;
  qryProdutos.Open;
end;

procedure TFrmPrincipal.btnNovoClick(Sender: TObject);
begin
  TFuncoes.LimparCampos(gbIdentificacao);
  TFuncoes.LimparCampos(gbValores);
  memObs.Clear;
  imgProduto.Picture := nil;

  edtID.Clear;
  dtpCadastro.Date := Date;

  ConfigurarLayoutCadastro(False);

  PageControl1.ActivePageIndex := 1;
  edtNome.SetFocus;
end;

procedure TFrmPrincipal.btnEditarClick(Sender: TObject);
begin
  if qryProdutos.IsEmpty then
  begin
    ShowMessage('Selecione um produto para editar.');
    Exit;
  end;

  CarregarDadosParaEdicao;

  ConfigurarLayoutCadastro(True);

  PageControl1.ActivePageIndex := 1;
end;

procedure TFrmPrincipal.btnClonarClick(Sender: TObject);
begin
  if qryProdutos.IsEmpty then
  begin
    ShowMessage('Selecione um produto para duplicar.');
    Exit;
  end;

  CarregarDadosParaEdicao;
  edtID.Clear;
  edtNome.Text := edtNome.Text + ' (Cópia)';
  dtpCadastro.Date := Date;

  ConfigurarLayoutCadastro(False);
  lblStatusCadastro.Caption := 'DUPLICANDO PRODUTO';

  PageControl1.ActivePageIndex := 1;
  edtNome.SetFocus;
  edtNome.SelectAll;
end;

procedure TFrmPrincipal.btnExcluirListaClick(Sender: TObject);
var
  IDParaDeletar: Integer;
begin
  if qryProdutos.IsEmpty then
  begin
    ShowMessage('Selecione um produto para excluir.');
    Exit;
  end;

  if MessageDlg('Tem certeza que deseja excluir o produto "' + qryProdutos.FieldByName('NOME').AsString + '"?',
     mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    IDParaDeletar := qryProdutos.FieldByName('ID').AsInteger;
    DmDados.FDTransacao.StartTransaction;
    try
      DmDados.FDConexao.ExecSQL('DELETE FROM PRODUTOS WHERE ID = :ID', [IDParaDeletar]);
      DmDados.FDTransacao.Commit;
      ShowMessage('Produto excluído!');
      AtualizarGrid;
    except
      on E: Exception do
      begin
        DmDados.FDTransacao.Rollback;
        ShowMessage('Erro ao excluir: ' + E.Message);
      end;
    end;
  end;
end;

procedure TFrmPrincipal.ExportarparaCSV1Click(Sender: TObject);
begin
  if qryProdutos.IsEmpty then
  begin
    ShowMessage('Não há dados para exportar.');
    Exit;
  end;
  if dlgSave.Execute then
    ExportarDatasetParaCSV(qryProdutos, dlgSave.FileName);
end;

procedure TFrmPrincipal.ExportarDatasetParaCSV(DataSet: TDataSet; CaminhoArquivo: String);
var
  Lista: TStringList;
  Linha: String;
  i: Integer;
  Bookmark: TBookmark;
begin
  Lista := TStringList.Create;
  Bookmark := DataSet.GetBookmark;
  DataSet.DisableControls;
  try
    Linha := '';
    for i := 0 to DataSet.FieldCount - 1 do
      Linha := Linha + DataSet.Fields[i].DisplayLabel + ';';
    Lista.Add(Linha);

    DataSet.First;
    while not DataSet.Eof do
    begin
      Linha := '';
      for i := 0 to DataSet.FieldCount - 1 do
        Linha := Linha + DataSet.Fields[i].AsString + ';';
      Lista.Add(Linha);
      DataSet.Next;
    end;
    Lista.SaveToFile(CaminhoArquivo);
    ShowMessage('Exportado com sucesso!');
  finally
    DataSet.GotoBookmark(Bookmark);
    DataSet.EnableControls;
    Lista.Free;
  end;
end;

procedure TFrmPrincipal.dbgProdutosDblClick(Sender: TObject);
begin
  btnEditarClick(Sender);
end;

procedure TFrmPrincipal.dbgProdutosDrawColumnCell(Sender: TObject; const Rect: TRect;
  DataCol: Integer; Column: TColumn; State: TGridDrawState);
var
  Estoque: Double;
begin
  Estoque := qryProdutos.FieldByName('ESTOQUE').AsFloat;

  if Estoque <= 0 then
    TDBGrid(Sender).Canvas.Brush.Color := $00BFBFFF
  else if Estoque < 10 then
    TDBGrid(Sender).Canvas.Brush.Color := $00B7FFFF
  else
    TDBGrid(Sender).Canvas.Brush.Color := $00B8F4B8;

  if (gdSelected in State) then
  begin
    TDBGrid(Sender).Canvas.Brush.Color := clHighlight;
    TDBGrid(Sender).Canvas.Font.Color := clHighlightText;
  end
  else
    TDBGrid(Sender).Canvas.Font.Color := clBlack;

  TDBGrid(Sender).DefaultDrawColumnCell(Rect, DataCol, Column, State);
end;

procedure TFrmPrincipal.edtPesquisaKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    Key := #0;
    btnPesquisar.Click;
  end;
end;

procedure TFrmPrincipal.edtPrecoChange(Sender: TObject);
begin
  TFuncoes.FormatarMoeda(edtPreco);
end;

procedure TFrmPrincipal.CarregarDadosParaEdicao;
begin
  edtID.Text      := qryProdutos.FieldByName('ID').AsString;
  edtNome.Text    := qryProdutos.FieldByName('NOME').AsString;
  edtPreco.Text   := FormatFloat('0.00', qryProdutos.FieldByName('PRECO').AsFloat);
  edtEstoque.Text := qryProdutos.FieldByName('ESTOQUE').AsString;

  memObs.Lines.Text := qryProdutos.FieldByName('OBSERVACAO').AsString;

  if not qryProdutos.FieldByName('DATA_CADASTRO').IsNull then
    dtpCadastro.Date := qryProdutos.FieldByName('DATA_CADASTRO').AsDateTime
  else
    dtpCadastro.Date := Date;

  TFuncoes.CarregarImagem(qryProdutos.FieldByName('FOTO'), imgProduto);
end;

procedure TFrmPrincipal.btnCarregarFotoClick(Sender: TObject);
begin
  if dlgFoto.Execute then
    imgProduto.Picture.LoadFromFile(dlgFoto.FileName);
end;

procedure TFrmPrincipal.btnLimparFotoClick(Sender: TObject);
begin
  imgProduto.Picture := nil;
end;

procedure TFrmPrincipal.btnGravarClick(Sender: TObject);
var
  SQL: String;
  vPreco, vEstoque: Double;
begin
  if Trim(edtNome.Text) = '' then
  begin
    ShowMessage('O Nome é obrigatório!');
    edtNome.SetFocus;
    Exit;
  end;

  if not TryStrToFloat(edtPreco.Text, vPreco) then
  begin
    ShowMessage('Preço inválido.');
    edtPreco.SetFocus;
    Exit;
  end;

  if not TryStrToFloat(edtEstoque.Text, vEstoque) then
  begin
    ShowMessage('Estoque inválido.');
    edtEstoque.SetFocus;
    Exit;
  end;

  if edtID.Text = '' then
    SQL := 'INSERT INTO PRODUTOS (NOME, PRECO, ESTOQUE, FOTO, OBSERVACAO, DATA_CADASTRO) VALUES (:NOME, :PRECO, :ESTOQUE, :FOTO, :OBS, :DATA)'
  else
    SQL := 'UPDATE PRODUTOS SET NOME = :NOME, PRECO = :PRECO, ESTOQUE = :ESTOQUE, FOTO = :FOTO, OBSERVACAO = :OBS, DATA_CADASTRO = :DATA WHERE ID = :ID';

  DmDados.FDTransacao.StartTransaction;
  try
    qryProdutos.Close;
    qryProdutos.SQL.Text := SQL;

    qryProdutos.ParamByName('NOME').AsString    := edtNome.Text;
    qryProdutos.ParamByName('PRECO').AsFloat    := vPreco;
    qryProdutos.ParamByName('ESTOQUE').AsFloat  := vEstoque;
    qryProdutos.ParamByName('OBS').AsString     := memObs.Lines.Text;
    qryProdutos.ParamByName('DATA').AsDate      := dtpCadastro.Date;

    TFuncoes.SalvarImagem(imgProduto, qryProdutos.ParamByName('FOTO'));

    if edtID.Text <> '' then
      qryProdutos.ParamByName('ID').AsInteger := StrToInt(edtID.Text);

    qryProdutos.ExecSQL;
    DmDados.FDTransacao.Commit;

    ShowMessage('Sucesso!');
    AtualizarGrid;
    PageControl1.ActivePageIndex := 0;

  except
    on E: Exception do
    begin
      DmDados.FDTransacao.Rollback;
      ShowMessage('Erro ao gravar: ' + E.Message);
    end;
  end;
end;

procedure TFrmPrincipal.btnCancelarClick(Sender: TObject);
begin
  PageControl1.ActivePageIndex := 0;
end;

end.
