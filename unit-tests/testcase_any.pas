unit testcase_any;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, utils.any;

type
  TAnyTestCase = class(TTestCase)
  published
    procedure TestIntegerValue;
    procedure TestStringValue;
    procedure TestIsAnyValue;
  end;

implementation

type
  TPointValue = specialize TAny<TPoint>;

procedure TAnyTestCase.TestIntegerValue;
var
  v : TIntegerValue;
begin
  v := TIntegerValue.Create(-42);
  try
    AssertEquals(-42, v.Value);
  finally
    v.Free;
  end;
end;

procedure TAnyTestCase.TestStringValue;
var
  v : TStringValue;
begin
  v := TStringValue.Create('hello');
  try
    AssertEquals('hello', v.Value);
  finally
    v.Free;
  end;
end;

procedure TAnyTestCase.TestIsAnyValue;
var
  v : TPointValue;
begin
  v := TPointValue.Create(Point(3, 4));
  try
    AssertTrue(v is TAnyValue);
    AssertEquals(3, v.Value.X);
    AssertEquals(4, v.Value.Y);
  finally
    v.Free;
  end;
end;

initialization
  RegisterTest(TAnyTestCase);
end.
