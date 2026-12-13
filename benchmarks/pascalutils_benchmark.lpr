program pascalutils_benchmark;

{$mode objfpc}{$H+}

uses
  SysUtils, DateUtils, utils.errorsstack, utils.enumerate, utils.functor,
  utils.functional, utils.variant, utils.result, utils.optional,
    utils.datasize, utils.timeinterval;

type
  TIntArrayStack = specialize TArrayErrorsStack<Integer>;
  TIntListStack = specialize TListErrorsStack<Integer>;
  TIntSum = specialize TAccumulate<Integer, TIntListStack.TIterator,
    TAdditionIntegerFunctor>;
  TIntEnumerator = specialize TEnumerator<Integer, TIntListStack.TIterator>;
  TIntVariant = specialize TVariant2<Integer, String>;
  TIntResult = specialize TResult<Integer, String>;
  TIntOptional = specialize TOptional<Integer>;

  TSquareFunctor = class(specialize TUnaryFunctor<Integer, Integer>)
  public
    function Call(AValue : Integer) : Integer; override;
  end;

  TIsEvenFunctor = class(specialize TUnaryFunctor<Integer, Boolean>)
  public
    function Call(AValue : Integer) : Boolean; override;
  end;

  TIntMap = specialize TMap<Integer, TIntListStack.TIterator, TSquareFunctor>;
  TIntFilter = specialize TFilterEnumerator<Integer, TIntListStack.TIterator,
    TIsEvenFunctor>;

    TBenchProc = procedure (N : Integer);

  TIntValue = {$IFDEF USE_OPTIONAL}TIntOptional{$ELSE}Integer{$ENDIF};

var
  OldMM, CountingMM : TMemoryManager;
  AllocCount : QWord = 0;
  Sink : Int64 = 0;

function CountingGetMem(Size : PtrUInt) : Pointer;
begin
  Inc(AllocCount);
  Result := OldMM.GetMem(Size);
end;

function CountingAllocMem(Size : PtrUInt) : Pointer;
begin
  Inc(AllocCount);
  Result := OldMM.AllocMem(Size);
end;

function Take(AValue : TIntValue) : Integer;
begin
  {$IFDEF USE_OPTIONAL}
  Result := AValue.Unwrap;
  AValue.Free;
  {$ELSE}
  Result := AValue;
  {$ENDIF}
end;

function TSquareFunctor.Call(AValue : Integer) : Integer;
begin
  Result := AValue * AValue;
end;

function TIsEvenFunctor.Call(AValue : Integer) : Boolean;
begin
  Result := (AValue mod 2) = 0;
end;

function FilledListStack(N : Integer) : TIntListStack;
var
  i : Integer;
begin
  Result := TIntListStack.Create;
  for i := 1 to N do
    Result.Push(i);
end;

procedure BenchArrayStackPushPop(N : Integer);
var
  s : TIntArrayStack;
  i : Integer;
begin
  s := TIntArrayStack.Create;
  for i := 1 to N do
    s.Push(i);
  for i := 1 to N do
    Inc(Sink, Take(s.Pop));
  s.Free;
end;

procedure BenchListStackPushPop(N : Integer);
var
  s : TIntListStack;
  i : Integer;
begin
  s := TIntListStack.Create;
  for i := 1 to N do
    s.Push(i);
  for i := 1 to N do
    Inc(Sink, Take(s.Pop));
  s.Free;
end;

procedure BenchArrayStackIterate(N : Integer);
var
  s : TIntArrayStack;
    i : Integer;
  v : TIntValue;
begin
  s := TIntArrayStack.Create;
  for i := 1 to N do
    s.Push(i);
  for v in s do
        Inc(Sink, Take(v));
  s.Free;
end;

procedure BenchListStackIterate(N : Integer);
var
  s : TIntListStack;
    v : TIntValue;
begin
  s := FilledListStack(N);
  for v in s do
        Inc(Sink, Take(v));
  s.Free;
end;

procedure BenchAccumulate(N : Integer);
var
  s : TIntListStack;
  src : TIntListStack.TIterator;
  a : TIntSum;
begin
  s := FilledListStack(N);
  src := s.FirstEntry;
  a := TIntSum.Create(src, 0);
  Inc(Sink, a.Value);
  a.Free;
  src.Free;
  s.Free;
end;

procedure BenchMap(N : Integer);
var
  s : TIntListStack;
  src : TIntListStack.TIterator;
  m : TIntMap;
  it : TIntMap.TIterator;
  f : TSquareFunctor;
begin
  s := FilledListStack(N);
  f := TSquareFunctor.Create;
  src := s.FirstEntry;
  m := TIntMap.Create(src, f);
  for it in m do
    Inc(Sink, Take(it.Value));
  m.Free;
  src.Free;
  f.Free;
  s.Free;
end;

procedure BenchEnumerator(N : Integer);
var
  s : TIntListStack;
  src : TIntListStack.TIterator;
  e : TIntEnumerator;
  it : TIntEnumerator.TIterator;
begin
  s := FilledListStack(N);
  src := s.FirstEntry;
  e := TIntEnumerator.Create(src);
  for it in e do
    Inc(Sink, it.Index);
  e.Free;
  src.Free;
  s.Free;
end;

