unit testcase_result;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, utils.result;

type
  TResultTestCase = class(TTestCase)
  published
    procedure TestValue;
    procedure TestError;
    procedure TestValueOnErrorRaises;
    procedure TestErrorOnValueRaises;
    procedure TestVoidResultOk;
    procedure TestVoidResultError;
    procedure TestVoidResultErrorOnOkRaises;
  end;

implementation

type
  TIntegerResult = specialize TResult<Integer, String>;
  TStringVoidResult = specialize TVoidResult<String>;

procedure TResultTestCase.TestValue;
var
  r : TIntegerResult;
begin
  r := TIntegerResult.CreateValue(42);
  try
    AssertTrue(r.IsOk);
    AssertFalse(r.IsErr);
    AssertEquals(42, r.Value);
  finally
    r.Free;
  end;
end;

procedure TResultTestCase.TestError;
var
  r : TIntegerResult;
begin
  r := TIntegerResult.CreateError('failure');
  try
    AssertTrue(r.IsErr);
    AssertFalse(r.IsOk);
    AssertEquals('failure', r.Error);
  finally
    r.Free;
  end;
end;

procedure TResultTestCase.TestValueOnErrorRaises;
var
  r : TIntegerResult;
begin
  r := TIntegerResult.CreateError('failure');
  try
    try
      r.Value;
      Fail('TValueNotExistsException expected');
    except
      on TValueNotExistsException do ;
    end;
  finally
    r.Free;
  end;
end;

procedure TResultTestCase.TestErrorOnValueRaises;
var
  r : TIntegerResult;
begin
  r := TIntegerResult.CreateValue(1);
  try
    try
      r.Error;
      Fail('TErrorNotExistsException expected');
    except
      on TErrorNotExistsException do ;
    end;
  finally
    r.Free;
  end;
end;

procedure TResultTestCase.TestVoidResultOk;
var
  r : TStringVoidResult;
begin
  r := TStringVoidResult.CreateValue;
  try
    AssertTrue(r.IsOk);
    AssertFalse(r.IsErr);
  finally
    r.Free;
  end;
end;

procedure TResultTestCase.TestVoidResultError;
var
  r : TStringVoidResult;
begin
  r := TStringVoidResult.CreateError('bad');
  try
    AssertTrue(r.IsErr);
    AssertEquals('bad', r.Error);
  finally
    r.Free;
  end;
end;

procedure TResultTestCase.TestVoidResultErrorOnOkRaises;
var
  r : TStringVoidResult;
begin
  r := TStringVoidResult.CreateValue;
  try
    try
      r.Error;
      Fail('TErrorNotExistsException expected');
    except
      on TErrorNotExistsException do ;
    end;
  finally
    r.Free;
  end;
end;

initialization
  RegisterTest(TResultTestCase);
end.
