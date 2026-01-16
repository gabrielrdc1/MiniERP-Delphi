object DataModule1: TDataModule1
  Height = 480
  Width = 640
  object FDConexao: TFDConnection
    Params.Strings = (
      'Database=D:\MiniErp\Bin\MINIERP.FDB'
      'User_Name=SYSDBA'
      'Password=SYSDBA'
      'DriverID=FB')
    Connected = True
    LoginPrompt = False
    Transaction = FDTransacao
    Left = 456
    Top = 360
  end
  object FDPhysFBDriverLink1: TFDPhysFBDriverLink
    Left = 240
    Top = 224
  end
  object FDGUIxWaitCursor1: TFDGUIxWaitCursor
    Provider = 'Forms'
    Left = 352
    Top = 144
  end
  object FDTransacao: TFDTransaction
    Connection = FDConexao
    Left = 384
    Top = 272
  end
end
