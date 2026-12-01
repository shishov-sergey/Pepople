unit FPeople;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, DBModule, Vcl.Menus,
  Vcl.ExtCtrls, System.Actions, Vcl.ActnList, Vcl.Buttons, Vcl.DBCtrls,
  Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls, Vcl.Samples.Spin, u_Source,
  FireDAC.Moni.Base, FireDAC.Moni.RemoteClient, FireDAC.Moni.Custom,
  Vcl.ComCtrls;

type
  TsPanelResize = (tsBothHide,tsPeopleShow,tsContactShow,tsPeopleHide,tsContactHide);
  TEditStateBtn = (teUpDelPeople, teApplyPeople, teUpDelContact, teApplyContact);
  TForm2 = class(TForm)
    dsPeople: TDataSource;
    MainMenu1: TMainMenu;
    Menu1: TMenuItem;
    exit1: TMenuItem;
    PopupMenu1: TPopupMenu;
    pPeople: TPanel;
    Splitter1: TSplitter;
    dsPeopleHist: TDataSource;
    ActionList1: TActionList;
    aExpot: TAction;
    aShowHist: TAction;
    aHideHist: TAction;
    pHist: TMenuItem;
    N1: TMenuItem;
    N2: TMenuItem;
    gbPeople: TGroupBox;
    gbHistPeople: TGroupBox;
    gPeopleHist: TDBGrid;
    Splitter2: TSplitter;
    pContact: TPanel;
    Splitter3: TSplitter;
    gbContact: TGroupBox;
    gContact: TDBGrid;
    gbContactHist: TGroupBox;
    gContactHist: TDBGrid;
    gbFilter: TGroupBox;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    eName: TEdit;
    eContact: TEdit;
    cbGender: TComboBox;
    eAgeBeg: TSpinEdit;
    eAgeEnd: TSpinEdit;
    dsContact: TDataSource;
    dsContactHist: TDataSource;
    gPeople: TDBGrid;
    Panel1: TPanel;
    nvPeople: TDBNavigator;
    aSavePeople: TAction;
    aSaveContact: TAction;
    btSaveP: TBitBtn;
    Panel2: TPanel;
    btRefreshC: TBitBtn;
    DBNavigator1: TDBNavigator;
    btSaveC: TBitBtn;
    btCancelP: TBitBtn;
    aRefreshPeople: TAction;
    aRefreshContact: TAction;
    DTBirth: TDateTimePicker;
    btRefreshP: TBitBtn;
    aCancelPeople: TAction;
    aCancelContact: TAction;
    btCancelC: TBitBtn;
    procedure exit1Click(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure aHideHistExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure eNameChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dsPeopleDataChange(Sender: TObject; Field: TField);
    procedure dsContactDataChange(Sender: TObject; Field: TField);
    procedure aSavePeopleExecute(Sender: TObject);
    procedure aSaveContactExecute(Sender: TObject);
    procedure aRefreshContactExecute(Sender: TObject);
    procedure aRefreshPeopleExecute(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure gPeopleColExit(Sender: TObject);
    procedure gPeopleKeyPress(Sender: TObject; var Key: Char);
    procedure DTBirthChange(Sender: TObject);
    procedure DTBirthDropDown(Sender: TObject);
    procedure gPeopleDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
  private
    { Private declarations }
    ClickedGrid: TDBGrid;
    actionPanen: TGroupBox;
    FController: IPeopleController;
    isEditingPeople: Boolean;
    isEditingContact: Boolean;
    PickedDate: TDateTime;
    procedure PanelResize(sp: TsPanelResize);
  public
    { Public declarations }
    procedure BtnActive(isActivState: TEditStateBtn);
  end;

var
  Form2: TForm2;

implementation
uses uPeopleController;
{$R *.dfm}

procedure TForm2.aHideHistExecute(Sender: TObject);
var
  sp: TsPanelResize;
begin
  if not Assigned(ClickedGrid) then
    exit;
  if actionPanen.Name = 'gbHistPeople' then
  begin
    sp := TsPanelResize.tsPeopleHide;
    if not actionPanen.Visible then
      sp := TsPanelResize.tsPeopleShow;
  end
  else
  begin
    sp := TsPanelResize.tsContactHide;
    if not actionPanen.Visible then
      sp := TsPanelResize.tsContactShow;
  end;
  if Assigned(actionPanen) then
    actionPanen.Visible := not actionPanen.Visible;
  PanelResize(sp)
end;

procedure TForm2.aRefreshContactExecute(Sender: TObject);
begin
  if Assigned(FController) then
    FController.ChangePeople;
end;

procedure TForm2.aRefreshPeopleExecute(Sender: TObject);
begin
  if Assigned(FController) then
    FController.SearchPeople(Trim(eName.Text), Trim(eContact.Text), cbGender.ItemIndex,
      eAgeBeg.Value, eAgeEnd.Value);
end;

procedure TForm2.aSaveContactExecute(Sender: TObject);
begin
  if Assigned(FController) then
    FController.AddContact;
end;

procedure TForm2.aSavePeopleExecute(Sender: TObject);
begin
  if Assigned(FController) then
    FController.SavePerson;
end;

procedure TForm2.BtnActive(isActivState: TEditStateBtn);
begin
  case isActivState of
    TEditStateBtn.teApplyPeople:
      begin
        btRefreshP.Enabled := True;
        btSaveP.Enabled := False;
        btCancelP.Enabled := False;
        isEditingPeople := False;
      end;
    TEditStateBtn.teUpDelPeople:
      begin
        btRefreshP.Enabled := False;
        btSaveP.Enabled := True;
        btCancelP.Enabled := True;
        isEditingPeople := True;
      end;
      TEditStateBtn.teApplyContact:
      begin
        btRefreshC.Enabled := True;
        btSaveC.Enabled := False;
        btCancelC.Enabled := False;
        isEditingContact := False;
      end;
    TEditStateBtn.teUpDelContact:
      begin
        btRefreshC.Enabled := False;
        btSaveC.Enabled := True;
        btCancelC.Enabled := True;
        isEditingContact := True;
      end;
  end;
end;

procedure TForm2.dsContactDataChange(Sender: TObject; Field: TField);
begin
  if Assigned(FController) then
    FController.ChangeContact
end;

procedure TForm2.dsPeopleDataChange(Sender: TObject; Field: TField);
begin
  if Assigned(FController) then
    FController.ChangePeople
end;

procedure TForm2.DTBirthChange(Sender: TObject);
begin
  if gPeople.DataSource.State in [dsEdit, dsInsert] then
    gPeople.DataSource.DataSet.FieldByName('BIRTH_DATE').AsDateTime := DTBirth.DateTime;
end;

procedure TForm2.DTBirthDropDown(Sender: TObject);
begin
  gPeople.DataSource.Edit;
end;

procedure TForm2.eNameChange(Sender: TObject);
begin
  if Assigned(FController) then
    FController.SearchPeople(Trim(eName.Text), Trim(eContact.Text), cbGender.ItemIndex,
      eAgeBeg.Value, eAgeEnd.Value);
end;

procedure TForm2.exit1Click(Sender: TObject);
begin
  Close;
end;

procedure TForm2.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if isEditingPeople or isEditingContact then
  begin
    if MessageDlg('Хотите сохранить изменения?', mtInformation, [mbOK, mbNo], 0) = mrOk then
    begin
      if Assigned(FController) then
      begin
        FController.SavePerson;
        FController.AddContact;
      end;
    end;
  end;
end;

procedure TForm2.FormCreate(Sender: TObject);
begin
  inherited ;
  gbHistPeople.Visible := False;
  gbContactHist.Visible := False;
  btRefreshP.Enabled := True;
  btRefreshC.Enabled := True;
  btSaveP.Enabled := False;
  btSaveC.Enabled := False;
  isEditingPeople := False;
  isEditingContact := False;
  PanelResize(TsPanelResize.tsBothHide);
  FController := TPeopleController.Create(dmPeople, Self);
end;

procedure TForm2.FormShow(Sender: TObject);
begin
  if Assigned(FController) then
    FController.SearchPeople(Trim(eName.Text), Trim(eContact.Text), cbGender.ItemIndex,
      eAgeBeg.Value, eAgeEnd.Value);
end;

procedure TForm2.gPeopleColExit(Sender: TObject);
begin
  if gPeople.SelectedField.FieldName = 'BIRTH_DATE' then
    DTBirth.Visible := False
end;

procedure TForm2.gPeopleDrawColumnCell(Sender: TObject; const Rect: TRect;
  DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
  if (gdFocused in State) then
  begin
    if (Column.FieldName = 'BIRTH_DATE') then
    with DTBirth do
    begin
      Left := Rect.Left + gPeople.Left + 1;
      Top := Rect.Top + gPeople.Top + 1;
      Width := Rect.Right - Rect.Left + 2;
      Width := Rect.Right - Rect.Left + 2;
      Height := Rect.Bottom - Rect.Top + 2;
      if not Column.Field.IsNull then
        DTBirth.Date := Column.Field.AsDateTime
      else
        DTBirth.Date := Date;
      Visible := True;
    end;
  end
end;

procedure TForm2.gPeopleKeyPress(Sender: TObject; var Key: Char);
begin
  if (key = Chr(9)) then Exit;

  if (gPeople.SelectedField.FieldName = 'BIRTH_DATE') then
  begin
    DTBirth.SetFocus;
  end;
end;

procedure TForm2.PanelResize(sp: TsPanelResize);
begin
  case sp of
    TsPanelResize.tsBothHide:
      begin
        gbPeople.Height := pPeople.ClientHeight;
        gbContact.Height := pPeople.ClientHeight;
      end;
    TsPanelResize.tsPeopleHide:
      gbPeople.ClientHeight := pPeople.ClientHeight;
    TsPanelResize.tsContactHide:
      gbContact.ClientHeight := pContact.ClientHeight;
    TsPanelResize.tsPeopleShow:
      gbPeople.ClientHeight := pPeople.ClientHeight - gbHistPeople.ClientHeight;
    TsPanelResize.tsContactShow:
      gbContact.ClientHeight := pContact.ClientHeight - gbContactHist.ClientHeight;
  end;
  Resize;
end;

procedure TForm2.PopupMenu1Popup(Sender: TObject);
begin
  if TPopupMenu(Sender).PopupComponent is TDBGrid then
  begin
    ClickedGrid := TPopupMenu(Sender).PopupComponent as TDBGrid;
    pHist.Enabled := False;
    if (ClickedGrid.Name = 'gPeople') or (ClickedGrid.Name = 'gContact') then
    begin
      pHist.Enabled := True;
      if (ClickedGrid.Name = 'gPeople') then
        actionPanen := gbHistPeople
      else
       actionPanen := gbContactHist;
      aShowHist.Enabled := not actionPanen.Visible;
      aHideHist.Enabled := actionPanen.Visible;
    end;
  end;
end;

end.
