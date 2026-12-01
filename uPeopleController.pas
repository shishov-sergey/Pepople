unit uPeopleController;

interface
uses
  DBModule, FPeople, u_Source, DB, System.SysUtils, Classes;

type
  TType_Contact = (tcPhone = 1, tcEmail, tcAddres, tcNone);

  TPeopleController = class(TInterfacedObject, IPeopleController)
  private
    FModel: TdmPeople;
    FView: TForm2;
    delList: TStringList;
    delContact: TStringList;
    procedure SearchContact;
    procedure SearchHistPeople;
    procedure AddPickList;
    function GetContact_Type(aName: string): TType_Contact;
    function GetGender_Type(aName: string): Integer;
    procedure mtPeopleBeforeDelete(DataSet: TDataSet);
    procedure mtContactBeforeDelete(DataSet: TDataSet);
    procedure mtBeforeDelUpdIns(DataSet: TDataSet);
    function validateContact(const aName: String; const aValue: String): integer;
    destructor Destroy;
  public
    constructor Create(AModel: TdmPeople; AView: TForm2);
    procedure SearchPeople(const aName: string; const Contact: string; GenderID, Age_Beg, AgeEnd: Integer);
    procedure ChangePeople;
    procedure ChangeContact;
    procedure SavePerson;
    procedure AddContact;
    function CheckConnection: boolean;
  end;

implementation
uses
FireDAC.Comp.DataSet, Vcl.DBGrids;
{ TPeopleController }

procedure TPeopleController.AddContact;
var
  isValid: Boolean;
  I: Integer;
begin
  FModel.mtContact.First;
  FModel.FDConnection1.StartTransaction;
  try
    try
    while not FModel.mtContact.Eof do
    begin
      if FModel.mtContact.UpdateStatus in [usModified, usInserted] then
      begin
        with FModel.spContact do
          begin
            StoredProcName := 'SP_UPSERT_CONTACT';
            Params.Clear;
            Params.CreateParam(ftInteger, 'P_ID', ptInput);
            Params.CreateParam(ftInteger, 'P_PERSON_ID', ptInput);
            Params.CreateParam(ftInteger, 'P_CONTACT_TYPE_ID', ptInput);
            Params.CreateParam(ftString, 'P_CONTACT_VALUE', ptInput);
            if FModel.mtContact.FieldByName('ID').AsString <> '' then
              ParamByName('P_ID').AsInteger := FModel.mtContact.FieldByName('ID').AsInteger;
            ParamByName('P_PERSON_ID').AsInteger := FModel.mtPeople.FieldByName('ID').AsInteger;
            ParamByName('P_CONTACT_TYPE_ID').AsInteger :=
                validateContact(FModel.mtContact.FieldByName('NAME').AsString, FModel.mtContact.FieldByName('CONTACT_VALUE').AsString);
            ParamByName('P_CONTACT_VALUE').AsString := FModel.mtContact.FieldByName('CONTACT_VALUE').AsString;
            ExecProc;
          end;
      end;
      FModel.mtContact.Next;
    end;
    for I := 0 to delContact.Count - 1 do
    with FModel.spContact do
      if Trim(delContact.Strings[I]) <> '' then begin
        StoredProcName := 'SP_DELETE_CONTACT';
        Params.Clear;
        Params.CreateParam(ftInteger, 'P_ID', ptInput);
        ParamByName('P_ID').AsInteger := StrToInt(delContact.Strings[I]);
        ExecProc;
      end;
    except
    on E: Exception do
      begin
        FModel.FDConnection1.Rollback;
        raise;
      end
    end;
    FModel.FDConnection1.Commit;
    FView.btRefreshC.Click;
  finally
  end;
end;

procedure TPeopleController.AddPickList;
begin
  FView.gContact.Columns[0].PickList.Clear;
  FModel.qType.Open;
  while not FModel.qType.eof do
  begin
    FView.gContact.Columns[0].PickList.Add(FModel.qType.FieldByName('NAME').AsString);
    FModel.qType.Next;
  end;
  FView.gPeople.Columns[0].PickList.Clear;
  FView.gPeople.Columns[0].PickList.Add('Мужской');
  FView.gPeople.Columns[0].PickList.Add('Женский');
end;

procedure TPeopleController.ChangeContact;
begin
  with FModel.qContactHist do
  begin
    Close;
    ParamByName('ID').DataType := ftInteger;
    ParamByName('ID').Value := FModel.qContact.FieldByName('ID').AsInteger;
    Open;
  end;
end;

procedure TPeopleController.ChangePeople;
begin
  SearchContact;
  SearchHistPeople;
end;

function TPeopleController.CheckConnection: boolean;
begin
  Result := FModel.FDConnection1.Connected;
end;