procedure BenchFilter(N : Integer);
var
  s : TIntListStack;
  src : TIntListStack.TIterator;
  e : TIntFilter;
  it : TIntFilter.TIterator;
  f : TIsEvenFunctor;
begin
  s := FilledListStack(N);
  f := TIsEvenFunctor.Create;
  src := s.FirstEntry;
  e := TIntFilter.Create(src, f);
  for it in e do
    Inc(Sink, Take(it.Value));
  e.Free;
  src.Free;
  f.Free;
  s.Free;
end;

procedure BenchVariantSet(N : Integer);
var
  v : TIntVariant;
  i : Integer;
begin
  v := TIntVariant.Create;
  for i := 1 to N do
    if Odd(i) then
      v.SetValue(i)
    else
      v.SetValue('x');
  v.Free;
end;

procedure BenchVariantGet(N : Integer);
var
  v : TIntVariant;
  r : TVariantValue;
  i : Integer;
begin
  v := TIntVariant.Create;
  v.SetValue(42);
  for i := 1 to N do
  begin
    r := v.GetValue;
    Inc(Sink, PtrUInt(r) and 1);
    r.Free;
  end;
  v.Free;
end;

procedure BenchVariantGetTyped(N : Integer);
var
  v : TIntVariant;
  i : Integer;
begin
  v := TIntVariant.Create;
  v.SetValue(42);
  for i := 1 to N do
    Inc(Sink, v.GetValue1);
  v.Free;
end;

procedure BenchResult(N : Integer);
var
  r : TIntResult;
  i : Integer;
begin
  for i := 1 to N do
  begin
    r := TIntResult.CreateValue(i);
    Inc(Sink, r.Value);
    r.Free;
  end;
end;

procedure BenchOptional(N : Integer);
var
  o : TIntOptional;
  i : Integer;
begin
  for i := 1 to N do
  begin
    o := TIntOptional.Create(i);
    Inc(Sink, o.Unwrap);
    o.Free;
  end;
end;

procedure BenchDataSize(N : Integer);
var
  d : TDataSize;
  i : Integer;
begin
  for i := 1 to N do
  begin
    d := TDataSize.Create;
    d.Bytes := Int64(i) * 4099;
    Inc(Sink, d.ToBytes);
    d.Free;
  end;
end;

procedure BenchTimeInterval(N : Integer);
var
  t : TTimeInterval;
  i : Integer;
begin
  for i := 1 to N do
  begin
    t := TTimeInterval.Create;
    t.Microseconds := Int64(i) * 1000003;
    Inc(Sink, t.ToMicroseconds);
    t.Free;
  end;
end;

procedure Run(const AName : String; AProc : TBenchProc; N : Integer);
var
  start : TDateTime;
  ms : Int64;
  allocs : QWord;
  heapBefore, leaked : PtrInt;
begin
  AProc(N div 100);
  heapBefore := GetFPCHeapStatus.CurrHeapUsed;
  AllocCount := 0;
  start := Now;
  AProc(N);
  ms := MilliSecondsBetween(Now, start);
  allocs := AllocCount;
  leaked := PtrInt(GetFPCHeapStatus.CurrHeapUsed) - heapBefore;
  WriteLn(Format('%-26s %10d %8d %12.1f %10.2f %14d',
    [AName, N, ms, ms * 1e6 / N, allocs / N, leaked]));
end;

var
  Scale : Integer = 1;

begin
  if ParamCount > 0 then
    Scale := StrToIntDef(ParamStr(1), 1);

  GetMemoryManager(OldMM);
  CountingMM := OldMM;
  CountingMM.GetMem := @CountingGetMem;
  CountingMM.AllocMem := @CountingAllocMem;
  SetMemoryManager(CountingMM);

  WriteLn(Format('%-26s %10s %8s %12s %10s %14s',
    ['benchmark', 'n', 'ms', 'ns/op', 'allocs/op', 'leaked bytes']));
  Run('ArrayErrorsStack push/pop', @BenchArrayStackPushPop, 2000000 * Scale);
  Run('ListErrorsStack push/pop', @BenchListStackPushPop, 2000000 * Scale);
  Run('ArrayErrorsStack for-in', @BenchArrayStackIterate, 2000000 * Scale);
  Run('ListErrorsStack for-in', @BenchListStackIterate, 2000000 * Scale);
  Run('TAccumulate', @BenchAccumulate, 1000000 * Scale);
  Run('TMap for-in', @BenchMap, 1000000 * Scale);
  Run('TEnumerator for-in', @BenchEnumerator, 1000000 * Scale);
  Run('TFilterEnumerator for-in', @BenchFilter, 1000000 * Scale);
  Run('TVariant2.SetValue', @BenchVariantSet, 2000000 * Scale);
  Run('TVariant2.GetValue', @BenchVariantGet, 2000000 * Scale);
  Run('TVariant2.GetValue1', @BenchVariantGetTyped, 2000000 * Scale);
  Run('TResult create/free', @BenchResult, 2000000 * Scale);
  Run('TOptional create/free', @BenchOptional, 2000000 * Scale);
  Run('TDataSize create/free', @BenchDataSize, 1000000 * Scale);
  Run('TTimeInterval create/free', @BenchTimeInterval, 1000000 * Scale);

  SetMemoryManager(OldMM);
  if Sink = 0 then
    WriteLn;
end.
