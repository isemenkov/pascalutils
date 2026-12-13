unit testcase_datasize;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, utils.datasize;

type
  TDataSizeTestCase = class(TTestCase)
  private
    FSize : TDataSize;
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure TestDefault;
    procedure TestSetBytes;
    procedure TestBytesOverflowToKilobytes;
    procedure TestCascadeOverflow;
    procedure TestToBytes;
    procedure TestToKilobytes;
    procedure TestToMegabytes;
    procedure TestTerabyteToBytes;
    procedure TestToStringBytes;
    procedure TestToStringMegabytes;
    procedure TestToStringSuffix;
  end;

implementation

procedure TDataSizeTestCase.SetUp;
begin
  FSize := TDataSize.Create;
end;

procedure TDataSizeTestCase.TearDown;
begin
  FreeAndNil(FSize);
end;

procedure TDataSizeTestCase.TestDefault;
begin
  AssertEquals(0, FSize.Bytes);
  AssertEquals(0, FSize.Kilobytes);
  AssertEquals(0, FSize.Megabytes);
  AssertEquals(0, FSize.Gigabytes);
  AssertEquals(0, FSize.Terabytes);
  AssertEquals(0, FSize.ToBytes);
end;

procedure TDataSizeTestCase.TestSetBytes;
begin
  FSize.Bytes := 512;
  AssertEquals(512, FSize.Bytes);
  AssertEquals(512, FSize.b);
  AssertEquals(0, FSize.Kilobytes);
end;

procedure TDataSizeTestCase.TestBytesOverflowToKilobytes;
begin
  FSize.Bytes := 1536;
  AssertEquals(512, FSize.Bytes);
  AssertEquals(1, FSize.Kilobytes);
  AssertEquals(1536, FSize.ToBytes);
end;

procedure TDataSizeTestCase.TestCascadeOverflow;
begin
  FSize.Kilobytes := 1024 * 1024 + 3;
  AssertEquals(3, FSize.Kilobytes);
  AssertEquals(0, FSize.Megabytes);
  AssertEquals(1, FSize.Gigabytes);
end;

procedure TDataSizeTestCase.TestToBytes;
begin
  FSize.Megabytes := 2;
  FSize.Kilobytes := 1;
  FSize.Bytes := 1;
  AssertEquals(2 * 1048576 + 1024 + 1, FSize.ToBytes);
end;

procedure TDataSizeTestCase.TestToKilobytes;
begin
  FSize.Gigabytes := 1;
  FSize.Megabytes := 1;
  AssertEquals(1048576 + 1024, FSize.ToKilobytes);
end;

procedure TDataSizeTestCase.TestToMegabytes;
begin
  FSize.Terabytes := 1;
  FSize.Gigabytes := 2;
  AssertEquals(1048576 + 2048, FSize.ToMegabytes);
end;

procedure TDataSizeTestCase.TestTerabyteToBytes;
begin
  FSize.Terabytes := 1;
  AssertEquals(Int64(1099511627776), FSize.ToBytes);
end;

procedure TDataSizeTestCase.TestToStringBytes;
begin
  FSize.Bytes := 42;
  AssertEquals('42 B', FSize.ToString);
end;

procedure TDataSizeTestCase.TestToStringMegabytes;
begin
  FSize.Megabytes := 3;
  FSize.Kilobytes := 5;
  AssertEquals('3,05 MiB', FSize.ToString);
end;

procedure TDataSizeTestCase.TestToStringSuffix;
begin
  FSize.Bytes := 1;
  AssertEquals('1 B free', FSize.ToString(' free'));
end;

initialization
  RegisterTest(TDataSizeTestCase);
end.