constructor TPeopleController.Create(AModel: TdmPeople; AView: TForm2);
begin
  FModel := AModel;
  FView := AView;
  delList := TStringList.Create;
  delContact := TStringList.Create;
  FView.gPeople.Columns[0].FieldName := 'GENDER_NAME';
  FView.gPeople.Columns[0].Title.Caption := 'Пол';
  FView.gPeople.Columns[1].FieldName := 'FIRST_NAME';
  FView.gPeople.Columns[1].Title.Caption := 'Имя';
  FView.gPeople.Columns[2].FieldName := 'MIDDLE_NAME';
  FView.gPeople.Columns[2].Title.Caption := 'Отчество';
  FView.gPeople.Columns[3].FieldName := 'LAST_NAME';
  FView.gPeople.Columns[3].Title.Caption := 'Фамилия';
  FView.gPeople.Columns[4].FieldName := 'BIRTH_DATE';
  FView.gPeople.Columns[4].Title.Caption := 'День рождения';
  //FView.gPeople.Columns[4].ButtonStyle := cbsEllipsis;
  FView.gPeople.Columns[5].FieldName := 'AGE';
  FView.gPeople.Columns[5].Title.Caption := 'Возраст';
  FView.gPeople.Columns[5].ReadOnly := True;
  FView.dsPeople.DataSet.BeforeDelete := mtPeopleBeforeDelete;
  FView.dsPeople.DataSet.BeforeInsert := mtBeforeDelUpdIns;
  FView.dsPeople.DataSet.BeforeEdit := mtBeforeDelUpdIns;
  FView.dsContact.DataSet.BeforeDelete := mtContactBeforeDelete;
  FView.dsContact.DataSet.BeforeInsert := mtBeforeDelUpdIns;
  FView.dsContact.DataSet.BeforeEdit := mtBeforeDelUpdIns;
  if Assigned(FView) then
    AddPickList;
end;

destructor TPeopleController.Destroy;
begin
  if Assigned(delList) then
    delList.Free;
  if Assigned(delContact) then
    delContact.Free
end;

function TPeopleController.GetContact_Type(aName: string): TType_Contact;
begin
  Result := TType_Contact.tcAddres;
  FModel.qType.Close;
  FModel.qType.Open;
  while not FModel.qType.eof do
  begin
    if Trim(UpperCase(FModel.qType.FieldByName('NAME').AsString)) = Trim(UpperCase(aName)) then
    begin
      case FModel.qType.FieldByName('ID').AsInteger of
        1: Result := TType_Contact.tcPhone;
        2: Result := TType_Contact.tcEmail;
      end;
      break;
    end;
    FModel.qType.Next;
  end;
end;

function TPeopleController.GetGender_Type(aName: string): Integer;
begin
  Result := 1;
  if Trim(UpperCase(aName)) = 'ЖЕНСКИЙ' then
    Result := 2;
end;

procedure TPeopleController.mtPeopleBeforeDelete(DataSet: TDataSet);
begin
  delList.Add(DataSet.FieldByName('ID').asString);
  FView.BtnActive(TEditStateBtn.teUpDelPeople);
end;

procedure TPeopleController.mtBeforeDelUpdIns(DataSet: TDataSet);
begin
  if DataSet.Name = 'mtPeople' then
    FView.BtnActive(TEditStateBtn.teUpDelPeople)
  else
    FView.BtnActive(TEditStateBtn.teUpDelContact);
end;

procedure TPeopleController.mtContactBeforeDelete(DataSet: TDataSet);
begin
  delContact.Add(DataSet.FieldByName('ID').asString);
  FView.BtnActive(TEditStateBtn.teUpDelContact);
end;

procedure TPeopleController.SavePerson;
var
  I: Integer;
