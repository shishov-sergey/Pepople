unit u_Source;

interface


type
  IPeopleController = interface
    ['{6B813B20-AD3D-4440-91CC-E5EDF0689258}']
    procedure SearchPeople(const aName: string; const Contact: string; GenderID, Age_Beg, AgeEnd: Integer);
    procedure ChangePeople;
    procedure ChangeContact;
    procedure SavePerson;
    procedure AddContact;
  end;

  function IsValidEmail(const AEmail: string): Boolean;
  function IsValidPhone(const APhone: string): Boolean;

implementation
uses
  System.RegularExpressions;

function IsValidEmail(const AEmail: string): Boolean;
const
  EmailPattern = '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$';
begin
  Result := TRegEx.IsMatch(AEmail, EmailPattern, [roIgnoreCase]);
end;

function IsValidPhone(const APhone: string): Boolean;
const
  // Допускается: +7 999 123-45-67, 8(999)1234567, 9991234567 и т.п.
  PhonePattern = '^(\+7|8)?[\s\-\(\)]*\d{3}[\s\-\(\)]*\d{3}[\s\-]*\d{2}[\s\-]*\d{2}$';
begin
  Result := TRegEx.IsMatch(APhone, PhonePattern);
end;

end.
