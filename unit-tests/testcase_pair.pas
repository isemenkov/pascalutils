unit testcase_pair;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, utils.pair;

type
  TPairTestCase = class(TTestCase)
  published
    procedure TestDefault;
    procedure TestValues;
    procedure TestCopy;
    procedure TestSetters;
  end;

implementation

type
  TIntStrPair = specialize TPair<Integer, String>;

procedure TPairTestCase.TestDefault;
var
  p : TIntStrPair;
begin
  p := TIntStrPair.Create;
  try
    AssertEquals(0, p.First);
    AssertEquals('', p.Second);
  finally
    p.Free;
  end;
end;

procedure TPairTestCase.TestValues;
var
  p : TIntStrPair;
begin
  p := TIntStrPair.Create(5, 'five');
  try
    AssertEquals(5, p.First);
    AssertEquals('five', p.Second);
  finally
    p.Free;
  end;
end;

procedure TPairTestCase.TestCopy;
var
  p, c : TIntStrPair;
begin
  p := TIntStrPair.Create(1, 'one');
  c := TIntStrPair.Create(p);
  try
    p.First := 2;
    AssertEquals(1, c.First);
    AssertEquals('one', c.Second);
  finally
    p.Free;
    c.Free;
  end;
end;

procedure TPairTestCase.TestSetters;
var
  p : TIntStrPair;
begin
  p := TIntStrPair.Create;
  try
    p.First := 9;
    p.Second := 'nine';
    AssertEquals(9, p.First);
    AssertEquals('nine', p.Second);
  finally
    p.Free;
  end;
end;

initialization
  RegisterTest(TPairTestCase);
end.
