object dmPeople: TdmPeople
  OnCreate = DataModuleCreate
  Height = 480
  Width = 640
  object FDConnection1: TFDConnection
    Params.Strings = (
      'Database=C:\DATA\PEOPLE.FDB'
      'User_Name=SYSDBA'
      'Password=masterkey'
      'MonitorBy=Remote'
      'CharacterSet=UTF8'
      'DriverID=FB')
    Connected = True
    LoginDialog = FDGUIxLoginDialog1
    LoginPrompt = False
    Left = 264
    Top = 208
  end
  object FDGUIxLoginDialog1: TFDGUIxLoginDialog
    Provider = 'Forms'
    VisibleItems.Strings = (
      'User_Name'
      'Password'
      'Database')
    Left = 376
    Top = 208
  end
  object spPeople: TFDStoredProc
    Connection = FDConnection1
    Left = 528
    Top = 264
  end
  object qContact: TFDQuery
    Connection = FDConnection1
    UpdateOptions.AssignedValues = [uvUpdateNonBaseFields]
    UpdateOptions.UpdateNonBaseFields = True
    SQL.Strings = (
      'select * from contacts c '
      'join contact_types ct on ct.id=c.contact_type_id'
      'where person_id = :ID')
    Left = 328
    Top = 72
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qPeopleHist: TFDQuery
    Connection = FDConnection1
    SQL.Strings = (
      'select * from audit_log '
      'where TABLE_NAME = '#39'PEOPLE'#39' and ROW_ID = :ID')
    Left = 384
    Top = 72
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qContactHist: TFDQuery
    Connection = FDConnection1
    SQL.Strings = (
      'select * from audit_log '
      'where TABLE_NAME = '#39'CONTACTS'#39' and ROW_ID = :ID')
    Left = 448
    Top = 72
    ParamData = <
      item
        Name = 'ID'
        ParamType = ptInput
      end>
  end
  object spContact: TFDStoredProc
    Connection = FDConnection1
    Left = 528
    Top = 320
  end
  object FDMoniRemoteClientLink1: TFDMoniRemoteClientLink
    Tracing = True
    Left = 152
    Top = 144
  end
  object qType: TFDQuery
    Connection = FDConnection1
    SQL.Strings = (
      'SELECT * FROM contact_types')
    Left = 176
    Top = 72
  end
  object qPeople: TFDQuery
    Connection = FDConnection1
    UpdateOptions.AssignedValues = [uvUpdateNonBaseFields]
    UpdateOptions.UpdateNonBaseFields = True
    SQL.Strings = (
      
        'SELECT * FROM SP_SEARCH_PEOPLE(:GENDER, :FIO_PART, :CONTACT_PART' +
        ', :AGE_BEG, :AGE_END)')
    Left = 272
    Top = 72
    ParamData = <
      item
        Name = 'GENDER'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FIO_PART'
        DataType = ftWideString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CONTACT_PART'
        DataType = ftWideString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'AGE_BEG'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'AGE_END'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object mtPeople: TFDMemTable
    CachedUpdates = True
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 264
    Top = 152
  end
  object mtContact: TFDMemTable
    CachedUpdates = True
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 376
    Top = 152
  end
end
