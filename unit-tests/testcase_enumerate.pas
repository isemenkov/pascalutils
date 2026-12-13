unit testcase_enumerate;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, utils.functor, utils.enumerate,
  utils.errorsstack, testhelpers;

type
  TEnumerateTestCase = class(TTestCase)
  private
    FStack : specialize TListErrorsStack<Integer>;
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure TestEnumeratorIndexes;
    procedure TestEnumeratorStartIndex;
    procedure TestEnumeratorEmpty;
    procedure TestFilterEnumerator;
    procedure TestFilterEnumeratorNoMatches;
  end;

implementation

type
  TIntListStack = specialize TListErrorsStack<Integer>;
  TIntEnumerator = specialize TEnumerator<Integer, TIntListStack.TIterator>;

  TIsEvenFunctor = class(specialize TUnaryFunctor<Integer, Boolean>)
  public
    function Call(AValue : Integer) : Boolean; override;
  end;

  TIntFilterEnumerator = specialize TFilterEnumerator<Integer,
    TIntListStack.TIterator, TIsEvenFunctor>;

function TIsEvenFunctor.Call(AValue : Integer) : Boolean;
begin
  Result := (AValue mod 2) = 0;
end;

procedure TEnumerateTestCase.SetUp;
var
  i : Integer;
begin
  FStack := TIntListStack.Create;
  for i := 1 to 6 do
    FStack.Push(i);
end;

procedure TEnumerateTestCase.TearDown;
begin
  FreeAndNil(FStack);
end;

procedure TEnumerateTestCase.TestEnumeratorIndexes;
var
  src : TIntListStack.TIterator;
  e : TIntEnumerator;
  it : TIntEnumerator.TIterator;
  n : Integer;
begin
  src := FStack.FirstEntry;
  e := TIntEnumerator.Create(src);
  try
    n := 0;
    for it in e do
    begin
      AssertEquals(n, it.Index);
      AssertEquals(6 - n, Take(it.Value));
      Inc(n);
    end;
    AssertEquals(6, n);
  finally
    e.Free;
    src.Free;
  end;
end;

procedure TEnumerateTestCase.TestEnumeratorStartIndex;
var
  src : TIntListStack.TIterator;
  e : TIntEnumerator;
  it : TIntEnumerator.TIterator;
  n : Integer;
begin
  src := FStack.FirstEntry;
  e := TIntEnumerator.Create(src, 10);
  try
    n := 0;
    for it in e do
    begin
      AssertEquals(10 + n, it.Index);
      Inc(n);
    end;
    AssertEquals(6, n);
  finally
    e.Free;
    src.Free;
  end;
end;

procedure TEnumerateTestCase.TestEnumeratorEmpty;
var
  s : TIntListStack;
  src : TIntListStack.TIterator;
  e : TIntEnumerator;
  it : TIntEnumerator.TIterator;
  n : Integer;
begin
  s := TIntListStack.Create;
  src := s.FirstEntry;
  e := TIntEnumerator.Create(src);
  try
    n := 0;
    for it in e do
      Inc(n);
    AssertEquals(0, n);
  finally
    e.Free;
    src.Free;
    s.Free;
  end;
end;

procedure TEnumerateTestCase.TestFilterEnumerator;
var
  src : TIntListStack.TIterator;
  e : TIntFilterEnumerator;
  it : TIntFilterEnumerator.TIterator;
  f : TIsEvenFunctor;
  expected : Integer;
begin
  f := TIsEvenFunctor.Create;
  src := FStack.FirstEntry;
  e := TIntFilterEnumerator.Create(src, f);
  try
    expected := 6;
    for it in e do
    begin
      AssertEquals(expected, Take(it.Value));
      Dec(expected, 2);
    end;
    AssertEquals(0, expected);
  finally
    e.Free;
    src.Free;
    f.Free;
  end;
end;

procedure TEnumerateTestCase.TestFilterEnumeratorNoMatches;
var
  s : TIntListStack;
  src : TIntListStack.TIterator;
  e : TIntFilterEnumerator;
  it : TIntFilterEnumerator.TIterator;
  f : TIsEvenFunctor;
  n : Integer;
begin
  s := TIntListStack.Create;
  f := TIsEvenFunctor.Create;
  s.Push(1);
  s.Push(3);
  s.Push(5);
  src := s.FirstEntry;
  e := TIntFilterEnumerator.Create(src, f);
  try
    n := 0;
    for it in e do
      Inc(n);
    AssertEquals(0, n);
  finally
    e.Free;
    src.Free;
    f.Free;
    s.Free;
  end;
end;

initialization
  RegisterTest(TEnumerateTestCase);
end.
