unit testcase_cstring;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, utils.api.cstring;

type
  TCStringTestCase = class(TTestCase)
  published
    procedure TestEmpty;
    procedure TestFromString;
    procedure TestFromPAnsiChar;
    procedure TestToPAnsiChar;
    procedure TestToUniquePAnsiChar;
  end;

implementation

procedure TCStringTestCase.TestEmpty;
var
  s : API.CString;
begin
  s := API.CString.Create;
  try
    AssertEquals('', s.ToString);
    AssertEquals(0, s.Length);
  finally
    s.Free;
  end;
end;

procedure TCStringTestCase.TestFromString;
var
  s : API.CString;
begin
  s := API.CString.Create(String('hello'));
  try
    AssertEquals('hello', s.ToString);
    AssertEquals(5, s.Length);
  finally
    s.Free;
  end;
end;

procedure TCStringTestCase.TestFromPAnsiChar;
var
  s : API.CString;
begin
  s := API.CString.Create(PAnsiChar('world'));
  try
    AssertEquals('world', s.ToString);
    AssertEquals(5, s.Length);
  finally
    s.Free;
  end;
end;

procedure TCStringTestCase.TestToPAnsiChar;
var
  s : API.CString;
begin
  s := API.CString.Create(String('abc'));
  try
    AssertEquals(0, StrComp(s.ToPAnsiChar, PAnsiChar('abc')));
  finally
    s.Free;
  end;
end;

procedure TCStringTestCase.TestToUniquePAnsiChar;
var
  s : API.CString;
  w : API.PAnsiStringWrapper;
begin
  s := API.CString.Create(String('unique'));
  w := s.ToUniquePAnsiChar;
  try
    AssertEquals(6, w.Length);
    AssertEquals(0, StrComp(w.Value, PAnsiChar('unique')));
    AssertTrue(w.Value <> s.ToPAnsiChar);
  finally
    w.Free;
    s.Free;
  end;
end;

initialization
  RegisterTest(TCStringTestCase);
end.
