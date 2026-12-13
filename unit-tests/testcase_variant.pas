unit testcase_variant;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, utils.variant;

type
  TVariantTestCase = class(TTestCase)
  published
    procedure TestVariant2Default;
    procedure TestVariant2SetValue;
    procedure TestVariant2Reassign;
    procedure TestVariant3SetValue;
        procedure TestVariant10SetValue;
    procedure TestVariant2TypedGetters;
    procedure TestVariant2TypedGetterMismatchRaises;
  end;

implementation

type
  TVariant2Test = specialize TVariant2<Integer, String>;
  TVariant3Test = specialize TVariant3<Integer, String, Double>;
  TVariant10Test = specialize TVariant10<Byte, ShortInt, Word, SmallInt,
    LongInt, Int64, Single, Boolean, Char, String>;

procedure TVariantTestCase.TestVariant2Default;
var
  v : TVariant2Test;
  r : TVariantValue;
begin
  v := TVariant2Test.Create;
  r := nil;
  try
    AssertTrue(v.GetType = VALUE_TYPE1);
    r := v.GetValue;
    AssertEquals(0, TVariant2Test.TVariantValue1(r).Value);
  finally
    r.Free;
    v.Free;
  end;
end;

procedure TVariantTestCase.TestVariant2SetValue;
var
  v : TVariant2Test;
  r : TVariantValue;
begin
  v := TVariant2Test.Create;
  r := nil;
  try
    v.SetValue('text');
    AssertTrue(v.GetType = VALUE_TYPE2);
    r := v.GetValue;
    AssertTrue(r is TVariant2Test.TVariantValue2);
    AssertEquals('text', TVariant2Test.TVariantValue2(r).Value);
  finally
    r.Free;
    v.Free;
  end;
end;

procedure TVariantTestCase.TestVariant2Reassign;
var
  v : TVariant2Test;
  r : TVariantValue;
begin
  v := TVariant2Test.Create;
  r := nil;
  try
    v.SetValue('text');
    v.SetValue(15);
    AssertTrue(v.GetType = VALUE_TYPE1);
    r := v.GetValue;
    AssertEquals(15, TVariant2Test.TVariantValue1(r).Value);
  finally
    r.Free;
    v.Free;
  end;
end;

procedure TVariantTestCase.TestVariant3SetValue;
var
  v : TVariant3Test;
  r : TVariantValue;
  d : Double;
begin
  v := TVariant3Test.Create;
  r := nil;
  try
    d := 1.25;
    v.SetValue(d);
    AssertTrue(v.GetType = VALUE_TYPE3);
    r := v.GetValue;
    AssertEquals(1.25, TVariant3Test.TVariantValue3(r).Value, 0);
  finally
    r.Free;
    v.Free;
  end;
end;

procedure TVariantTestCase.TestVariant10SetValue;
var
  v : TVariant10Test;
  r : TVariantValue;
  s : String;
begin
  v := TVariant10Test.Create;
  r := nil;
  try
    s := 'last';
    v.SetValue(s);
    AssertTrue(v.GetType = VALUE_TYPE10);
    r := v.GetValue;
    AssertEquals('last', TVariant10Test.TVariantValue10(r).Value);
  finally
    r.Free;
    v.Free;
  end;
end;

procedure TVariantTestCase.TestVariant2TypedGetters;
var
  v : TVariant2Test;
begin
  v := TVariant2Test.Create;
  try
    AssertEquals(0, v.GetValue1);
    v.SetValue('text');
    AssertEquals('text', v.GetValue2);
    v.SetValue(7);
    AssertEquals(7, v.GetValue1);
  finally
    v.Free;
  end;
end;

procedure TVariantTestCase.TestVariant2TypedGetterMismatchRaises;
var
  v : TVariant2Test;
begin
  v := TVariant2Test.Create;
  try
    v.SetValue(1);
    try
      v.GetValue2;
      Fail('ETypeUndefinedException expected');
    except
      on ETypeUndefinedException do ;
    end;
  finally
    v.Free;
  end;
end;

initialization
  RegisterTest(TVariantTestCase);
end.
