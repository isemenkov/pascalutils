program pascalutils_testproject;

{$mode objfpc}{$H+}

uses
  Classes, consoletestrunner, testcase_any, testcase_optional, testcase_result,
  testcase_pair, testcase_tuple, testcase_variant, testcase_functor,
  testcase_errorsstack, testcase_enumerate, testcase_functional,
  testcase_datasize, testcase_timeinterval, testcase_cstring;

var
  App : TTestRunner;

begin
  DefaultFormat := fPlain;
  DefaultRunAllTests := True;
  App := TTestRunner.Create(nil);
  App.Initialize;
  App.Title := 'PascalUtils unit tests';
  App.Run;
  App.Free;
end.
