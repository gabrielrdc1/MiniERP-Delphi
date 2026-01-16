unit untFuncoes;

interface

uses
  System.SysUtils, System.Classes, Vcl.Forms, Vcl.StdCtrls, Vcl.Controls,
  Vcl.ExtCtrls, Vcl.Graphics, Data.DB, Vcl.Dialogs, Vcl.Imaging.jpeg,
  Vcl.Imaging.pngimage,
  FireDAC.Stan.Param,
  System.Types,
  Vcl.DBGrids,
  Winapi.Windows;

type
  TFuncoes = class
  public
    class procedure LimparCampos(Container: TWinControl);
    class procedure CarregarImagem(CampoBlob: TField; ImageComp: TImage);
    class procedure SalvarImagem(ImageComp: TImage; Parametro: TFDParam);
    class procedure FormatarMoeda(Edit: TEdit);
  end;

implementation

{ TFuncoes }

class procedure TFuncoes.FormatarMoeda(Edit: TEdit);
var
  TextoLimpo: String;
  Valor: Double;
  i: Integer;
begin
  TextoLimpo := '';
  for i := 1 to Length(Edit.Text) do
  begin
    if CharInSet(Edit.Text[i], ['0'..'9']) then
      TextoLimpo := TextoLimpo + Edit.Text[i];
  end;

  if TextoLimpo = '' then TextoLimpo := '0';

  Valor := StrToFloat(TextoLimpo) / 100;

  Edit.Text := FormatFloat('#,##0.00', Valor);
  Edit.SelStart := Length(Edit.Text);
end;

class procedure TFuncoes.LimparCampos(Container: TWinControl);
var
  I: Integer;
begin
  for I := 0 to Container.ControlCount - 1 do
  begin
    if Container.Controls[I] is TCustomEdit then
      TCustomEdit(Container.Controls[I]).Clear
    else if Container.Controls[I] is TImage then
      TImage(Container.Controls[I]).Picture := nil;
  end;
end;

class procedure TFuncoes.CarregarImagem(CampoBlob: TField; ImageComp: TImage);
var
  Stream: TMemoryStream;
  Jpg: TJPEGImage;
begin
  ImageComp.Picture := nil;
  if (not CampoBlob.IsNull) and (TBlobField(CampoBlob).BlobSize > 0) then
  begin
    Stream := TMemoryStream.Create;
    Jpg := TJPEGImage.Create;
    try
      TBlobField(CampoBlob).SaveToStream(Stream);
      Stream.Position := 0;
      if Stream.Size > 0 then
      begin
        Jpg.LoadFromStream(Stream);
        ImageComp.Picture.Assign(Jpg);
      end;
    finally
      Jpg.Free;
      Stream.Free;
    end;
  end;
end;

class procedure TFuncoes.SalvarImagem(ImageComp: TImage; Parametro: TFDParam);
var
  Stream: TMemoryStream;
  Jpg: TJPEGImage;
begin
  if (ImageComp.Picture.Graphic = nil) or (ImageComp.Picture.Graphic.Empty) then
  begin
    Parametro.Clear;
    Exit;
  end;

  Stream := TMemoryStream.Create;
  Jpg := TJPEGImage.Create;
  try
    Jpg.Assign(ImageComp.Picture.Graphic);
    Jpg.SaveToStream(Stream);
    Stream.Position := 0;

    Parametro.LoadFromStream(Stream, ftBlob);
  finally
    Jpg.Free;
    Stream.Free;
  end;
end;

end.
