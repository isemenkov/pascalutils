unit testcase_optional;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, utils.optional;

type
  TOptionalTestCase = class(TTestCase)
  published
    procedure TestSome;
    procedure TestNone;
    procedure TestUnwrapNoneRaises;
    procedure TestStringSome;
  end;

implementation

type
  TIntegerOptional = specialize TOptional<Integer>;
  TStringOptional = specialize TOptional<String>;

procedure TOptionalTestCase.TestSome;
var
  o : TIntegerOptional;
begin
  o := TIntegerOptional.Create(7);
  try
    AssertTrue(o.IsSome);
    AssertFalse(o.IsNone);
    AssertEquals(7, o.Unwrap);
  finally
    o.Free;
  end;
end;

procedure TOptionalTestCase.TestNone;
var
  o : TIntegerOptional;
begin
  o := TIntegerOptional.Create;
  try
    AssertTrue(o.IsNone);
    AssertFalse(o.IsSome);
  finally
    o.Free;
  end;
end;

procedure TOptionalTestCase.TestUnwrapNoneRaises;
var
  o : TIntegerOptional;
begin
  o := TIntegerOptional.Create;
  try
    try
      o.Unwrap;
      Fail('TNoneValueException expected');
    except
      on TNoneValueException do ;
    end;
  finally
    o.Free;
  end;
end;

procedure TOptionalTestCase.TestStringSome;
var
  o : TStringOptional;
begin
  o := TStringOptional.Create('abc');
  try
    AssertEquals('abc', o.Unwrap);
  finally
    o.Free;
  end;
end;

initialization
  RegisterTest(TOptionalTestCase);
end.
