unit testcase_functional;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, utils.functor, utils.functional,
    utils.errorsstack, utils.enumerate, testhelpers;

type
  TFunctionalTestCase = class(TTestCase)
  private
    FStack : specialize TListErrorsStack<Integer>;
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure TestAccumulateAddition;
    procedure TestAccumulateMultiplication;
    procedure TestAccumulateEmpty;
        procedure TestMap;
    procedure TestMapManualIteration;
    procedure TestAccumulateOverFilter;
    procedure TestAccumulateKeepsSourceIterator;

    procedure TestAdditionFunctors;
    procedure TestMultiplicationFunctors;
  end;

implementation

type
  TIntListStack = specialize TListErrorsStack<Integer>;
  TIntSum = specialize TAccumulate<Integer, TIntListStack.TIterator,
    TAdditionIntegerFunctor>;
  TIntProduct = specialize TAccumulate<Integer, TIntListStack.TIterator,
    TMultiplicationIntegerFunctor>;

  TSquareFunctor = class(specialize TUnaryFunctor<Integer, Integer>)
  public
    function Call(AValue : Integer) : Integer; override;
  end;

    TIntMap = specialize TMap<Integer, TIntListStack.TIterator, TSquareFunctor>;

  TIsOddFunctor = class(specialize TUnaryFunctor<Integer, Boolean>)
  public
    function Call(AValue : Integer) : Boolean; override;
  end;

  TIntOddFilter = specialize TFilterEnumerator<Integer,
    TIntListStack.TIterator, TIsOddFunctor>;
  TIntFilterSum = specialize TAccumulate<Integer, TIntOddFilter.TIterator,
    TAdditionIntegerFunctor>;

function TIsOddFunctor.Call(AValue : Integer) : Boolean;
begin
  Result := Odd(AValue);
end;

function TSquareFunctor.Call(AValue : Integer) : Integer;
begin
  Result := AValue * AValue;
end;

procedure TFunctionalTestCase.SetUp;
var
  i : Integer;
begin
  FStack := TIntListStack.Create;
  for i := 1 to 5 do
    FStack.Push(i);
end;

procedure TFunctionalTestCase.TearDown;
begin
  FreeAndNil(FStack);
end;

procedure TFunctionalTestCase.TestAccumulateAddition;
var
  src : TIntListStack.TIterator;
  a : TIntSum;
begin
  src := FStack.FirstEntry;
  a := TIntSum.Create(src, 0);
  try
    AssertEquals(15, a.Value);
  finally
    a.Free;
    src.Free;
  end;
end;

procedure TFunctionalTestCase.TestAccumulateMultiplication;
var
  src : TIntListStack.TIterator;
  a : TIntProduct;
begin
  src := FStack.FirstEntry;
  a := TIntProduct.Create(src, 1);
  try
    AssertEquals(120, a.Value);
  finally
    a.Free;
    src.Free;
  end;
end;

procedure TFunctionalTestCase.TestAccumulateEmpty;
var
  s : TIntListStack;
  src : TIntListStack.TIterator;
  a : TIntSum;
begin
  s := TIntListStack.Create;
  src := s.FirstEntry;
  a := TIntSum.Create(src, 100);
  try
    AssertEquals(100, a.Value);
  finally
    a.Free;
    src.Free;
    s.Free;
  end;
end;

procedure TFunctionalTestCase.TestMap;
var
  src : TIntListStack.TIterator;
  m : TIntMap;
  it : TIntMap.TIterator;
  f : TSquareFunctor;
  expected : Integer;
begin
  f := TSquareFunctor.Create;
  src := FStack.FirstEntry;
  m := TIntMap.Create(src, f);
  try
    expected := 5;
    for it in m do
    begin
      AssertEquals(expected * expected, Take(it.Value));
      Dec(expected);
    end;
    AssertEquals(0, expected);
  finally
    m.Free;
    src.Free;
    f.Free;
  end;
end;

procedure TFunctionalTestCase.TestMapManualIteration;
var
  m : TIntMap;
  first, it, nxt : TIntMap.TIterator;
  src : TIntListStack.TIterator;
  f : TSquareFunctor;
  expected : Integer;
begin
  f := TSquareFunctor.Create;
  src := FStack.FirstEntry;
  m := TIntMap.Create(src, f);
  first := m.FirstEntry;
  try
    it := first;
    expected := 5;
    while it.HasValue do
    begin
      AssertEquals(expected * expected, Take(it.Value));
      Dec(expected);
      nxt := it.Next;
      if it <> first then
        it.Free;
      it := nxt;
    end;
    it.Free;
    AssertEquals(0, expected);
  finally
    first.Free;
    m.Free;
    src.Free;
    f.Free;
  end;
end;

procedure TFunctionalTestCase.TestAccumulateOverFilter;
var
  src : TIntListStack.TIterator;
  filter : TIntOddFilter;
  start : TIntOddFilter.TIterator;
  f : TIsOddFunctor;
  a : TIntFilterSum;
begin
  f := TIsOddFunctor.Create;
  src := FStack.FirstEntry;
  filter := TIntOddFilter.Create(src, f);
  start := filter.FirstEntry;
  a := TIntFilterSum.Create(start, 0);
  try
    AssertEquals(9, a.Value);
  finally
    a.Free;
    start.Free;
    filter.Free;
    src.Free;
    f.Free;
  end;
end;

procedure TFunctionalTestCase.TestAccumulateKeepsSourceIterator;
var
  src : TIntListStack.TIterator;
  a : TIntSum;
begin
  src := FStack.FirstEntry;
  a := TIntSum.Create(src, 0);
  try
    AssertEquals(15, a.Value);
    AssertTrue(src.HasValue);
    AssertEquals(5, Take(src.Value));
  finally
    a.Free;
    src.Free;
  end;
end;

procedure TFunctionalTestCase.TestAdditionFunctors;
var
  fi : TAdditionIntegerFunctor;
  fd : TAdditionDoubleFunctor;
  fs : TAdditionStringFunctor;
begin
  fi := TAdditionIntegerFunctor.Create;
  fd := TAdditionDoubleFunctor.Create;
  fs := TAdditionStringFunctor.Create;
  try
    AssertEquals(5, fi.Call(2, 3));
    AssertEquals(4.0, fd.Call(1.5, 2.5), 0);
    AssertEquals('ab', fs.Call('a', 'b'));
  finally
    fi.Free;
    fd.Free;
    fs.Free;
  end;
end;

procedure TFunctionalTestCase.TestMultiplicationFunctors;
var
  fi : TMultiplicationIntegerFunctor;
  fd : TMultiplicationDoubleFunctor;
begin
  fi := TMultiplicationIntegerFunctor.Create;
  fd := TMultiplicationDoubleFunctor.Create;
  try
    AssertEquals(6, fi.Call(2, 3));
    AssertEquals(3.75, fd.Call(1.5, 2.5), 0);
  finally
    fi.Free;
    fd.Free;
  end;
end;

initialization
  RegisterTest(TFunctionalTestCase);
end.
