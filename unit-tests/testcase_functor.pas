unit testcase_functor;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, utils.functor, utils.pair;

type
  TFunctorTestCase = class(TTestCase)
  published
    procedure TestCompareFunctor;
    procedure TestCompareFunctorString;
    procedure TestUnsortableFunctor;
    procedure TestLessFunctor;
    procedure TestGreaterFunctor;
    procedure TestEqualFunctor;
    procedure TestPairKeyCompareFunctor;
  end;

implementation

type
  TIntCompare = specialize TDefaultCompareFunctor<Integer>;
  TStrCompare = specialize TDefaultCompareFunctor<String>;
  TIntUnsortable = specialize TUnsortableFunctor<Integer>;
  TIntLess = specialize TDefaultLessFunctor<Integer>;
  TIntGreater = specialize TDefaultGreaterFunctor<Integer>;
  TIntEqual = specialize TDefaultEqualFunctor<Integer>;
  TIntStrPair = specialize TPair<Integer, String>;
  TIntKeyCompare = specialize TPairKeyCompareFunctorInteger<String>;

procedure TFunctorTestCase.TestCompareFunctor;
var
  f : TIntCompare;
begin
  f := TIntCompare.Create;
  try
    AssertTrue(f.Call(1, 2) < 0);
    AssertTrue(f.Call(2, 1) > 0);
    AssertEquals(0, f.Call(3, 3));
  finally
    f.Free;
  end;
end;

procedure TFunctorTestCase.TestCompareFunctorString;
var
  f : TStrCompare;
begin
  f := TStrCompare.Create;
  try
    AssertTrue(f.Call('a', 'b') < 0);
    AssertTrue(f.Call('b', 'a') > 0);
    AssertEquals(0, f.Call('x', 'x'));
  finally
    f.Free;
  end;
end;

procedure TFunctorTestCase.TestUnsortableFunctor;
var
  f : TIntUnsortable;
begin
  f := TIntUnsortable.Create;
  try
    AssertEquals(0, f.Call(1, 2));
    AssertEquals(0, f.Call(2, 1));
  finally
    f.Free;
  end;
end;

procedure TFunctorTestCase.TestLessFunctor;
var
  f : TIntLess;
begin
  f := TIntLess.Create;
  try
    AssertTrue(f.Call(1, 2));
    AssertFalse(f.Call(2, 1));
    AssertFalse(f.Call(2, 2));
  finally
    f.Free;
  end;
end;

procedure TFunctorTestCase.TestGreaterFunctor;
var
  f : TIntGreater;
begin
  f := TIntGreater.Create;
  try
    AssertTrue(f.Call(2, 1));
    AssertFalse(f.Call(1, 2));
    AssertFalse(f.Call(2, 2));
  finally
    f.Free;
  end;
end;

procedure TFunctorTestCase.TestEqualFunctor;
var
  f : TIntEqual;
begin
  f := TIntEqual.Create;
  try
    AssertTrue(f.Call(4, 4));
    AssertFalse(f.Call(4, 5));
  finally
    f.Free;
  end;
end;

procedure TFunctorTestCase.TestPairKeyCompareFunctor;
var
  f : TIntKeyCompare;
  a, b, c : TIntStrPair;
begin
  f := TIntKeyCompare.Create;
  a := TIntStrPair.Create(1, 'z');
  b := TIntStrPair.Create(2, 'a');
  c := TIntStrPair.Create(1, 'other');
  try
    AssertTrue(f.Call(a, b) < 0);
    AssertTrue(f.Call(b, a) > 0);
    AssertEquals(0, f.Call(a, c));
  finally
    f.Free;
    a.Free;
    b.Free;
    c.Free;
  end;
end;

initialization
  RegisterTest(TFunctorTestCase);
end.
