object DataModule1: TDataModule1
  OldCreateOrder = False
  Height = 319
  Width = 481
  object DataSource1: TDataSource
    DataSet = ADOusers
    Left = 304
    Top = 176
  end
  object ADOConnection1: TADOConnection
    ConnectionString = 
      'Provider=Microsoft.Jet.OLEDB.4.0;Data Source=D:\Postman pat\PAT ' +
      'database.mdb;Persist Security Info=False;'
    LoginPrompt = False
    Mode = cmShareDenyNone
    Provider = 'Microsoft.Jet.OLEDB.4.0'
    Left = 184
    Top = 24
  end
  object ADOusers: TADOTable
    Connection = ADOConnection1
    CursorType = ctStatic
    TableName = 'TBLusers'
    Left = 296
    Top = 104
  end
  object ADOfood: TADOTable
    Connection = ADOConnection1
    CursorType = ctStatic
    TableName = 'TBLfood'
    Left = 72
    Top = 96
  end
  object DATAfood: TDataSource
    DataSet = ADOfood
    Left = 72
    Top = 176
  end
  object foodquery: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    Left = 184
    Top = 104
  end
  object DAtaqury: TDataSource
    DataSet = foodquery
    Left = 184
    Top = 176
  end
end
