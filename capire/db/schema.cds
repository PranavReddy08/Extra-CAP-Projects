namespace db;


// @escaped: `OK Emoji: \u{1f197}`
type gender : String enum {
  male;
  female;
  other
} default #male;

entity Employees {
  key ID         : UUID;
      Department : String default 'IT';
      firstName  : String not null;
      lastName   : String;
      name       : String = firstName || ' ' || lastName;
      gender     : gender;
      // gender : String enum {male; female; other;} default #male;
      company    : Association to Company;
}

entity Company {
  key CID         : UUID;
      CompanyName : String;
      Salary      : Integer;

}
