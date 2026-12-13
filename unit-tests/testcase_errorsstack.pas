unit testcase_errorsstack;

{$mode objfpc}{$H+}

interface

uses
    Classes, SysUtils, fpcunit, testregistry, utils.errorsstack
  {$IFDEF USE_OPTIONAL}, utils.optional{$ENDIF}, testhelpers;

type
  TArrayErrorsStackTestCase = class(TTestCase)
  published
    procedure TestEmpty;
    procedure TestPopEmptyRaises;
    procedure TestPush;
    procedure TestPopLIFO;
    procedure TestEnlarge;
        procedure TestIterate;
    procedure TestIterateTopFirst;
    procedure TestIteratorValueOutOfRangeRaises;
  end;

  TListErrorsStackTestCase = class(TTestCase)
  published
    procedure TestEmpty;
    procedure TestPopEmptyRaises;
    procedure TestPush;
    procedure TestPopLIFO;
    procedure TestManyItems;
    procedure TestIterate;
  end;

implementation

type
  TIntArrayStack = specialize TArrayErrorsStack<Integer>;
  TIntListStack = specialize TListErrorsStack<Integer>;

procedure TArrayErrorsStackTestCase.TestEmpty;
var
  s : TIntArrayStack;
begin
  s := TIntArrayStack.Create;
  try
    AssertEquals(0, s.Count);
  finally
    s.Free;
  end;
end;

procedure TArrayErrorsStackTestCase.TestPopEmptyRaises;
var
  s : TIntArrayStack;
begin
  s := TIntArrayStack.Create;
  try
        {$IFDEF USE_OPTIONAL}
    AssertTrue(IsNone(s.Pop));
    {$ELSE}
    try
      s.Pop;
      Fail('EErrorNotExists expected');
    except
      on EErrorNotExists do ;
    end;
    {$ENDIF}
  finally
    s.Free;
  end;
end;

procedure TArrayErrorsStackTestCase.TestPush;
var
  s : TIntArrayStack;
begin
  s := TIntArrayStack.Create;
  try
    s.Push(10);
    s.Push(20);
    AssertEquals(2, s.Count);
  finally
    s.Free;
  end;
end;

procedure TArrayErrorsStackTestCase.TestPopLIFO;
var
  s : TIntArrayStack;
begin
  s := TIntArrayStack.Create;
  try
    s.Push(1);
    s.Push(2);
    s.Push(3);
    AssertEquals(3, Take(s.Pop));
    AssertEquals(2, Take(s.Pop));
    AssertEquals(1, Take(s.Pop));
    AssertEquals(0, s.Count);
  finally
    s.Free;
  end;
end;

procedure TArrayErrorsStackTestCase.TestEnlarge;
var
  s : TIntArrayStack;
  i : Integer;
begin
  s := TIntArrayStack.Create;
  try
    for i := 1 to 1000 do
      s.Push(i);
    AssertEquals(1000, s.Count);
    for i := 1000 downto 1 do
      AssertEquals(i, Take(s.Pop));
  finally
    s.Free;
  end;
end;

procedure TArrayErrorsStackTestCase.TestIterate;
var
  s : TIntArrayStack;
    v : TIntValue;
  i, sum, n : Integer;
begin
  s := TIntArrayStack.Create;
  try
    for i := 1 to 10 do
      s.Push(i);
    sum := 0;
    n := 0;
        for v in s do
    begin
            sum := sum + Take(v);
      Inc(n);
    end;
    AssertEquals(10, n);
    AssertEquals(55, sum);
  finally
    s.Free;
  end;
end;

procedure TArrayErrorsStackTestCase.TestIterateTopFirst;
var
  s : TIntArrayStack;
    v : TIntValue;
  i, expected : Integer;
begin
  s := TIntArrayStack.Create;
  try
    for i := 1 to 20 do
      s.Push(i);
    expected := 20;
        for v in s do
    begin
            AssertEquals(expected, Take(v));
      Dec(expected);
    end;
    AssertEquals(0, expected);
  finally
    s.Free;
  end;
end;

procedure TArrayErrorsStackTestCase.TestIteratorValueOutOfRangeRaises;
var
  s : TIntArrayStack;
  it : TIntArrayStack.TIterator;
begin
  s := TIntArrayStack.Create;
  it := s.FirstEntry;
  try
        {$IFDEF USE_OPTIONAL}
    AssertTrue(IsNone(it.Value));
    {$ELSE}
    try
      it.Value;
      Fail('EErrorNotExists expected');
    except
      on EErrorNotExists do ;
    end;
    {$ENDIF}
  finally
    it.Free;
    s.Free;
  end;
end;

procedure TListErrorsStackTestCase.TestEmpty;
var
  s : TIntListStack;
begin
  s := TIntListStack.Create;
  try
    AssertEquals(0, s.Count);
  finally
    s.Free;
  end;
end;

procedure TListErrorsStackTestCase.TestPopEmptyRaises;
var
  s : TIntListStack;
begin
  s := TIntListStack.Create;
  try
        {$IFDEF USE_OPTIONAL}
    AssertTrue(IsNone(s.Pop));
    {$ELSE}
    try
      s.Pop;
      Fail('EErrorNotExists expected');
    except
      on EErrorNotExists do ;
    end;
    {$ENDIF}
  finally
    s.Free;
  end;
end;

procedure TListErrorsStackTestCase.TestPush;
var
  s : TIntListStack;
begin
  s := TIntListStack.Create;
  try
    s.Push(10);
    s.Push(20);
    AssertEquals(2, s.Count);
  finally
    s.Free;
  end;
end;

procedure TListErrorsStackTestCase.TestPopLIFO;
var
  s : TIntListStack;
begin
  s := TIntListStack.Create;
  try
    s.Push(1);
    s.Push(2);
    s.Push(3);
    AssertEquals(3, Take(s.Pop));
    AssertEquals(2, Take(s.Pop));
    AssertEquals(1, Take(s.Pop));
    AssertEquals(0, s.Count);
  finally
    s.Free;
  end;
end;

procedure TListErrorsStackTestCase.TestManyItems;
var
  s : TIntListStack;
  i : Integer;
begin
  s := TIntListStack.Create;
  try
    for i := 1 to 1000 do
      s.Push(i);
    AssertEquals(1000, s.Count);
    for i := 1000 downto 1 do
      AssertEquals(i, Take(s.Pop));
  finally
    s.Free;
  end;
end;

procedure TListErrorsStackTestCase.TestIterate;
var
  s : TIntListStack;
    v : TIntValue;
  i, expected : Integer;
begin
  s := TIntListStack.Create;
  try
    for i := 1 to 5 do
      s.Push(i);
    expected := 5;
        for v in s do
    begin
            AssertEquals(expected, Take(v));
      Dec(expected);
    end;
    AssertEquals(0, expected);
  finally
    s.Free;
  end;
end;

initialization
  RegisterTest(TArrayErrorsStackTestCase);
  RegisterTest(TListErrorsStackTestCase);
end.
