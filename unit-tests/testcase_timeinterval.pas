unit testcase_timeinterval;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, utils.timeinterval;

type
  TTimeIntervalTestCase = class(TTestCase)
  private
    FInterval : TTimeInterval;
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure TestDefault;
    procedure TestSetters;
    procedure TestMicrosecondsOverflow;
    procedure TestMillisecondsOverflow;
    procedure TestSecondsCascadeToHours;
    procedure TestToMicroseconds;
    procedure TestToMilliseconds;
    procedure TestToSeconds;
    procedure TestToMinutes;
    procedure TestToHours;
    procedure TestToString;
  end;

implementation

procedure TTimeIntervalTestCase.SetUp;
begin
  FInterval := TTimeInterval.Create;
end;

procedure TTimeIntervalTestCase.TearDown;
begin
  FreeAndNil(FInterval);
end;

procedure TTimeIntervalTestCase.TestDefault;
begin
  AssertEquals(0, FInterval.Microseconds);
  AssertEquals(0, FInterval.Milliseconds);
  AssertEquals(0, FInterval.Seconds);
  AssertEquals(0, FInterval.Minutes);
  AssertEquals(0, FInterval.Hours);
  AssertEquals(0, FInterval.ToMicroseconds);
end;

procedure TTimeIntervalTestCase.TestSetters;
begin
  FInterval.us := 5;
  FInterval.ms := 6;
  FInterval.s := 7;
  FInterval.m := 8;
  FInterval.h := 9;
  AssertEquals(5, FInterval.Microseconds);
  AssertEquals(6, FInterval.Milliseconds);
  AssertEquals(7, FInterval.Seconds);
  AssertEquals(8, FInterval.Minutes);
  AssertEquals(9, FInterval.Hours);
end;

procedure TTimeIntervalTestCase.TestMicrosecondsOverflow;
begin
  FInterval.Microseconds := 2500;
  AssertEquals(500, FInterval.Microseconds);
  AssertEquals(2, FInterval.Milliseconds);
end;

procedure TTimeIntervalTestCase.TestMillisecondsOverflow;
begin
  FInterval.Milliseconds := 1500;
  AssertEquals(500, FInterval.Milliseconds);
  AssertEquals(1, FInterval.Seconds);
end;

procedure TTimeIntervalTestCase.TestSecondsCascadeToHours;
begin
  FInterval.Seconds := 3725;
  AssertEquals(5, FInterval.Seconds);
  AssertEquals(2, FInterval.Minutes);
  AssertEquals(1, FInterval.Hours);
end;

procedure TTimeIntervalTestCase.TestToMicroseconds;
begin
  FInterval.Seconds := 1;
  FInterval.Milliseconds := 2;
  FInterval.Microseconds := 3;
  AssertEquals(1002003, FInterval.ToMicroseconds);
end;

procedure TTimeIntervalTestCase.TestToMilliseconds;
begin
  FInterval.Minutes := 2;
  FInterval.Milliseconds := 5;
  AssertEquals(120005, FInterval.ToMilliseconds);
end;

procedure TTimeIntervalTestCase.TestToSeconds;
begin
  FInterval.Hours := 1;
  FInterval.Minutes := 1;
  FInterval.Seconds := 1;
  AssertEquals(3661, FInterval.ToSeconds);
end;

procedure TTimeIntervalTestCase.TestToMinutes;
begin
  FInterval.Hours := 2;
  FInterval.Minutes := 30;
  AssertEquals(150, FInterval.ToMinutes);
end;

procedure TTimeIntervalTestCase.TestToHours;
begin
  FInterval.Hours := 48;
  AssertEquals(48, FInterval.ToHours);
end;

procedure TTimeIntervalTestCase.TestToString;
begin
  FInterval.Hours := 1;
  FInterval.Minutes := 2;
  FInterval.Seconds := 3;
  FInterval.Milliseconds := 4;
  FInterval.Microseconds := 5;
  AssertEquals('01:02:03.004005', FInterval.ToString);
  AssertEquals('01:02:03.004005s', FInterval.ToString('s'));
end;

initialization
  RegisterTest(TTimeIntervalTestCase);
end.
