(******************************************************************************)
(*                                PascalUtils                                 *)
(*          delphi and object pascal library of utils data structures         *)
(*                                                                            *)
(* Copyright (c) 2021                                       Ivan Semenkov     *)
(* https://github.com/isemenkov/pascalutils                 ivan@semenkov.pro *)
(*                                                          Ukraine           *)
(******************************************************************************)
(*                                                                            *)
(* Permission is hereby  granted, free of  charge, to any  person obtaining a *)
(* copy of this software and associated documentation files (the "Software"), *)
(* to deal in the Software without  restriction, including without limitation *)
(* the rights  to use, copy,  modify, merge, publish, distribute, sublicense, *)
(* and/or  sell copies of  the Software,  and to permit  persons to  whom the *)
(* Software  is  furnished  to  do so, subject  to the following  conditions: *)
(*                                                                            *)
(* The above copyright notice and this permission notice shall be included in *)
(* all copies or substantial portions of the Software.                        *)
(*                                                                            *)
(* THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR *)
(* IMPLIED, INCLUDING BUT NOT  LIMITED TO THE WARRANTIES  OF MERCHANTABILITY, *)
(* FITNESS FOR A  PARTICULAR PURPOSE AND  NONINFRINGEMENT. IN NO  EVENT SHALL *)
(* THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER *)
(* LIABILITY,  WHETHER IN AN ACTION OF  CONTRACT, TORT OR  OTHERWISE, ARISING *)
(* FROM,  OUT OF OR  IN  CONNECTION WITH THE  SOFTWARE OR  THE  USE  OR OTHER *)
(* DEALINGS IN THE SOFTWARE.                                                  *)
(*                                                                            *)
(******************************************************************************)

unit utils.variant;

{$IFDEF FPC}
  {$mode objfpc}{$H+}
{$ENDIF}
{$IFOPT D+}
  {$DEFINE DEBUG}
{$ENDIF}

interface

uses    
  SysUtils;

type
  { Variant value undeined type. }
  ETypeUndefinedException = class(Exception);

  { Wrapper for variant custom value. } 
  TVariantValue = class
  end;

  { Generic for custom variant value implementation. }
  {$IFDEF FPC}generic{$ENDIF} TVariantResultValue<T> = class(TVariantValue)
  public
    constructor Create(AValue : T);
    destructor Destroy; override;
  protected
    FValue : T;
  protected
    { Return concreate variant item value. }
    function Value : T;
  end;

  TValueType = (
    VALUE_TYPE1,
    VALUE_TYPE2,
    VALUE_TYPE3,
    VALUE_TYPE4,
    VALUE_TYPE5,
    VALUE_TYPE6,
    VALUE_TYPE7,
    VALUE_TYPE8,
    VALUE_TYPE9,
    VALUE_TYPE10
  );

  {$IFDEF FPC}generic{$ENDIF} TVariant2<T1, T2> = class
  public
    type
      TVariantValue1 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T1>;
      TVariantValue2 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T2>;
  public
    constructor Create;
    destructor Destroy; override;

    { Return variant value type. }
    function GetType : TValueType;

    { Return variant value. }
    function GetValue : TVariantValue;

    { Set variant value to T1. }
    procedure SetValue (AValue : T1); overload;

    { Set variant value to T2. }
    procedure SetValue (AValue : T2); overload;

    { Return variant value as T1. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue1 : T1;

    { Return variant value as T2. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue2 : T2;
  protected
    type
      { Variant data container. }
      TValueData = record
        ValueType : TValueType;
        Value1 : T1;
        Value2 : T2;
      end;
  protected
    procedure DeleteValue;
  protected
    FValue : TValueData;
  end;

  {$IFDEF FPC}generic{$ENDIF} TVariant3<T1, T2, T3> = class
  public
    type
      TVariantValue1 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T1>;
      TVariantValue2 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T2>;
      TVariantValue3 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T3>;
  public
    constructor Create;
    destructor Destroy; override;

    { Return variant value type. }
    function GetType : TValueType;

    { Return variant value. }
    function GetValue : TVariantValue;

    { Set variant value to T1. }
    procedure SetValue (AValue : T1); overload;

    { Set variant value to T2. }
    procedure SetValue (AValue : T2); overload;

    { Set variant value to T3. }
    procedure SetValue (AValue : T3); overload;

    { Return variant value as T1. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue1 : T1;

    { Return variant value as T2. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue2 : T2;

    { Return variant value as T3. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue3 : T3;
  protected
    type
      { Variant data container. }
      TValueData = record
        ValueType : TValueType;
        Value1 : T1;
        Value2 : T2;
        Value3 : T3;
      end;
  protected
    procedure DeleteValue;
  protected
    FValue : TValueData;
  end;

  {$IFDEF FPC}generic{$ENDIF} TVariant4<T1, T2, T3, T4> = class
  public
    type
      TVariantValue1 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T1>;
      TVariantValue2 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T2>;
      TVariantValue3 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T3>;
      TVariantValue4 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T4>;
  public
    constructor Create;
    destructor Destroy; override;

    { Return variant value type. }
    function GetType : TValueType;

    { Return variant value. }
    function GetValue : TVariantValue;

    { Set variant value to T1. }
    procedure SetValue (AValue : T1); overload;

    { Set variant value to T2. }
    procedure SetValue (AValue : T2); overload;

    { Set variant value to T3. }
    procedure SetValue (AValue : T3); overload;

    { Set variant value to T4. }
    procedure SetValue (AValue : T4); overload;

    { Return variant value as T1. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue1 : T1;

    { Return variant value as T2. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue2 : T2;

    { Return variant value as T3. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue3 : T3;

    { Return variant value as T4. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue4 : T4;
  protected
    type
      { Variant data container. }
      TValueData = record
        ValueType : TValueType;
        Value1 : T1;
        Value2 : T2;
        Value3 : T3;
        Value4 : T4;
      end;
  protected
    procedure DeleteValue;
  protected
    FValue : TValueData;
  end;

  {$IFDEF FPC}generic{$ENDIF} TVariant5<T1, T2, T3, T4, T5> = class
  public
    type
      TVariantValue1 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T1>;
      TVariantValue2 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T2>;
      TVariantValue3 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T3>;
      TVariantValue4 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T4>;
      TVariantValue5 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T5>;
  public
    constructor Create;
    destructor Destroy; override;

    { Return variant value type. }
    function GetType : TValueType;

    { Return variant value. }
    function GetValue : TVariantValue;

    { Set variant value to T1. }
    procedure SetValue (AValue : T1); overload;

    { Set variant value to T2. }
    procedure SetValue (AValue : T2); overload;

    { Set variant value to T3. }
    procedure SetValue (AValue : T3); overload;

    { Set variant value to T4. }
    procedure SetValue (AValue : T4); overload;

    { Set variant value to T5. }
    procedure SetValue (AValue : T5); overload;

    { Return variant value as T1. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue1 : T1;

    { Return variant value as T2. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue2 : T2;

    { Return variant value as T3. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue3 : T3;

    { Return variant value as T4. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue4 : T4;

    { Return variant value as T5. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue5 : T5;
  protected
    type
      { Variant data container. }
      TValueData = record
        ValueType : TValueType;
        Value1 : T1;
        Value2 : T2;
        Value3 : T3;
        Value4 : T4;
        Value5 : T5;
      end;
  protected
    procedure DeleteValue;
  protected
    FValue : TValueData;
  end;

  {$IFDEF FPC}generic{$ENDIF} TVariant6<T1, T2, T3, T4, T5, T6> = class
  public
    type
      TVariantValue1 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T1>;
      TVariantValue2 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T2>;
      TVariantValue3 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T3>;
      TVariantValue4 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T4>;
      TVariantValue5 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T5>;
      TVariantValue6 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T6>;
  public
    constructor Create;
    destructor Destroy; override;

    { Return variant value type. }
    function GetType : TValueType;

    { Return variant value. }
    function GetValue : TVariantValue;

    { Set variant value to T1. }
    procedure SetValue (AValue : T1); overload;

    { Set variant value to T2. }
    procedure SetValue (AValue : T2); overload;

    { Set variant value to T3. }
    procedure SetValue (AValue : T3); overload;

    { Set variant value to T4. }
    procedure SetValue (AValue : T4); overload;

    { Set variant value to T5. }
    procedure SetValue (AValue : T5); overload;

    { Set variant value to T6. }
    procedure SetValue (AValue : T6); overload;

    { Return variant value as T1. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue1 : T1;

    { Return variant value as T2. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue2 : T2;

    { Return variant value as T3. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue3 : T3;

    { Return variant value as T4. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue4 : T4;

    { Return variant value as T5. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue5 : T5;

    { Return variant value as T6. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue6 : T6;
  protected
    type
      { Variant data container. }
      TValueData = record
        ValueType : TValueType;
        Value1 : T1;
        Value2 : T2;
        Value3 : T3;
        Value4 : T4;
        Value5 : T5;
        Value6 : T6;
      end;
  protected
    procedure DeleteValue;
  protected
    FValue : TValueData;
  end;

  {$IFDEF FPC}generic{$ENDIF} TVariant7<T1, T2, T3, T4, T5, T6, T7> = class
  public
    type
      TVariantValue1 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T1>;
      TVariantValue2 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T2>;
      TVariantValue3 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T3>;
      TVariantValue4 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T4>;
      TVariantValue5 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T5>;
      TVariantValue6 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T6>;
      TVariantValue7 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T7>;
  public
    constructor Create;
    destructor Destroy; override;

    { Return variant value type. }
    function GetType : TValueType;

    { Return variant value. }
    function GetValue : TVariantValue;

    { Set variant value to T1. }
    procedure SetValue (AValue : T1); overload;

    { Set variant value to T2. }
    procedure SetValue (AValue : T2); overload;

    { Set variant value to T3. }
    procedure SetValue (AValue : T3); overload;

    { Set variant value to T4. }
    procedure SetValue (AValue : T4); overload;

    { Set variant value to T5. }
    procedure SetValue (AValue : T5); overload;

    { Set variant value to T6. }
    procedure SetValue (AValue : T6); overload;

    { Set variant value to T7. }
    procedure SetValue (AValue : T7); overload;

    { Return variant value as T1. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue1 : T1;

    { Return variant value as T2. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue2 : T2;

    { Return variant value as T3. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue3 : T3;

    { Return variant value as T4. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue4 : T4;

    { Return variant value as T5. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue5 : T5;

    { Return variant value as T6. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue6 : T6;

    { Return variant value as T7. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue7 : T7;
  protected
    type
      { Variant data container. }
      TValueData = record
        ValueType : TValueType;
        Value1 : T1;
        Value2 : T2;
        Value3 : T3;
        Value4 : T4;
        Value5 : T5;
        Value6 : T6;
        Value7 : T7;
      end;
  protected
    procedure DeleteValue;
  protected
    FValue : TValueData;
  end;

  {$IFDEF FPC}generic{$ENDIF} TVariant8<T1, T2, T3, T4, T5, T6, T7, T8> = class
  public
    type
      TVariantValue1 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T1>;
      TVariantValue2 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T2>;
      TVariantValue3 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T3>;
      TVariantValue4 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T4>;
      TVariantValue5 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T5>;
      TVariantValue6 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T6>;
      TVariantValue7 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T7>;
      TVariantValue8 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T8>;
  public
    constructor Create;
    destructor Destroy; override;

    { Return variant value type. }
    function GetType : TValueType;

    { Return variant value. }
    function GetValue : TVariantValue;

    { Set variant value to T1. }
    procedure SetValue (AValue : T1); overload;

    { Set variant value to T2. }
    procedure SetValue (AValue : T2); overload;

    { Set variant value to T3. }
    procedure SetValue (AValue : T3); overload;

    { Set variant value to T4. }
    procedure SetValue (AValue : T4); overload;

    { Set variant value to T5. }
    procedure SetValue (AValue : T5); overload;

    { Set variant value to T6. }
    procedure SetValue (AValue : T6); overload;

    { Set variant value to T7. }
    procedure SetValue (AValue : T7); overload;

    { Set variant value to T8. }
    procedure SetValue (AValue : T8); overload;

    { Return variant value as T1. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue1 : T1;

    { Return variant value as T2. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue2 : T2;

    { Return variant value as T3. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue3 : T3;

    { Return variant value as T4. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue4 : T4;

    { Return variant value as T5. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue5 : T5;

    { Return variant value as T6. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue6 : T6;

    { Return variant value as T7. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue7 : T7;

    { Return variant value as T8. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue8 : T8;
  protected
    type
      { Variant data container. }
      TValueData = record
        ValueType : TValueType;
        Value1 : T1;
        Value2 : T2;
        Value3 : T3;
        Value4 : T4;
        Value5 : T5;
        Value6 : T6;
        Value7 : T7;
        Value8 : T8;
      end;
  protected
    procedure DeleteValue;
  protected
    FValue : TValueData;
  end;

  {$IFDEF FPC}generic{$ENDIF} TVariant9<T1, T2, T3, T4, T5, T6, T7, T8, T9> = 
    class
  public
    type
      TVariantValue1 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T1>;
      TVariantValue2 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T2>;
      TVariantValue3 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T3>;
      TVariantValue4 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T4>;
      TVariantValue5 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T5>;
      TVariantValue6 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T6>;
      TVariantValue7 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T7>;
      TVariantValue8 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T8>;
      TVariantValue9 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T9>;
  public
    constructor Create;
    destructor Destroy; override;

    { Return variant value type. }
    function GetType : TValueType;

    { Return variant value. }
    function GetValue : TVariantValue;

    { Set variant value to T1. }
    procedure SetValue (AValue : T1); overload;

    { Set variant value to T2. }
    procedure SetValue (AValue : T2); overload;

    { Set variant value to T3. }
    procedure SetValue (AValue : T3); overload;

    { Set variant value to T4. }
    procedure SetValue (AValue : T4); overload;

    { Set variant value to T5. }
    procedure SetValue (AValue : T5); overload;

    { Set variant value to T6. }
    procedure SetValue (AValue : T6); overload;

    { Set variant value to T7. }
    procedure SetValue (AValue : T7); overload;

    { Set variant value to T8. }
    procedure SetValue (AValue : T8); overload;

    { Set variant value to T9. }
    procedure SetValue (AValue : T9); overload;

    { Return variant value as T1. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue1 : T1;

    { Return variant value as T2. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue2 : T2;

    { Return variant value as T3. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue3 : T3;

    { Return variant value as T4. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue4 : T4;

    { Return variant value as T5. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue5 : T5;

    { Return variant value as T6. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue6 : T6;

    { Return variant value as T7. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue7 : T7;

    { Return variant value as T8. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue8 : T8;

    { Return variant value as T9. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue9 : T9;
  protected
    type
      { Variant data container. }
      TValueData = record
        ValueType : TValueType;
        Value1 : T1;
        Value2 : T2;
        Value3 : T3;
        Value4 : T4;
        Value5 : T5;
        Value6 : T6;
        Value7 : T7;
        Value8 : T8;
        Value9 : T9;
      end;
  protected
    procedure DeleteValue;
  protected
    FValue : TValueData;
  end;

  {$IFDEF FPC}generic{$ENDIF} TVariant10<T1, T2, T3, T4, T5, T6, T7, T8, T9, 
    T10> = class
  public
    type
      TVariantValue1 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T1>;
      TVariantValue2 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T2>;
      TVariantValue3 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T3>;
      TVariantValue4 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T4>;
      TVariantValue5 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T5>;
      TVariantValue6 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T6>;
      TVariantValue7 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T7>;
      TVariantValue8 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T8>;
      TVariantValue9 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T9>;
      TVariantValue10 = {$IFDEF FPC}specialize{$ENDIF}
        TVariantResultValue<T10>;
  public
    constructor Create;
    destructor Destroy; override;

    { Return variant value type. }
    function GetType : TValueType;

    { Return variant value. }
    function GetValue : TVariantValue;

    { Set variant value to T1. }
    procedure SetValue (AValue : T1); overload;

    { Set variant value to T2. }
    procedure SetValue (AValue : T2); overload;

    { Set variant value to T3. }
    procedure SetValue (AValue : T3); overload;

    { Set variant value to T4. }
    procedure SetValue (AValue : T4); overload;

    { Set variant value to T5. }
    procedure SetValue (AValue : T5); overload;

    { Set variant value to T6. }
    procedure SetValue (AValue : T6); overload;

    { Set variant value to T7. }
    procedure SetValue (AValue : T7); overload;

    { Set variant value to T8. }
    procedure SetValue (AValue : T8); overload;

    { Set variant value to T9. }
    procedure SetValue (AValue : T9); overload;

    { Set variant value to T10. }
    procedure SetValue (AValue : T10); overload;

    { Return variant value as T1. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue1 : T1;

    { Return variant value as T2. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue2 : T2;

    { Return variant value as T3. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue3 : T3;

    { Return variant value as T4. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue4 : T4;

    { Return variant value as T5. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue5 : T5;

    { Return variant value as T6. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue6 : T6;

    { Return variant value as T7. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue7 : T7;

    { Return variant value as T8. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue8 : T8;

    { Return variant value as T9. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue9 : T9;

    { Return variant value as T10. Raise ETypeUndefinedException if variant
      holds another type. }
    function GetValue10 : T10;
  protected
    type
      { Variant data container. }
      TValueData = record
        ValueType : TValueType;
        Value1 : T1;
        Value2 : T2;
        Value3 : T3;
        Value4 : T4;
        Value5 : T5;
        Value6 : T6;
        Value7 : T7;
        Value8 : T8;
        Value9 : T9;
        Value10 : T10;
      end;
  protected
    procedure DeleteValue;
  protected
    FValue : TValueData;
  end;

implementation

{ TVariantResultValue }

constructor TVariantResultValue{$IFNDEF FPC}<T>{$ENDIF}.Create (AValue : T);
begin
  inherited Create;
  FValue := AValue;
end;

destructor TVariantResultValue{$IFNDEF FPC}<T>{$ENDIF}.Destroy;
begin
  inherited Destroy;
end;

function TVariantResultValue{$IFNDEF FPC}<T>{$ENDIF}.Value : T;
begin
  Result := FValue;
end;

{ TVariant2 }

constructor TVariant2{$IFNDEF FPC}<T1, T2>{$ENDIF}.Create;
begin
  FValue.ValueType := VALUE_TYPE1;
end;

destructor TVariant2{$IFNDEF FPC}<T1, T2>{$ENDIF}.Destroy;
begin
  DeleteValue;
  inherited Destroy;
end;

procedure TVariant2{$IFNDEF FPC}<T1, T2>{$ENDIF}.DeleteValue;
begin
  case FValue.ValueType of
    VALUE_TYPE1 : begin
      FValue.Value1 := Default(T1);
    end;
    VALUE_TYPE2 : begin
      FValue.Value2 := Default(T2);
    end;
  end;
end;

function TVariant2{$IFNDEF FPC}<T1, T2>{$ENDIF}.GetType : TValueType;
begin
  Result := FValue.ValueType;
end;

function TVariant2{$IFNDEF FPC}<T1, T2>{$ENDIF}.GetValue : TVariantValue;
begin
  case FValue.ValueType of
    VALUE_TYPE1 : begin
      Exit(TVariantValue1.Create(FValue.Value1));
    end;
    VALUE_TYPE2 : begin
      Exit(TVariantValue2.Create(FValue.Value2));
    end;
  end;

  raise ETypeUndefinedException.Create('Variant udefined type.');
end;

procedure TVariant2{$IFNDEF FPC}<T1, T2>{$ENDIF}.SetValue (AValue : T1);
begin
  if FValue.ValueType <> VALUE_TYPE1 then
  begin  
    DeleteValue;
    FValue.ValueType := VALUE_TYPE1;
  end;

  FValue.Value1 := AValue;
end;

procedure TVariant2{$IFNDEF FPC}<T1, T2>{$ENDIF}.SetValue (AValue : T2);
begin
  if FValue.ValueType <> VALUE_TYPE2 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE2;
  end;
  
  FValue.Value2 := AValue;
end;

function TVariant2{$IFNDEF FPC}<T1, T2>{$ENDIF}.GetValue1 : T1;
begin
  if FValue.ValueType <> VALUE_TYPE1 then
    raise ETypeUndefinedException.Create('Variant value is not T1.');
  Result := FValue.Value1;
end;

function TVariant2{$IFNDEF FPC}<T1, T2>{$ENDIF}.GetValue2 : T2;
begin
  if FValue.ValueType <> VALUE_TYPE2 then
    raise ETypeUndefinedException.Create('Variant value is not T2.');
  Result := FValue.Value2;
end;

{ TVariant3 }

constructor TVariant3{$IFNDEF FPC}<T1, T2, T3>{$ENDIF}.Create;
begin
  FValue.ValueType := VALUE_TYPE1;
end;

destructor TVariant3{$IFNDEF FPC}<T1, T2, T3>{$ENDIF}.Destroy;
begin
  DeleteValue;
  inherited Destroy;
end;

procedure TVariant3{$IFNDEF FPC}<T1, T2, T3>{$ENDIF}.DeleteValue;
begin
  case FValue.ValueType of
    VALUE_TYPE1 : begin
      FValue.Value1 := Default(T1);
    end;
    VALUE_TYPE2 : begin
      FValue.Value2 := Default(T2);
    end;
    VALUE_TYPE3 : begin
      FValue.Value3 := Default(T3);
    end;
  end;
end;

function TVariant3{$IFNDEF FPC}<T1, T2, T3>{$ENDIF}.GetType : TValueType;
begin
  Result := FValue.ValueType;
end;

function TVariant3{$IFNDEF FPC}<T1, T2, T3>{$ENDIF}.GetValue : TVariantValue;
begin
  case FValue.ValueType of
    VALUE_TYPE1 : begin
      Exit(TVariantValue1.Create(FValue.Value1));
    end;
    VALUE_TYPE2 : begin
      Exit(TVariantValue2.Create(FValue.Value2));
    end;
    VALUE_TYPE3 : begin
      Exit(TVariantValue3.Create(FValue.Value3));
    end;
  end;

  raise ETypeUndefinedException.Create('Variant udefined type.');
end;

procedure TVariant3{$IFNDEF FPC}<T1, T2, T3>{$ENDIF}.SetValue (AValue : T1);
begin
  if FValue.ValueType <> VALUE_TYPE1 then
  begin  
    DeleteValue;
    FValue.ValueType := VALUE_TYPE1;
  end;

  FValue.Value1 := AValue;
end;

procedure TVariant3{$IFNDEF FPC}<T1, T2, T3>{$ENDIF}.SetValue (AValue : T2);
begin
  if FValue.ValueType <> VALUE_TYPE2 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE2;
  end;
  
  FValue.Value2 := AValue;
end;

procedure TVariant3{$IFNDEF FPC}<T1, T2, T3>{$ENDIF}.SetValue (AValue : T3);
begin
  if FValue.ValueType <> VALUE_TYPE3 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE3;
  end;
  
  FValue.Value3 := AValue;
end;

function TVariant3{$IFNDEF FPC}<T1, T2, T3>{$ENDIF}.GetValue1 : T1;
begin
  if FValue.ValueType <> VALUE_TYPE1 then
    raise ETypeUndefinedException.Create('Variant value is not T1.');
  Result := FValue.Value1;
end;

function TVariant3{$IFNDEF FPC}<T1, T2, T3>{$ENDIF}.GetValue2 : T2;
begin
  if FValue.ValueType <> VALUE_TYPE2 then
    raise ETypeUndefinedException.Create('Variant value is not T2.');
  Result := FValue.Value2;
end;

function TVariant3{$IFNDEF FPC}<T1, T2, T3>{$ENDIF}.GetValue3 : T3;
begin
  if FValue.ValueType <> VALUE_TYPE3 then
    raise ETypeUndefinedException.Create('Variant value is not T3.');
  Result := FValue.Value3;
end;

{ TVariant4 }

constructor TVariant4{$IFNDEF FPC}<T1, T2, T3, T4>{$ENDIF}.Create;
begin
  FValue.ValueType := VALUE_TYPE1;
end;

destructor TVariant4{$IFNDEF FPC}<T1, T2, T3, T4>{$ENDIF}.Destroy;
begin
  DeleteValue;
  inherited Destroy;
end;

procedure TVariant4{$IFNDEF FPC}<T1, T2, T3, T4>{$ENDIF}.DeleteValue;
begin
  case FValue.ValueType of
    VALUE_TYPE1 : begin
      FValue.Value1 := Default(T1);
    end;
    VALUE_TYPE2 : begin
      FValue.Value2 := Default(T2);
    end;
    VALUE_TYPE3 : begin
      FValue.Value3 := Default(T3);
    end;
    VALUE_TYPE4 : begin
      FValue.Value4 := Default(T4);
    end;
  end;
end;

function TVariant4{$IFNDEF FPC}<T1, T2, T3, T4>{$ENDIF}.GetType : TValueType;
begin
  Result := FValue.ValueType;
end;

function TVariant4{$IFNDEF FPC}<T1, T2, T3, T4>{$ENDIF}.GetValue : 
  TVariantValue;
begin
  case FValue.ValueType of
    VALUE_TYPE1 : begin
      Exit(TVariantValue1.Create(FValue.Value1));
    end;
    VALUE_TYPE2 : begin
      Exit(TVariantValue2.Create(FValue.Value2));
    end;
    VALUE_TYPE3 : begin
      Exit(TVariantValue3.Create(FValue.Value3));
    end;
    VALUE_TYPE4 : begin
      Exit(TVariantValue4.Create(FValue.Value4));
    end;
  end;

  raise ETypeUndefinedException.Create('Variant udefined type.');
end;

procedure TVariant4{$IFNDEF FPC}<T1, T2, T3, T4>{$ENDIF}.SetValue (AValue : T1);
begin
  if FValue.ValueType <> VALUE_TYPE1 then
  begin  
    DeleteValue;
    FValue.ValueType := VALUE_TYPE1;
  end;

  FValue.Value1 := AValue;
end;

procedure TVariant4{$IFNDEF FPC}<T1, T2, T3, T4>{$ENDIF}.SetValue (AValue : T2);
begin
  if FValue.ValueType <> VALUE_TYPE2 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE2;
  end;
  
  FValue.Value2 := AValue;
end;

procedure TVariant4{$IFNDEF FPC}<T1, T2, T3, T4>{$ENDIF}.SetValue (AValue : T3);
begin
  if FValue.ValueType <> VALUE_TYPE3 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE3;
  end;
  
  FValue.Value3 := AValue;
end;

procedure TVariant4{$IFNDEF FPC}<T1, T2, T3, T4>{$ENDIF}.SetValue (AValue : T4);
begin
  if FValue.ValueType <> VALUE_TYPE4 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE4;
  end;
  
  FValue.Value4 := AValue;
end;

function TVariant4{$IFNDEF FPC}<T1, T2, T3, T4>{$ENDIF}.GetValue1 : T1;
begin
  if FValue.ValueType <> VALUE_TYPE1 then
    raise ETypeUndefinedException.Create('Variant value is not T1.');
  Result := FValue.Value1;
end;

function TVariant4{$IFNDEF FPC}<T1, T2, T3, T4>{$ENDIF}.GetValue2 : T2;
begin
  if FValue.ValueType <> VALUE_TYPE2 then
    raise ETypeUndefinedException.Create('Variant value is not T2.');
  Result := FValue.Value2;
end;

function TVariant4{$IFNDEF FPC}<T1, T2, T3, T4>{$ENDIF}.GetValue3 : T3;
begin
  if FValue.ValueType <> VALUE_TYPE3 then
    raise ETypeUndefinedException.Create('Variant value is not T3.');
  Result := FValue.Value3;
end;

function TVariant4{$IFNDEF FPC}<T1, T2, T3, T4>{$ENDIF}.GetValue4 : T4;
begin
  if FValue.ValueType <> VALUE_TYPE4 then
    raise ETypeUndefinedException.Create('Variant value is not T4.');
  Result := FValue.Value4;
end;

{ TVariant5 }

constructor TVariant5{$IFNDEF FPC}<T1, T2, T3, T4, T5>{$ENDIF}.Create;
begin
  FValue.ValueType := VALUE_TYPE1;
end;

destructor TVariant5{$IFNDEF FPC}<T1, T2, T3, T4, T5>{$ENDIF}.Destroy;
begin
  DeleteValue;
  inherited Destroy;
end;

procedure TVariant5{$IFNDEF FPC}<T1, T2, T3, T4, T5>{$ENDIF}.DeleteValue;
begin
  case FValue.ValueType of
    VALUE_TYPE1 : begin
      FValue.Value1 := Default(T1);
    end;
    VALUE_TYPE2 : begin
      FValue.Value2 := Default(T2);
    end;
    VALUE_TYPE3 : begin
      FValue.Value3 := Default(T3);
    end;
    VALUE_TYPE4 : begin
      FValue.Value4 := Default(T4);
    end;
    VALUE_TYPE5 : begin
      FValue.Value5 := Default(T5);
    end;
  end;
end;

function TVariant5{$IFNDEF FPC}<T1, T2, T3, T4, T5>{$ENDIF}.GetType : 
  TValueType;
begin
  Result := FValue.ValueType;
end;

function TVariant5{$IFNDEF FPC}<T1, T2, T3, T4, T5>{$ENDIF}.GetValue : 
  TVariantValue;
begin
  case FValue.ValueType of
    VALUE_TYPE1 : begin
      Exit(TVariantValue1.Create(FValue.Value1));
    end;
    VALUE_TYPE2 : begin
      Exit(TVariantValue2.Create(FValue.Value2));
    end;
    VALUE_TYPE3 : begin
      Exit(TVariantValue3.Create(FValue.Value3));
    end;
    VALUE_TYPE4 : begin
      Exit(TVariantValue4.Create(FValue.Value4));
    end;
    VALUE_TYPE5 : begin
      Exit(TVariantValue5.Create(FValue.Value5));
    end;
  end;

  raise ETypeUndefinedException.Create('Variant udefined type.');
end;

procedure TVariant5{$IFNDEF FPC}<T1, T2, T3, T4, T5>{$ENDIF}.SetValue (AValue : 
  T1);
begin
  if FValue.ValueType <> VALUE_TYPE1 then
  begin  
    DeleteValue;
    FValue.ValueType := VALUE_TYPE1;
  end;

  FValue.Value1 := AValue;
end;

procedure TVariant5{$IFNDEF FPC}<T1, T2, T3, T4, T5>{$ENDIF}.SetValue (AValue : 
  T2);
begin
  if FValue.ValueType <> VALUE_TYPE2 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE2;
  end;
  
  FValue.Value2 := AValue;
end;

procedure TVariant5{$IFNDEF FPC}<T1, T2, T3, T4, T5>{$ENDIF}.SetValue (AValue : 
  T3);
begin
  if FValue.ValueType <> VALUE_TYPE3 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE3;
  end;
  
  FValue.Value3 := AValue;
end;

procedure TVariant5{$IFNDEF FPC}<T1, T2, T3, T4, T5>{$ENDIF}.SetValue (AValue : 
  T4);
begin
  if FValue.ValueType <> VALUE_TYPE4 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE4;
  end;
  
  FValue.Value4 := AValue;
end;

procedure TVariant5{$IFNDEF FPC}<T1, T2, T3, T4, T5>{$ENDIF}.SetValue (AValue : 
  T5);
begin
  if FValue.ValueType <> VALUE_TYPE5 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE5;
  end;
  
  FValue.Value5 := AValue;
end;

function TVariant5{$IFNDEF FPC}<T1, T2, T3, T4, T5>{$ENDIF}.GetValue1 : T1;
begin
  if FValue.ValueType <> VALUE_TYPE1 then
    raise ETypeUndefinedException.Create('Variant value is not T1.');
  Result := FValue.Value1;
end;

function TVariant5{$IFNDEF FPC}<T1, T2, T3, T4, T5>{$ENDIF}.GetValue2 : T2;
begin
  if FValue.ValueType <> VALUE_TYPE2 then
    raise ETypeUndefinedException.Create('Variant value is not T2.');
  Result := FValue.Value2;
end;

function TVariant5{$IFNDEF FPC}<T1, T2, T3, T4, T5>{$ENDIF}.GetValue3 : T3;
begin
  if FValue.ValueType <> VALUE_TYPE3 then
    raise ETypeUndefinedException.Create('Variant value is not T3.');
  Result := FValue.Value3;
end;

function TVariant5{$IFNDEF FPC}<T1, T2, T3, T4, T5>{$ENDIF}.GetValue4 : T4;
begin
  if FValue.ValueType <> VALUE_TYPE4 then
    raise ETypeUndefinedException.Create('Variant value is not T4.');
  Result := FValue.Value4;
end;

function TVariant5{$IFNDEF FPC}<T1, T2, T3, T4, T5>{$ENDIF}.GetValue5 : T5;
begin
  if FValue.ValueType <> VALUE_TYPE5 then
    raise ETypeUndefinedException.Create('Variant value is not T5.');
  Result := FValue.Value5;
end;

{ TVariant6 }

constructor TVariant6{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6>{$ENDIF}.Create;
begin
  FValue.ValueType := VALUE_TYPE1;
end;

destructor TVariant6{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6>{$ENDIF}.Destroy;
begin
  DeleteValue;
  inherited Destroy;
end;

procedure TVariant6{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6>{$ENDIF}.DeleteValue;
begin
  case FValue.ValueType of
    VALUE_TYPE1 : begin
      FValue.Value1 := Default(T1);
    end;
    VALUE_TYPE2 : begin
      FValue.Value2 := Default(T2);
    end;
    VALUE_TYPE3 : begin
      FValue.Value3 := Default(T3);
    end;
    VALUE_TYPE4 : begin
      FValue.Value4 := Default(T4);
    end;
    VALUE_TYPE5 : begin
      FValue.Value5 := Default(T5);
    end;
    VALUE_TYPE6 : begin
      FValue.Value6 := Default(T6);
    end;
  end;
end;

function TVariant6{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6>{$ENDIF}.GetType : 
  TValueType;
begin
  Result := FValue.ValueType;
end;

function TVariant6{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6>{$ENDIF}.GetValue : 
  TVariantValue;
begin
  case FValue.ValueType of
    VALUE_TYPE1 : begin
      Exit(TVariantValue1.Create(FValue.Value1));
    end;
    VALUE_TYPE2 : begin
      Exit(TVariantValue2.Create(FValue.Value2));
    end;
    VALUE_TYPE3 : begin
      Exit(TVariantValue3.Create(FValue.Value3));
    end;
    VALUE_TYPE4 : begin
      Exit(TVariantValue4.Create(FValue.Value4));
    end;
    VALUE_TYPE5 : begin
      Exit(TVariantValue5.Create(FValue.Value5));
    end;
    VALUE_TYPE6 : begin
      Exit(TVariantValue6.Create(FValue.Value6));
    end;
  end;

  raise ETypeUndefinedException.Create('Variant udefined type.');
end;

procedure TVariant6{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6>{$ENDIF}.SetValue 
  (AValue : T1);
begin
  if FValue.ValueType <> VALUE_TYPE1 then
  begin  
    DeleteValue;
    FValue.ValueType := VALUE_TYPE1;
  end;

  FValue.Value1 := AValue;
end;

procedure TVariant6{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6>{$ENDIF}.SetValue 
  (AValue : T2);
begin
  if FValue.ValueType <> VALUE_TYPE2 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE2;
  end;
  
  FValue.Value2 := AValue;
end;

procedure TVariant6{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6>{$ENDIF}.SetValue 
  (AValue : T3);
begin
  if FValue.ValueType <> VALUE_TYPE3 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE3;
  end;
  
  FValue.Value3 := AValue;
end;

procedure TVariant6{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6>{$ENDIF}.SetValue 
  (AValue : T4);
begin
  if FValue.ValueType <> VALUE_TYPE4 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE4;
  end;
  
  FValue.Value4 := AValue;
end;

procedure TVariant6{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6>{$ENDIF}.SetValue 
  (AValue : T5);
begin
  if FValue.ValueType <> VALUE_TYPE5 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE5;
  end;
  
  FValue.Value5 := AValue;
end;

procedure TVariant6{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6>{$ENDIF}.SetValue 
  (AValue : T6);
begin
  if FValue.ValueType <> VALUE_TYPE6 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE6;
  end;
  
  FValue.Value6 := AValue;
end;

function TVariant6{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6>{$ENDIF}.GetValue1 : T1;
begin
  if FValue.ValueType <> VALUE_TYPE1 then
    raise ETypeUndefinedException.Create('Variant value is not T1.');
  Result := FValue.Value1;
end;

function TVariant6{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6>{$ENDIF}.GetValue2 : T2;
begin
  if FValue.ValueType <> VALUE_TYPE2 then
    raise ETypeUndefinedException.Create('Variant value is not T2.');
  Result := FValue.Value2;
end;

function TVariant6{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6>{$ENDIF}.GetValue3 : T3;
begin
  if FValue.ValueType <> VALUE_TYPE3 then
    raise ETypeUndefinedException.Create('Variant value is not T3.');
  Result := FValue.Value3;
end;

function TVariant6{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6>{$ENDIF}.GetValue4 : T4;
begin
  if FValue.ValueType <> VALUE_TYPE4 then
    raise ETypeUndefinedException.Create('Variant value is not T4.');
  Result := FValue.Value4;
end;

function TVariant6{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6>{$ENDIF}.GetValue5 : T5;
begin
  if FValue.ValueType <> VALUE_TYPE5 then
    raise ETypeUndefinedException.Create('Variant value is not T5.');
  Result := FValue.Value5;
end;

function TVariant6{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6>{$ENDIF}.GetValue6 : T6;
begin
  if FValue.ValueType <> VALUE_TYPE6 then
    raise ETypeUndefinedException.Create('Variant value is not T6.');
  Result := FValue.Value6;
end;

{ TVariant7 }

constructor TVariant7{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7>{$ENDIF}.Create;
begin
  FValue.ValueType := VALUE_TYPE1;
end;

destructor TVariant7{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7>{$ENDIF}.Destroy;
begin
  DeleteValue;
  inherited Destroy;
end;

procedure TVariant7{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7>{$ENDIF}
  .DeleteValue;
begin
  case FValue.ValueType of
    VALUE_TYPE1 : begin
      FValue.Value1 := Default(T1);
    end;
    VALUE_TYPE2 : begin
      FValue.Value2 := Default(T2);
    end;
    VALUE_TYPE3 : begin
      FValue.Value3 := Default(T3);
    end;
    VALUE_TYPE4 : begin
      FValue.Value4 := Default(T4);
    end;
    VALUE_TYPE5 : begin
      FValue.Value5 := Default(T5);
    end;
    VALUE_TYPE6 : begin
      FValue.Value6 := Default(T6);
    end;
    VALUE_TYPE7 : begin
      FValue.Value7 := Default(T7);
    end;
  end;
end;

function TVariant7{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7>{$ENDIF}.GetType : 
  TValueType;
begin
  Result := FValue.ValueType;
end;

function TVariant7{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7>{$ENDIF}.GetValue : 
  TVariantValue;
begin
  case FValue.ValueType of
    VALUE_TYPE1 : begin
      Exit(TVariantValue1.Create(FValue.Value1));
    end;
    VALUE_TYPE2 : begin
      Exit(TVariantValue2.Create(FValue.Value2));
    end;
    VALUE_TYPE3 : begin
      Exit(TVariantValue3.Create(FValue.Value3));
    end;
    VALUE_TYPE4 : begin
      Exit(TVariantValue4.Create(FValue.Value4));
    end;
    VALUE_TYPE5 : begin
      Exit(TVariantValue5.Create(FValue.Value5));
    end;
    VALUE_TYPE6 : begin
      Exit(TVariantValue6.Create(FValue.Value6));
    end;
    VALUE_TYPE7 : begin
      Exit(TVariantValue7.Create(FValue.Value7));
    end;
  end;

  raise ETypeUndefinedException.Create('Variant udefined type.');
end;

procedure TVariant7{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7>{$ENDIF}.SetValue 
  (AValue : T1);
begin
  if FValue.ValueType <> VALUE_TYPE1 then
  begin  
    DeleteValue;
    FValue.ValueType := VALUE_TYPE1;
  end;

  FValue.Value1 := AValue;
end;

procedure TVariant7{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7>{$ENDIF}.SetValue 
  (AValue : T2);
begin
  if FValue.ValueType <> VALUE_TYPE2 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE2;
  end;
  
  FValue.Value2 := AValue;
end;

procedure TVariant7{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7>{$ENDIF}.SetValue 
  (AValue : T3);
begin
  if FValue.ValueType <> VALUE_TYPE3 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE3;
  end;
  
  FValue.Value3 := AValue;
end;

procedure TVariant7{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7>{$ENDIF}.SetValue 
  (AValue : T4);
begin
  if FValue.ValueType <> VALUE_TYPE4 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE4;
  end;
  
  FValue.Value4 := AValue;
end;

procedure TVariant7{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7>{$ENDIF}.SetValue 
  (AValue : T5);
begin
  if FValue.ValueType <> VALUE_TYPE5 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE5;
  end;
  
  FValue.Value5 := AValue;
end;

procedure TVariant7{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7>{$ENDIF}.SetValue 
  (AValue : T6);
begin
  if FValue.ValueType <> VALUE_TYPE6 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE6;
  end;
  
  FValue.Value6 := AValue;
end;

procedure TVariant7{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7>{$ENDIF}.SetValue 
  (AValue : T7);
begin
  if FValue.ValueType <> VALUE_TYPE7 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE7;
  end;
  
  FValue.Value7 := AValue;
end;

function TVariant7{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7>{$ENDIF}.GetValue1 : T1;
begin
  if FValue.ValueType <> VALUE_TYPE1 then
    raise ETypeUndefinedException.Create('Variant value is not T1.');
  Result := FValue.Value1;
end;

function TVariant7{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7>{$ENDIF}.GetValue2 : T2;
begin
  if FValue.ValueType <> VALUE_TYPE2 then
    raise ETypeUndefinedException.Create('Variant value is not T2.');
  Result := FValue.Value2;
end;

function TVariant7{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7>{$ENDIF}.GetValue3 : T3;
begin
  if FValue.ValueType <> VALUE_TYPE3 then
    raise ETypeUndefinedException.Create('Variant value is not T3.');
  Result := FValue.Value3;
end;

function TVariant7{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7>{$ENDIF}.GetValue4 : T4;
begin
  if FValue.ValueType <> VALUE_TYPE4 then
    raise ETypeUndefinedException.Create('Variant value is not T4.');
  Result := FValue.Value4;
end;

function TVariant7{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7>{$ENDIF}.GetValue5 : T5;
begin
  if FValue.ValueType <> VALUE_TYPE5 then
    raise ETypeUndefinedException.Create('Variant value is not T5.');
  Result := FValue.Value5;
end;

function TVariant7{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7>{$ENDIF}.GetValue6 : T6;
begin
  if FValue.ValueType <> VALUE_TYPE6 then
    raise ETypeUndefinedException.Create('Variant value is not T6.');
  Result := FValue.Value6;
end;

function TVariant7{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7>{$ENDIF}.GetValue7 : T7;
begin
  if FValue.ValueType <> VALUE_TYPE7 then
    raise ETypeUndefinedException.Create('Variant value is not T7.');
  Result := FValue.Value7;
end;

{ TVariant8 }

constructor TVariant8{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8>{$ENDIF}
  .Create;
begin
  FValue.ValueType := VALUE_TYPE1;
end;

destructor TVariant8{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8>{$ENDIF}
  .Destroy;
begin
  DeleteValue;
  inherited Destroy;
end;

procedure TVariant8{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8>{$ENDIF}
  .DeleteValue;
begin
  case FValue.ValueType of
    VALUE_TYPE1 : begin
      FValue.Value1 := Default(T1);
    end;
    VALUE_TYPE2 : begin
      FValue.Value2 := Default(T2);
    end;
    VALUE_TYPE3 : begin
      FValue.Value3 := Default(T3);
    end;
    VALUE_TYPE4 : begin
      FValue.Value4 := Default(T4);
    end;
    VALUE_TYPE5 : begin
      FValue.Value5 := Default(T5);
    end;
    VALUE_TYPE6 : begin
      FValue.Value6 := Default(T6);
    end;
    VALUE_TYPE7 : begin
      FValue.Value7 := Default(T7);
    end;
    VALUE_TYPE8 : begin
      FValue.Value8 := Default(T8);
    end;
  end;
end;

function TVariant8{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8>{$ENDIF}
  .GetType : TValueType;
begin
  Result := FValue.ValueType;
end;

function TVariant8{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8>{$ENDIF}
  .GetValue : TVariantValue;
begin
  case FValue.ValueType of
    VALUE_TYPE1 : begin
      Exit(TVariantValue1.Create(FValue.Value1));
    end;
    VALUE_TYPE2 : begin
      Exit(TVariantValue2.Create(FValue.Value2));
    end;
    VALUE_TYPE3 : begin
      Exit(TVariantValue3.Create(FValue.Value3));
    end;
    VALUE_TYPE4 : begin
      Exit(TVariantValue4.Create(FValue.Value4));
    end;
    VALUE_TYPE5 : begin
      Exit(TVariantValue5.Create(FValue.Value5));
    end;
    VALUE_TYPE6 : begin
      Exit(TVariantValue6.Create(FValue.Value6));
    end;
    VALUE_TYPE7 : begin
      Exit(TVariantValue7.Create(FValue.Value7));
    end;
    VALUE_TYPE8 : begin
      Exit(TVariantValue8.Create(FValue.Value8));
    end;
  end;

  raise ETypeUndefinedException.Create('Variant udefined type.');
end;

procedure TVariant8{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8>{$ENDIF}
  .SetValue (AValue : T1);
begin
  if FValue.ValueType <> VALUE_TYPE1 then
  begin  
    DeleteValue;
    FValue.ValueType := VALUE_TYPE1;
  end;

  FValue.Value1 := AValue;
end;

procedure TVariant8{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8>{$ENDIF}
  .SetValue (AValue : T2);
begin
  if FValue.ValueType <> VALUE_TYPE2 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE2;
  end;
  
  FValue.Value2 := AValue;
end;

procedure TVariant8{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8>{$ENDIF}
  .SetValue (AValue : T3);
begin
  if FValue.ValueType <> VALUE_TYPE3 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE3;
  end;
  
  FValue.Value3 := AValue;
end;

procedure TVariant8{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8>{$ENDIF}
  .SetValue (AValue : T4);
begin
  if FValue.ValueType <> VALUE_TYPE4 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE4;
  end;
  
  FValue.Value4 := AValue;
end;

procedure TVariant8{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8>{$ENDIF}
  .SetValue (AValue : T5);
begin
  if FValue.ValueType <> VALUE_TYPE5 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE5;
  end;
  
  FValue.Value5 := AValue;
end;

procedure TVariant8{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8>{$ENDIF}
  .SetValue (AValue : T6);
begin
  if FValue.ValueType <> VALUE_TYPE6 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE6;
  end;
  
  FValue.Value6 := AValue;
end;

procedure TVariant8{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8>{$ENDIF}
  .SetValue (AValue : T7);
begin
  if FValue.ValueType <> VALUE_TYPE7 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE7;
  end;
  
  FValue.Value7 := AValue;
end;

procedure TVariant8{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8>{$ENDIF}
  .SetValue (AValue : T8);
begin
  if FValue.ValueType <> VALUE_TYPE8 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE8;
  end;
  
  FValue.Value8 := AValue;
end;

function TVariant8{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8>{$ENDIF}.GetValue1 : T1;
begin
  if FValue.ValueType <> VALUE_TYPE1 then
    raise ETypeUndefinedException.Create('Variant value is not T1.');
  Result := FValue.Value1;
end;

function TVariant8{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8>{$ENDIF}.GetValue2 : T2;
begin
  if FValue.ValueType <> VALUE_TYPE2 then
    raise ETypeUndefinedException.Create('Variant value is not T2.');
  Result := FValue.Value2;
end;

function TVariant8{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8>{$ENDIF}.GetValue3 : T3;
begin
  if FValue.ValueType <> VALUE_TYPE3 then
    raise ETypeUndefinedException.Create('Variant value is not T3.');
  Result := FValue.Value3;
end;

function TVariant8{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8>{$ENDIF}.GetValue4 : T4;
begin
  if FValue.ValueType <> VALUE_TYPE4 then
    raise ETypeUndefinedException.Create('Variant value is not T4.');
  Result := FValue.Value4;
end;

function TVariant8{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8>{$ENDIF}.GetValue5 : T5;
begin
  if FValue.ValueType <> VALUE_TYPE5 then
    raise ETypeUndefinedException.Create('Variant value is not T5.');
  Result := FValue.Value5;
end;

function TVariant8{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8>{$ENDIF}.GetValue6 : T6;
begin
  if FValue.ValueType <> VALUE_TYPE6 then
    raise ETypeUndefinedException.Create('Variant value is not T6.');
  Result := FValue.Value6;
end;

function TVariant8{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8>{$ENDIF}.GetValue7 : T7;
begin
  if FValue.ValueType <> VALUE_TYPE7 then
    raise ETypeUndefinedException.Create('Variant value is not T7.');
  Result := FValue.Value7;
end;

function TVariant8{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8>{$ENDIF}.GetValue8 : T8;
begin
  if FValue.ValueType <> VALUE_TYPE8 then
    raise ETypeUndefinedException.Create('Variant value is not T8.');
  Result := FValue.Value8;
end;

{ TVariant9 }

constructor TVariant9{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9>{$ENDIF}
  .Create;
begin
  FValue.ValueType := VALUE_TYPE1;
end;

destructor TVariant9{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9>{$ENDIF}
  .Destroy;
begin
  DeleteValue;
  inherited Destroy;
end;

procedure TVariant9{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9>{$ENDIF}
  .DeleteValue;
begin
  case FValue.ValueType of
    VALUE_TYPE1 : begin
      FValue.Value1 := Default(T1);
    end;
    VALUE_TYPE2 : begin
      FValue.Value2 := Default(T2);
    end;
    VALUE_TYPE3 : begin
      FValue.Value3 := Default(T3);
    end;
    VALUE_TYPE4 : begin
      FValue.Value4 := Default(T4);
    end;
    VALUE_TYPE5 : begin
      FValue.Value5 := Default(T5);
    end;
    VALUE_TYPE6 : begin
      FValue.Value6 := Default(T6);
    end;
    VALUE_TYPE7 : begin
      FValue.Value7 := Default(T7);
    end;
    VALUE_TYPE8 : begin
      FValue.Value8 := Default(T8);
    end;
    VALUE_TYPE9 : begin
      FValue.Value9 := Default(T9);
    end;
  end;
end;

function TVariant9{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9>{$ENDIF}
  .GetType : TValueType;
begin
  Result := FValue.ValueType;
end;

function TVariant9{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9>{$ENDIF}
  .GetValue : TVariantValue;
begin
  case FValue.ValueType of
    VALUE_TYPE1 : begin
      Exit(TVariantValue1.Create(FValue.Value1));
    end;
    VALUE_TYPE2 : begin
      Exit(TVariantValue2.Create(FValue.Value2));
    end;
    VALUE_TYPE3 : begin
      Exit(TVariantValue3.Create(FValue.Value3));
    end;
    VALUE_TYPE4 : begin
      Exit(TVariantValue4.Create(FValue.Value4));
    end;
    VALUE_TYPE5 : begin
      Exit(TVariantValue5.Create(FValue.Value5));
    end;
    VALUE_TYPE6 : begin
      Exit(TVariantValue6.Create(FValue.Value6));
    end;
    VALUE_TYPE7 : begin
      Exit(TVariantValue7.Create(FValue.Value7));
    end;
    VALUE_TYPE8 : begin
      Exit(TVariantValue8.Create(FValue.Value8));
    end;
    VALUE_TYPE9 : begin
      Exit(TVariantValue9.Create(FValue.Value9));
    end;
  end;

  raise ETypeUndefinedException.Create('Variant udefined type.');
end;

procedure TVariant9{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9>{$ENDIF}
  .SetValue (AValue : T1);
begin
  if FValue.ValueType <> VALUE_TYPE1 then
  begin  
    DeleteValue;
    FValue.ValueType := VALUE_TYPE1;
  end;

  FValue.Value1 := AValue;
end;

procedure TVariant9{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9>{$ENDIF}
  .SetValue (AValue : T2);
begin
  if FValue.ValueType <> VALUE_TYPE2 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE2;
  end;
  
  FValue.Value2 := AValue;
end;

procedure TVariant9{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9>{$ENDIF}
  .SetValue (AValue : T3);
begin
  if FValue.ValueType <> VALUE_TYPE3 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE3;
  end;
  
  FValue.Value3 := AValue;
end;

procedure TVariant9{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9>{$ENDIF}
  .SetValue (AValue : T4);
begin
  if FValue.ValueType <> VALUE_TYPE4 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE4;
  end;
  
  FValue.Value4 := AValue;
end;

procedure TVariant9{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9>{$ENDIF}
  .SetValue (AValue : T5);
begin
  if FValue.ValueType <> VALUE_TYPE5 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE5;
  end;
  
  FValue.Value5 := AValue;
end;

procedure TVariant9{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9>{$ENDIF}
  .SetValue (AValue : T6);
begin
  if FValue.ValueType <> VALUE_TYPE6 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE6;
  end;
  
  FValue.Value6 := AValue;
end;

procedure TVariant9{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9>{$ENDIF}
  .SetValue (AValue : T7);
begin
  if FValue.ValueType <> VALUE_TYPE7 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE7;
  end;
  
  FValue.Value7 := AValue;
end;

procedure TVariant9{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9>{$ENDIF}
  .SetValue (AValue : T8);
begin
  if FValue.ValueType <> VALUE_TYPE8 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE8;
  end;
  
  FValue.Value8 := AValue;
end;

procedure TVariant9{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9>{$ENDIF}
  .SetValue (AValue : T9);
begin
  if FValue.ValueType <> VALUE_TYPE9 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE9;
  end;
  
  FValue.Value9 := AValue;
end;

function TVariant9{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9>{$ENDIF}.GetValue1 : T1;
begin
  if FValue.ValueType <> VALUE_TYPE1 then
    raise ETypeUndefinedException.Create('Variant value is not T1.');
  Result := FValue.Value1;
end;

function TVariant9{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9>{$ENDIF}.GetValue2 : T2;
begin
  if FValue.ValueType <> VALUE_TYPE2 then
    raise ETypeUndefinedException.Create('Variant value is not T2.');
  Result := FValue.Value2;
end;

function TVariant9{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9>{$ENDIF}.GetValue3 : T3;
begin
  if FValue.ValueType <> VALUE_TYPE3 then
    raise ETypeUndefinedException.Create('Variant value is not T3.');
  Result := FValue.Value3;
end;

function TVariant9{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9>{$ENDIF}.GetValue4 : T4;
begin
  if FValue.ValueType <> VALUE_TYPE4 then
    raise ETypeUndefinedException.Create('Variant value is not T4.');
  Result := FValue.Value4;
end;

function TVariant9{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9>{$ENDIF}.GetValue5 : T5;
begin
  if FValue.ValueType <> VALUE_TYPE5 then
    raise ETypeUndefinedException.Create('Variant value is not T5.');
  Result := FValue.Value5;
end;

function TVariant9{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9>{$ENDIF}.GetValue6 : T6;
begin
  if FValue.ValueType <> VALUE_TYPE6 then
    raise ETypeUndefinedException.Create('Variant value is not T6.');
  Result := FValue.Value6;
end;

function TVariant9{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9>{$ENDIF}.GetValue7 : T7;
begin
  if FValue.ValueType <> VALUE_TYPE7 then
    raise ETypeUndefinedException.Create('Variant value is not T7.');
  Result := FValue.Value7;
end;

function TVariant9{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9>{$ENDIF}.GetValue8 : T8;
begin
  if FValue.ValueType <> VALUE_TYPE8 then
    raise ETypeUndefinedException.Create('Variant value is not T8.');
  Result := FValue.Value8;
end;

function TVariant9{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9>{$ENDIF}.GetValue9 : T9;
begin
  if FValue.ValueType <> VALUE_TYPE9 then
    raise ETypeUndefinedException.Create('Variant value is not T9.');
  Result := FValue.Value9;
end;

{ TVariant10 }

constructor TVariant10{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10>
  {$ENDIF}.Create;
begin
  FValue.ValueType := VALUE_TYPE1;
end;

destructor TVariant10{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10>
  {$ENDIF}.Destroy;
begin
  DeleteValue;
  inherited Destroy;
end;

procedure TVariant10{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10>
  {$ENDIF}.DeleteValue;
begin
  case FValue.ValueType of
    VALUE_TYPE1 : begin
      FValue.Value1 := Default(T1);
    end;
    VALUE_TYPE2 : begin
      FValue.Value2 := Default(T2);
    end;
    VALUE_TYPE3 : begin
      FValue.Value3 := Default(T3);
    end;
    VALUE_TYPE4 : begin
      FValue.Value4 := Default(T4);
    end;
    VALUE_TYPE5 : begin
      FValue.Value5 := Default(T5);
    end;
    VALUE_TYPE6 : begin
      FValue.Value6 := Default(T6);
    end;
    VALUE_TYPE7 : begin
      FValue.Value7 := Default(T7);
    end;
    VALUE_TYPE8 : begin
      FValue.Value8 := Default(T8);
    end;
    VALUE_TYPE9 : begin
      FValue.Value9 := Default(T9);
    end;
    VALUE_TYPE10 : begin
      FValue.Value10 := Default(T10);
    end;
  end;
end;

function TVariant10{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10>
  {$ENDIF}.GetType : TValueType;
begin
  Result := FValue.ValueType;
end;

function TVariant10{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10>
  {$ENDIF}.GetValue : TVariantValue;
begin
  case FValue.ValueType of
    VALUE_TYPE1 : begin
      Exit(TVariantValue1.Create(FValue.Value1));
    end;
    VALUE_TYPE2 : begin
      Exit(TVariantValue2.Create(FValue.Value2));
    end;
    VALUE_TYPE3 : begin
      Exit(TVariantValue3.Create(FValue.Value3));
    end;
    VALUE_TYPE4 : begin
      Exit(TVariantValue4.Create(FValue.Value4));
    end;
    VALUE_TYPE5 : begin
      Exit(TVariantValue5.Create(FValue.Value5));
    end;
    VALUE_TYPE6 : begin
      Exit(TVariantValue6.Create(FValue.Value6));
    end;
    VALUE_TYPE7 : begin
      Exit(TVariantValue7.Create(FValue.Value7));
    end;
    VALUE_TYPE8 : begin
      Exit(TVariantValue8.Create(FValue.Value8));
    end;
    VALUE_TYPE9 : begin
      Exit(TVariantValue9.Create(FValue.Value9));
    end;
    VALUE_TYPE10 : begin
      Exit(TVariantValue10.Create(FValue.Value10));
    end;
  end;

  raise ETypeUndefinedException.Create('Variant udefined type.');
end;

procedure TVariant10{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10>
  {$ENDIF}.SetValue (AValue : T1);
begin
  if FValue.ValueType <> VALUE_TYPE1 then
  begin  
    DeleteValue;
    FValue.ValueType := VALUE_TYPE1;
  end;

  FValue.Value1 := AValue;
end;

procedure TVariant10{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10>
  {$ENDIF}.SetValue (AValue : T2);
begin
  if FValue.ValueType <> VALUE_TYPE2 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE2;
  end;
  
  FValue.Value2 := AValue;
end;

procedure TVariant10{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10>
  {$ENDIF}.SetValue (AValue : T3);
begin
  if FValue.ValueType <> VALUE_TYPE3 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE3;
  end;
  
  FValue.Value3 := AValue;
end;

procedure TVariant10{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10>
  {$ENDIF}.SetValue (AValue : T4);
begin
  if FValue.ValueType <> VALUE_TYPE4 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE4;
  end;
  
  FValue.Value4 := AValue;
end;

procedure TVariant10{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10>
  {$ENDIF}.SetValue (AValue : T5);
begin
  if FValue.ValueType <> VALUE_TYPE5 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE5;
  end;
  
  FValue.Value5 := AValue;
end;

procedure TVariant10{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10>
  {$ENDIF}.SetValue (AValue : T6);
begin
  if FValue.ValueType <> VALUE_TYPE6 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE6;
  end;
  
  FValue.Value6 := AValue;
end;

procedure TVariant10{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10>
  {$ENDIF}.SetValue (AValue : T7);
begin
  if FValue.ValueType <> VALUE_TYPE7 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE7;
  end;
  
  FValue.Value7 := AValue;
end;

procedure TVariant10{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10>
  {$ENDIF}.SetValue (AValue : T8);
begin
  if FValue.ValueType <> VALUE_TYPE8 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE8;
  end;
  
  FValue.Value8 := AValue;
end;

procedure TVariant10{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10>
  {$ENDIF}.SetValue (AValue : T9);
begin
  if FValue.ValueType <> VALUE_TYPE9 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE9;
  end;
  
  FValue.Value9 := AValue;
end;

procedure TVariant10{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10>
  {$ENDIF}.SetValue (AValue : T10);
begin
  if FValue.ValueType <> VALUE_TYPE10 then
  begin
    DeleteValue;
    FValue.ValueType := VALUE_TYPE10;
  end;
  
  FValue.Value10 := AValue;
end;

function TVariant10{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10>{$ENDIF}.GetValue1 : T1;
begin
  if FValue.ValueType <> VALUE_TYPE1 then
    raise ETypeUndefinedException.Create('Variant value is not T1.');
  Result := FValue.Value1;
end;

function TVariant10{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10>{$ENDIF}.GetValue2 : T2;
begin
  if FValue.ValueType <> VALUE_TYPE2 then
    raise ETypeUndefinedException.Create('Variant value is not T2.');
  Result := FValue.Value2;
end;

function TVariant10{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10>{$ENDIF}.GetValue3 : T3;
begin
  if FValue.ValueType <> VALUE_TYPE3 then
    raise ETypeUndefinedException.Create('Variant value is not T3.');
  Result := FValue.Value3;
end;

function TVariant10{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10>{$ENDIF}.GetValue4 : T4;
begin
  if FValue.ValueType <> VALUE_TYPE4 then
    raise ETypeUndefinedException.Create('Variant value is not T4.');
  Result := FValue.Value4;
end;

function TVariant10{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10>{$ENDIF}.GetValue5 : T5;
begin
  if FValue.ValueType <> VALUE_TYPE5 then
    raise ETypeUndefinedException.Create('Variant value is not T5.');
  Result := FValue.Value5;
end;

function TVariant10{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10>{$ENDIF}.GetValue6 : T6;
begin
  if FValue.ValueType <> VALUE_TYPE6 then
    raise ETypeUndefinedException.Create('Variant value is not T6.');
  Result := FValue.Value6;
end;

function TVariant10{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10>{$ENDIF}.GetValue7 : T7;
begin
  if FValue.ValueType <> VALUE_TYPE7 then
    raise ETypeUndefinedException.Create('Variant value is not T7.');
  Result := FValue.Value7;
end;

function TVariant10{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10>{$ENDIF}.GetValue8 : T8;
begin
  if FValue.ValueType <> VALUE_TYPE8 then
    raise ETypeUndefinedException.Create('Variant value is not T8.');
  Result := FValue.Value8;
end;

function TVariant10{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10>{$ENDIF}.GetValue9 : T9;
begin
  if FValue.ValueType <> VALUE_TYPE9 then
    raise ETypeUndefinedException.Create('Variant value is not T9.');
  Result := FValue.Value9;
end;

function TVariant10{$IFNDEF FPC}<T1, T2, T3, T4, T5, T6, T7, T8, T9, T10>{$ENDIF}.GetValue10 : T10;
begin
  if FValue.ValueType <> VALUE_TYPE10 then
    raise ETypeUndefinedException.Create('Variant value is not T10.');
  Result := FValue.Value10;
end;

end.
