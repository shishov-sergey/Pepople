object Form2: TForm2
  Left = 0
  Top = 0
  Caption = 'People'
  ClientHeight = 441
  ClientWidth = 762
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object Splitter1: TSplitter
    Left = 481
    Top = 0
    Height = 441
    ExplicitLeft = 0
    ExplicitHeight = 762
  end
  object pPeople: TPanel
    Left = 0
    Top = 0
    Width = 481
    Height = 441
    Align = alLeft
    TabOrder = 0
    object Splitter2: TSplitter
      Left = 1
      Top = 295
      Width = 479
      Height = 3
      Cursor = crVSplit
      Align = alTop
      ExplicitWidth = 145
    end
    object gbPeople: TGroupBox
      Left = 1
      Top = 1
      Width = 479
      Height = 294
      Align = alTop
      Caption = #1057#1087#1080#1089#1086#1082' '#1083#1102#1076#1077#1081
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      object gbFilter: TGroupBox
        AlignWithMargins = True
        Left = 5
        Top = 20
        Width = 469
        Height = 77
        Align = alTop
        Caption = #1060#1080#1083#1100#1090#1088#1099
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        object Label1: TLabel
          Left = 16
          Top = 27
          Width = 78
          Height = 15
          Caption = #1055#1086#1080#1089#1082' '#1074' '#1060#1048#1054
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label3: TLabel
          Left = 16
          Top = 46
          Width = 55
          Height = 15
          Caption = #1050#1086#1085#1090#1072#1082#1090#1099
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label4: TLabel
          Left = 272
          Top = 27
          Width = 23
          Height = 15
          Caption = #1055#1086#1083
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label5: TLabel
          Left = 272
          Top = 48
          Width = 60
          Height = 15
          Caption = #1042#1086#1079#1088#1072#1089#1090' '#1086#1090
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label6: TLabel
          Left = 391
          Top = 48
          Width = 14
          Height = 15
          Caption = #1076#1086
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object eName: TEdit
          Left = 96
          Top = 19
          Width = 145
          Height = 23
          MaxLength = 100
          TabOrder = 0
          OnChange = eNameChange
        end
        object eContact: TEdit
          Left = 96
          Top = 48
          Width = 145
          Height = 23
          MaxLength = 100
          TabOrder = 1
          OnChange = eNameChange
        end
        object cbGender: TComboBox
          Left = 336
          Top = 19
          Width = 121
          Height = 23
          Style = csDropDownList
          ItemIndex = 0
          TabOrder = 2
          Text = #1051#1102#1073#1086#1081
          OnChange = eNameChange
          Items.Strings = (
            #1051#1102#1073#1086#1081
            #1052#1091#1078#1089#1082#1086#1081
            #1046#1077#1085#1089#1082#1080#1081)
        end
        object eAgeBeg: TSpinEdit
          Left = 336
          Top = 48
          Width = 49
          Height = 24
          MaxLength = 3
          MaxValue = 150
          MinValue = 0
          TabOrder = 3
          Value = 0
          OnChange = eNameChange
        end
        object eAgeEnd: TSpinEdit
          Left = 410
          Top = 48
          Width = 47
          Height = 24
          MaxLength = 3
          MaxValue = 150
          MinValue = 0
          TabOrder = 4
          Value = 150
          OnChange = eNameChange
        end
      end
      object gPeople: TDBGrid
        Left = 2
        Top = 100
        Width = 475
        Height = 153
        Align = alClient
        DataSource = dsPeople
        DrawingStyle = gdsClassic
        PopupMenu = PopupMenu1
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = 'Segoe UI'
        TitleFont.Style = [fsBold]
        OnColExit = gPeopleColExit
        OnDrawColumnCell = gPeopleDrawColumnCell
        OnKeyPress = gPeopleKeyPress
        Columns = <
          item
            Expanded = False
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            Width = 80
            Visible = True
          end>
      end
      object Panel1: TPanel
        AlignWithMargins = True
        Left = 5
        Top = 256
        Width = 469
        Height = 33
        Align = alBottom
        TabOrder = 2
        object nvPeople: TDBNavigator
          Left = 1
          Top = 1
          Width = 70
          Height = 31
          DataSource = dsPeople
          VisibleButtons = [nbInsert, nbDelete]
          Align = alLeft
          TabOrder = 0
        end
        object btSaveP: TBitBtn
          AlignWithMargins = True
          Left = 74
          Top = 4
          Width = 65
          Height = 25
          Action = aSavePeople
          Align = alLeft
          Caption = #1057#1086#1093#1088#1072#1085#1080#1090#1100
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          TabOrder = 1
        end
        object btCancelP: TBitBtn
          AlignWithMargins = True
          Left = 216
          Top = 4
          Width = 65
          Height = 25
          Action = aCancelPeople
          Align = alLeft
          Caption = #1054#1090#1084#1077#1085#1072
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          TabOrder = 3
        end
        object btRefreshP: TBitBtn
          AlignWithMargins = True
          Left = 145
          Top = 4
          Width = 65
          Height = 25
          Action = aRefreshPeople
          Align = alLeft
          Caption = #1054#1073#1085#1086#1074#1080#1090#1100
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 2
        end
      end
      object DTBirth: TDateTimePicker
        Left = 312
        Top = 160
        Width = 78
        Height = 23
        Date = 46353.000000000000000000
        Time = 46353.000000000000000000
        ShowCheckbox = True
        TabOrder = 3
        Visible = False
        OnChange = DTBirthChange
        OnDropDown = DTBirthDropDown
      end
    end
    object gbHistPeople: TGroupBox
      Left = 1
      Top = 298
      Width = 479
      Height = 142
      Align = alClient
      Caption = #1048#1089#1090#1086#1088#1080#1103' '#1080#1079#1084#1077#1085#1077#1085#1080#1081
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      object gPeopleHist: TDBGrid
        Left = 2
        Top = 17
        Width = 475
        Height = 123
        Align = alClient
        DataSource = dsPeopleHist
        DrawingStyle = gdsClassic
        PopupMenu = PopupMenu1
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = 'Segoe UI'
        TitleFont.Style = [fsBold]
      end
    end
  end
  object pContact: TPanel
    Left = 484
    Top = 0
    Width = 278
    Height = 441
    Align = alClient
    TabOrder = 1
    object Splitter3: TSplitter
      Left = 1
      Top = 295
      Width = 276
      Height = 3
      Cursor = crVSplit
      Align = alTop
      ExplicitWidth = 145
    end
    object gbContact: TGroupBox
      Left = 1
      Top = 1
      Width = 276
      Height = 294
      Align = alTop
      Caption = #1057#1087#1080#1089#1086#1082' '#1082#1086#1085#1090#1072#1082#1090#1086#1074
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      object gContact: TDBGrid
        Left = 2
        Top = 17
        Width = 272
        Height = 236
        Align = alClient
        DataSource = dsContact
        DrawingStyle = gdsClassic
        PopupMenu = PopupMenu1
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = 'Segoe UI'
        TitleFont.Style = [fsBold]
        Columns = <
          item
            Expanded = False
            FieldName = 'NAME'
            Title.Caption = #1058#1080#1087' '#1082#1086#1085#1090#1072#1082#1090#1072
            Width = 100
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CONTACT_VALUE'
            Title.Caption = #1050#1086#1085#1090#1072#1082#1090
            Width = 100
            Visible = True
          end>
      end
      object Panel2: TPanel
        AlignWithMargins = True
        Left = 5
        Top = 256
        Width = 266
        Height = 33
        Align = alBottom
        TabOrder = 1
        object btRefreshC: TBitBtn
          AlignWithMargins = True
          Left = 131
          Top = 4
          Width = 65
          Height = 25
          Action = aRefreshContact
          Align = alLeft
          Caption = #1054#1073#1085#1086#1074#1080#1090#1100
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
        end
        object DBNavigator1: TDBNavigator
          Left = 1
          Top = 1
          Width = 56
          Height = 31
          DataSource = dsContact
          VisibleButtons = [nbInsert, nbDelete]
          Align = alLeft
          TabOrder = 1
        end
        object btSaveC: TBitBtn
          AlignWithMargins = True
          Left = 60
          Top = 4
          Width = 65
          Height = 25
          Action = aSaveContact
          Align = alLeft
          Caption = #1057#1086#1093#1088#1072#1085#1080#1090#1100
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          TabOrder = 2
        end
        object btCancelC: TBitBtn
          AlignWithMargins = True
          Left = 202
          Top = 4
          Width = 65
          Height = 25
          Action = aCancelContact
          Align = alLeft
          Caption = #1054#1090#1084#1077#1085#1072
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          TabOrder = 3
        end
      end
    end
    object gbContactHist: TGroupBox
      Left = 1
      Top = 298
      Width = 276
      Height = 142
      Align = alClient
      Caption = #1048#1089#1090#1086#1088#1080#1103' '#1080#1079#1084#1077#1085#1077#1085#1080#1081
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      object gContactHist: TDBGrid
        Left = 2
        Top = 17
        Width = 272
        Height = 123
        Align = alClient
        DataSource = dsContactHist
        DrawingStyle = gdsClassic
        PopupMenu = PopupMenu1
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = 'Segoe UI'
        TitleFont.Style = [fsBold]
      end
    end
  end
  object dsPeople: TDataSource
    DataSet = dmPeople.mtPeople
    OnDataChange = dsPeopleDataChange
    Left = 416
    Top = 152
  end
  object MainMenu1: TMainMenu
    Left = 440
    Top = 96
    object Menu1: TMenuItem
      Caption = 'Menu'
      object exit1: TMenuItem
        Caption = 'exit'
        OnClick = exit1Click
      end
    end
  end
  object PopupMenu1: TPopupMenu
    OnPopup = PopupMenu1Popup
    Left = 208
    Top = 144
    object pHist: TMenuItem
      Caption = #1048#1089#1090#1086#1088#1080#1103' '#1080#1079#1084#1077#1085#1077#1085#1080#1081
      object N1: TMenuItem
        Action = aHideHist
        Caption = #1057#1082#1088#1099#1090#1100' '
      end
      object N2: TMenuItem
        Action = aShowHist
        Caption = #1054#1090#1086#1073#1088#1072#1079#1080#1090#1100
      end
    end
  end
  object dsPeopleHist: TDataSource
    DataSet = dmPeople.qPeopleHist
    Left = 362
    Top = 339
  end
  object ActionList1: TActionList
    Left = 265
    Top = 161
    object aExpot: TAction
      Caption = #1069#1082#1089#1087#1086#1088#1090' '#1074' Excel'
    end
    object aShowHist: TAction
      Caption = #1048#1089#1090#1086#1088#1080#1103' '#1080#1079#1084#1077#1085#1077#1085#1080#1081
      OnExecute = aHideHistExecute
    end
    object aHideHist: TAction
      Caption = #1057#1082#1088#1099#1090#1100' '#1080#1089#1090#1086#1088#1080#1102
      OnExecute = aHideHistExecute
    end
    object aSavePeople: TAction
      Caption = #1057#1086#1093#1088#1072#1085#1080#1090#1100
      Hint = #1057#1086#1093#1088#1072#1085#1080#1090#1100' '#1074#1089#1077' '#1080#1079#1084#1077#1085#1077#1085#1080#1103
      OnExecute = aSavePeopleExecute
    end
    object aSaveContact: TAction
      Caption = #1057#1086#1093#1088#1072#1085#1080#1090#1100
      Hint = #1057#1086#1093#1088#1072#1085#1080#1090#1100' '#1074#1089#1077' '#1080#1079#1084#1077#1085#1077#1085#1080#1103
      OnExecute = aSaveContactExecute
    end
    object aRefreshPeople: TAction
      Caption = #1054#1073#1085#1086#1074#1080#1090#1100
      OnExecute = aRefreshPeopleExecute
    end
    object aRefreshContact: TAction
      Caption = #1054#1073#1085#1086#1074#1080#1090#1100
      OnExecute = aRefreshContactExecute
    end
    object aCancelPeople: TAction
      Caption = #1054#1090#1084#1077#1085#1072
      Hint = #1054#1090#1084#1077#1085#1080#1090#1100' '#1074#1089#1077' '#1080#1079#1084#1077#1085#1077#1085#1080#1103
      OnExecute = aRefreshPeopleExecute
    end
    object aCancelContact: TAction
      Caption = #1054#1090#1084#1077#1085#1072
      Hint = #1054#1090#1084#1077#1085#1080#1090#1100' '#1074#1089#1077' '#1080#1079#1084#1077#1085#1077#1085#1080#1103
      OnExecute = aRefreshContactExecute
    end
  end
  object dsContact: TDataSource
    DataSet = dmPeople.mtContact
    OnDataChange = dsContactDataChange
    Left = 584
    Top = 136
  end
  object dsContactHist: TDataSource
    DataSet = dmPeople.qContactHist
    Left = 608
    Top = 336
  end
end
