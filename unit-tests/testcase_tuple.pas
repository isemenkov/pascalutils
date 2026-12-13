unit testcase_tuple;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, utils.tuple;

type
  TTupleTestCase = class(TTestCase)
  published
    procedure TestTuple3Default;
    procedure TestTuple3Values;
    procedure TestTuple3Copy;
    procedure TestTuple5Values;
    procedure TestTuple10Values;
    procedure TestTuple10Copy;
  end;

implementation

type
  TTuple3Test = specialize TTuple3<Integer, String, Double>;
  TTuple5Test = specialize TTuple5<Integer, String, Double, Boolean, Char>;
  TTuple10Test = specialize TTuple10<Integer, Integer, Integer, Integer,
    Integer, Integer, Integer, Integer, Integer, String>;

procedure TTupleTestCase.TestTuple3Default;
var
  t : TTuple3Test;
begin
  t := TTuple3Test.Create;
  try
    AssertEquals(0, t.First);
    AssertEquals('', t.Second);
    AssertEquals(0.0, t.Third, 0);
  finally
    t.Free;
  end;
end;

procedure TTupleTestCase.TestTuple3Values;
var
  t : TTuple3Test;
begin
  t := TTuple3Test.Create(1, 'a', 2.5);
  try
    AssertEquals(1, t.First);
    AssertEquals('a', t.Second);
    AssertEquals(2.5, t.Third, 0);
  finally
    t.Free;
  end;
end;

procedure TTupleTestCase.TestTuple3Copy;
var
  t, c : TTuple3Test;
begin
  t := TTuple3Test.Create(1, 'a', 2.5);
  c := TTuple3Test.Create(t);
  try
    t.Second := 'changed';
    AssertEquals(1, c.First);
    AssertEquals('a', c.Second);
    AssertEquals(2.5, c.Third, 0);
  finally
    t.Free;
    c.Free;
  end;
end;

procedure TTupleTestCase.TestTuple5Values;
var
  t : TTuple5Test;
begin
  t := TTuple5Test.Create(1, 'b', 3.5, True, 'z');
  try
    AssertEquals(1, t.First);
    AssertEquals('b', t.Second);
    AssertEquals(3.5, t.Third, 0);
    AssertTrue(t.Fourth);
    AssertEquals('z', t.Fifth);
  finally
    t.Free;
  end;
end;

procedure TTupleTestCase.TestTuple10Values;
var
  t : TTuple10Test;
begin
  t := TTuple10Test.Create(1, 2, 3, 4, 5, 6, 7, 8, 9, 'ten');
  try
    AssertEquals(1, t.First);
    AssertEquals(2, t.Second);
    AssertEquals(3, t.Third);
    AssertEquals(4, t.Fourth);
    AssertEquals(5, t.Fifth);
    AssertEquals(6, t.Sixth);
    AssertEquals(7, t.Seventh);
    AssertEquals(8, t.Eighth);
    AssertEquals(9, t.Ninth);
    AssertEquals('ten', t.Tenth);
  finally
    t.Free;
  end;
end;

procedure TTupleTestCase.TestTuple10Copy;
var
  t, c : TTuple10Test;
begin
  t := TTuple10Test.Create(1, 2, 3, 4, 5, 6, 7, 8, 9, 'ten');
  c := TTuple10Test.Create(t);
  try
    AssertEquals(1, c.First);
    AssertEquals(9, c.Ninth);
    AssertEquals('ten', c.Tenth);
  finally
    t.Free;
    c.Free;
  end;
end;

initialization
  RegisterTest(TTupleTestCase);
end.