begin
  FModel.mtPeople.First;
  FModel.FDConnection1.StartTransaction;
  try
    while not FModel.mtPeople.Eof do
    begin
      if FModel.mtPeople.UpdateStatus in [usModified, usInserted] then
      begin
        with FModel.spPeople do
          begin
            StoredProcName := 'SP_UPSERT_PERSON';
            Params.Clear;
            Params.CreateParam(ftInteger, 'P_ID', ptInput);
            Params.CreateParam(ftString, 'P_LAST_NAME', ptInput);
            Params.CreateParam(ftString, 'P_FIRST_NAME', ptInput);
            Params.CreateParam(ftString, 'P_MIDDLE_NAME', ptInput);
            Params.CreateParam(ftInteger, 'P_GENDER_ID', ptInput);
            Params.CreateParam(ftDateTime, 'P_BIRTH_DATE', ptInput);
            if FModel.mtPeople.FieldByName('ID').AsString <> '' then
              ParamByName('P_ID').AsInteger := FModel.mtPeople.FieldByName('ID').AsInteger;
            ParamByName('P_LAST_NAME').AsString := FModel.mtPeople.FieldByName('LAST_NAME').AsString;
            ParamByName('P_FIRST_NAME').AsString := FModel.mtPeople.FieldByName('FIRST_NAME').AsString;
            ParamByName('P_MIDDLE_NAME').AsString := FModel.mtPeople.FieldByName('MIDDLE_NAME').AsString;
            ParamByName('P_GENDER_ID').AsInteger := GetGender_Type(FModel.mtPeople.FieldByName('GENDER_NAME').AsString);
            if FModel.mtPeople.FieldByName('BIRTH_DATE').AsString <> '' then
              ParamByName('P_BIRTH_DATE').AsDate := FModel.mtPeople.FieldByName('BIRTH_DATE').AsDateTime;
            ExecProc;
          end;
      end;
      FModel.mtPeople.Next;
    end;
    for I := 0 to delList.Count - 1 do
    with FModel.spPeople do
      if Trim(delList.Strings[I]) <> '' then begin
        StoredProcName := 'SP_DELETE_PERSON';
        Params.Clear;
        Params.CreateParam(ftInteger, 'P_ID', ptInput);
        ParamByName('P_ID').AsInteger := StrToInt(delList.Strings[I]);
        ExecProc;
      end;
    FModel.FDConnection1.Commit;
    FView.btRefreshP.Click;
  except
    on E: Exception do
        begin
          FModel.FDConnection1.Rollback;
          raise;
        end
  end;
end;

procedure TPeopleController.SearchContact;
begin
  with FModel.qContact do
  begin
    Close;
    ParamByName('ID').DataType := ftInteger;
    ParamByName('ID').Value := FModel.mtPeople.FieldByName('ID').AsInteger;
    Open;
    FetchAll;
    FModel.mtContact.CopyDataSet(FModel.qContact, [coStructure, coRestart, coAppend]);
    FModel.mtContact.CommitUpdates;
    delContact.Clear;
    FView.BtnActive(TEditStateBtn.teApplyContact);
  end;
end;

procedure TPeopleController.SearchHistPeople;
begin
  with FModel.qPeopleHist do
  begin
    Close;
    ParamByName('ID').DataType := ftInteger;
    ParamByName('ID').Value := FModel.mtContact.FieldByName('ID').AsInteger;
    Open;
  end;
end;

procedure TPeopleController.SearchPeople(const aName: string; const Contact: string; GenderID, Age_Beg, AgeEnd: Integer);
begin
  with FModel.qPeople do
  begin
    Close;
    ParamByName('GENDER').Clear;
    ParamByName('AGE_BEG').Clear;
    ParamByName('AGE_END').Clear;
    ParamByName('FIO_PART').Clear;
    ParamByName('CONTACT_PART').Clear;
    if Length(Trim(aName)) > 0 then
    begin
      ParamByName('FIO_PART').DataType := ftWideString;
      ParamByName('FIO_PART').Value := Trim(aName);
    end;
    if Length(Trim(Contact)) > 0 then
    begin
      ParamByName('CONTACT_PART').DataType := ftWideString;
      ParamByName('CONTACT_PART').Value := Trim(Contact);
    end;
    if GenderID > 0 then
    begin
      ParamByName('GENDER').DataType := ftInteger;
      ParamByName('GENDER').Value := GenderID;
    end;
    if (Age_Beg > 0) and (AgeEnd > 0) then
    begin
      ParamByName('AGE_BEG').DataType := ftInteger;
      ParamByName('AGE_BEG').Value := Age_Beg;
      ParamByName('AGE_END').DataType := ftInteger;
      ParamByName('AGE_END').Value := AgeEnd;
    end;
    Open;
    FetchAll;
    FModel.mtPeople.CopyDataSet(FModel.qPeople, [coStructure, coRestart, coAppend]);
    FModel.mtPeople.CommitUpdates;
    FView.gContact.ReadOnly := True;
    if FModel.mtPeople.RecordCount > 0 then
      FView.gContact.ReadOnly := False;
  end;
  delList.Clear;
  FView.BtnActive(TEditStateBtn.teApplyPeople);
end;

function TPeopleController.validateContact(const aName: String; const aValue: String): integer;
var
  ct: TType_Contact;
begin
  ct := GetContact_Type(aName);
  Result := Integer(ct);
  case ct of
    TType_Contact.tcPhone:
    begin
      if not IsValidPhone(AValue) then
        raise Exception.Create('Некорректный номер телефона');
    end;
    TType_Contact.tcEmail:
    begin
      if not IsValidEmail(AValue) then
        raise Exception.Create('Некорректный email');
    end;
  end;
end;

end.
