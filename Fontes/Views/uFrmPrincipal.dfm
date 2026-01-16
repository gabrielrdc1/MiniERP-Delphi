object FrmPrincipal: TFrmPrincipal
  Left = 0
  Top = 0
  Caption = 'Mini ERP - Gest'#227'o Profissional'
  ClientHeight = 560
  ClientWidth = 920
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  TextHeight = 15
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 920
    Height = 560
    ActivePage = tsCadastro
    Align = alClient
    TabOrder = 0
    object tsListagem: TTabSheet
      Caption = 'Listagem'
      object dbgProdutos: TDBGrid
        Left = 0
        Top = 0
        Width = 912
        Height = 470
        Align = alClient
        BorderStyle = bsNone
        DataSource = dsProdutos
        DrawingStyle = gdsClassic
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
        PopupMenu = pmGrid
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = 'Segoe UI'
        TitleFont.Style = []
        OnDrawColumnCell = dbgProdutosDrawColumnCell
        OnDblClick = dbgProdutosDblClick
        Columns = <
          item
            Expanded = False
            FieldName = 'ID'
            Title.Caption = 'C'#243'd.'
            Width = 50
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NOME'
            Title.Caption = 'Produto'
            Width = 487
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PRECO'
            Title.Caption = 'Pre'#231'o (R$)'
            Width = 100
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'ESTOQUE'
            Title.Caption = 'Qtd. Estoque'
            Width = 100
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DATA_CADASTRO'
            Title.Caption = 'Data Cad.'
            Width = 146
            Visible = True
          end>
      end
      object pnlRodapeListagem: TPanel
        Left = 0
        Top = 470
        Width = 912
        Height = 60
        Align = alBottom
        BevelOuter = bvNone
        Color = 16382457
        ParentBackground = False
        TabOrder = 1
        object lblPesquisa: TLabel
          Left = 16
          Top = 27
          Width = 51
          Height = 15
          Caption = 'Filtrar por'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGray
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
        object shpLegendaRed: TShape
          Left = 16
          Top = 5
          Width = 12
          Height = 12
          Brush.Color = 12566527
          Pen.Style = psClear
          Shape = stRoundRect
        end
        object lblLegRed: TLabel
          Left = 32
          Top = 4
          Width = 68
          Height = 15
          Caption = 'Sem Estoque'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGray
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
        object shpLegendaYellow: TShape
          Left = 115
          Top = 5
          Width = 12
          Height = 12
          Brush.Color = 11993087
          Pen.Style = psClear
          Shape = stRoundRect
        end
        object lblLegYellow: TLabel
          Left = 131
          Top = 4
          Width = 31
          Height = 15
          Caption = 'Baixo '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGray
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
        object shpLegendaGreen: TShape
          Left = 208
          Top = 5
          Width = 12
          Height = 12
          Brush.Color = 12058540
          Pen.Style = psClear
          Shape = stRoundRect
        end
        object lblLegGreen: TLabel
          Left = 224
          Top = 4
          Width = 25
          Height = 15
          Caption = 'Ideal'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGray
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
        object edtPesquisa: TEdit
          Left = 224
          Top = 23
          Width = 194
          Height = 23
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          TextHint = 'Digite aqui...'
          OnKeyPress = edtPesquisaKeyPress
        end
        object btnPesquisar: TButton
          Left = 424
          Top = 22
          Width = 75
          Height = 25
          Cursor = crHandPoint
          Caption = 'Buscar'
          TabOrder = 2
          OnClick = btnPesquisarClick
        end
        object cbxFiltro: TComboBox
          Left = 73
          Top = 23
          Width = 145
          Height = 23
          Style = csDropDownList
          ItemIndex = 0
          TabOrder = 0
          Text = 'Nome do Produto'
          Items.Strings = (
            'Nome do Produto'
            'C'#243'digo (ID)')
        end
        object pnlAcoes: TPanel
          Left = 591
          Top = 0
          Width = 321
          Height = 60
          Align = alRight
          BevelOuter = bvNone
          Color = 16382457
          ParentBackground = False
          TabOrder = 3
          ExplicitTop = 2
          ExplicitHeight = 58
          object btnExcluirLista: TButton
            Left = 11
            Top = 13
            Width = 90
            Height = 35
            Cursor = crHandPoint
            Caption = #55357#56785' Excluir'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            OnClick = btnExcluirListaClick
          end
          object btnEditar: TButton
            Left = 107
            Top = 13
            Width = 90
            Height = 35
            Cursor = crHandPoint
            Caption = #9998' Editar'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            OnClick = btnEditarClick
          end
          object btnNovo: TButton
            Left = 203
            Top = 13
            Width = 105
            Height = 35
            Cursor = crHandPoint
            Caption = '+ NOVO'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            OnClick = btnNovoClick
          end
        end
      end
    end
    object tsCadastro: TTabSheet
      Caption = 'Cadastro'
      ImageIndex = 1
      object pnlStatusCadastro: TPanel
        Left = 0
        Top = 0
        Width = 912
        Height = 35
        Align = alTop
        BevelOuter = bvNone
        Color = 15395562
        ParentBackground = False
        TabOrder = 0
        object lblStatusCadastro: TLabel
          Left = 16
          Top = 6
          Width = 133
          Height = 21
          Caption = 'NOVO CADASTRO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clDimgray
          Font.Height = -16
          Font.Name = 'Segoe UI Semibold'
          Font.Style = []
          ParentFont = False
        end
      end
      object gbIdentificacao: TGroupBox
        Left = 16
        Top = 50
        Width = 553
        Height = 247
        Caption = ' Identifica'#231#227'o do Produto '
        TabOrder = 1
        object lblID: TLabel
          Left = 24
          Top = 32
          Width = 11
          Height = 15
          Caption = 'ID'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGray
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
        object lblNome: TLabel
          Left = 120
          Top = 32
          Width = 33
          Height = 15
          Caption = 'Nome'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGray
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
        object lblObs: TLabel
          Left = 24
          Top = 88
          Width = 62
          Height = 15
          Caption = 'Observa'#231#227'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGray
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
        object lblData: TLabel
          Left = 407
          Top = 32
          Width = 74
          Height = 15
          Caption = 'Data Cadastro'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGray
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
        object edtID: TEdit
          Left = 24
          Top = 53
          Width = 80
          Height = 23
          Color = 16053492
          Enabled = False
          ReadOnly = True
          TabOrder = 0
        end
        object edtNome: TEdit
          Left = 120
          Top = 53
          Width = 270
          Height = 23
          TabOrder = 1
        end
        object memObs: TMemo
          Left = 24
          Top = 109
          Width = 505
          Height = 116
          ScrollBars = ssVertical
          TabOrder = 3
        end
        object dtpCadastro: TDateTimePicker
          Left = 407
          Top = 53
          Width = 122
          Height = 23
          Date = 45305.000000000000000000
          Time = 0.860010995369521000
          TabOrder = 2
        end
      end
      object gbValores: TGroupBox
        Left = 16
        Top = 312
        Width = 553
        Height = 105
        Caption = ' Valores e Estoque '
        TabOrder = 2
        object lblPreco: TLabel
          Left = 24
          Top = 32
          Width = 30
          Height = 15
          Caption = 'Pre'#231'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGray
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
        object lblEstoque: TLabel
          Left = 184
          Top = 32
          Width = 42
          Height = 15
          Caption = 'Estoque'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGray
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
        object edtPreco: TEdit
          Left = 24
          Top = 53
          Width = 140
          Height = 23
          TabOrder = 0
          OnChange = edtPrecoChange
        end
        object edtEstoque: TEdit
          Left = 184
          Top = 53
          Width = 140
          Height = 23
          TabOrder = 1
        end
      end
      object gbFoto: TGroupBox
        Left = 591
        Top = 50
        Width = 305
        Height = 367
        Caption = ' Imagem do Produto '
        TabOrder = 3
        object imgProduto: TImage
          Left = 14
          Top = 24
          Width = 275
          Height = 265
          Center = True
          Proportional = True
          Stretch = True
          OnDblClick = imgProdutoDblClick
        end
        object btnCarregarFoto: TButton
          Left = 14
          Top = 312
          Width = 130
          Height = 30
          Cursor = crHandPoint
          Caption = 'Carregar...'
          TabOrder = 0
          OnClick = btnCarregarFotoClick
        end
        object btnLimparFoto: TButton
          Left = 159
          Top = 312
          Width = 130
          Height = 30
          Cursor = crHandPoint
          Caption = 'Remover'
          TabOrder = 1
          OnClick = btnLimparFotoClick
        end
      end
      object pnlBotoesCad: TPanel
        Left = 0
        Top = 490
        Width = 912
        Height = 40
        Align = alBottom
        BevelOuter = bvNone
        Color = clWhite
        ParentBackground = False
        TabOrder = 4
        DesignSize = (
          912
          40)
        object btnGravar: TButton
          Left = 747
          Top = 5
          Width = 150
          Height = 30
          Cursor = crHandPoint
          Anchors = [akTop, akRight]
          Caption = 'Salvar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          OnClick = btnGravarClick
        end
        object btnCancelar: TButton
          Left = 635
          Top = 5
          Width = 100
          Height = 30
          Cursor = crHandPoint
          Anchors = [akTop, akRight]
          Caption = 'Cancelar'
          TabOrder = 1
          OnClick = btnCancelarClick
        end
      end
    end
  end
  object qryProdutos: TFDQuery
    Connection = DataModule1.FDConexao
    Transaction = DataModule1.FDTransacao
    SQL.Strings = (
      'SELECT * FROM PRODUTOS')
    Left = 372
    Top = 296
  end
  object dsProdutos: TDataSource
    DataSet = qryProdutos
    Left = 452
    Top = 296
  end
  object dlgFoto: TOpenPictureDialog
    Filter = 'Imagens (*.jpg;*.jpeg;*.bmp)|*.jpg;*.jpeg;*.bmp'
    Title = 'Selecione a foto do produto'
    Left = 604
    Top = 296
  end
  object pmGrid: TPopupMenu
    Left = 532
    Top = 296
    object DuplicarProduto1: TMenuItem
      Caption = 'Duplicar Produto'
      OnClick = btnClonarClick
    end
    object ExportarparaCSV1: TMenuItem
      Caption = 'Exportar para CSV'
      OnClick = ExportarparaCSV1Click
    end
  end
  object dlgSave: TSaveDialog
    DefaultExt = 'csv'
    FileName = 'Produtos.csv'
    Filter = 'Arquivo CSV (*.csv)|*.csv'
    Title = 'Exportar dados para...'
    Left = 684
    Top = 296
  end
end
