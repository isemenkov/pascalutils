unit testhelpers;

{$mode objfpc}{$H+}

interface

uses
  SysUtils{$IFDEF USE_OPTIONAL}, utils.optional{$ENDIF};

type
  TIntValue = {$IFDEF USE_OPTIONAL}specialize TOptional<Integer>{$ELSE}Integer
    {$ENDIF};

function Take(AValue : TIntValue) : Integer;
{$IFDEF USE_OPTIONAL}
function IsNone(AValue : TIntValue) : Boolean;
{$ENDIF}

implementation

function Take(AValue : TIntValue) : Integer;
begin
  {$IFDEF USE_OPTIONAL}
  try
    Result := AValue.Unwrap;
  finally
    AValue.Free;
  end;
  {$ELSE}
    Result := AValue;
  {$ENDIF}
end;

{$IFDEF USE_OPTIONAL}
function IsNone(AValue : TIntValue) : Boolean;
begin
  try
    Result := AValue.IsNone;
  finally
    AValue.Free;
  end;
end;
{$ENDIF}

end.
