(******************************************************************************)
(*                                PascalUtils                                 *)
(*          delphi and object pascal library of utils data structures         *)
(*                                                                            *)
(* Copyright (c) 2020 - 2021                                Ivan Semenkov     *)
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

unit utils.enumerate;

{$IFDEF FPC}
  {$mode objfpc}{$H+}
{$ENDIF}
{$IFOPT D+}
  {$DEFINE DEBUG}
{$ENDIF}

interface

uses
  SysUtils{$IFDEF USE_OPTIONAL}, utils.optional{$ENDIF}
  {$IFNDEF FPC}, utils.functor{$ENDIF};

type
  { Common forward iterator. }
  {$IFDEF FPC}generic{$ENDIF} TForwardIterator<V, Iterator> = class
  public
    type
      {$IFDEF USE_OPTIONAL}
      TOptionalValue = {$IFDEF FPC}specialize{$ENDIF} TOptional<V>;
      {$ENDIF}
  public
    { Return true if iterator has correct value. }
    function HasValue : Boolean; virtual; abstract;

    { Retrieve the next entry. }
    function Next : Iterator; 
      virtual; abstract;

    { Return True if we can move to next element. }
    function MoveNext : Boolean; virtual; abstract;

    { Return enumerator for in operator. }
    function GetEnumerator : Iterator; virtual; abstract;

    { Move this iterator to the next entry in place. }
    procedure Advance; virtual;
  protected
    { Get item value. }
    function GetValue : {$IFNDEF USE_OPTIONAL}V{$ELSE}TOptionalValue
      {$ENDIF}; virtual; abstract;

    { Return current item iterator and move it to next. }
    function GetCurrent : {$IFNDEF USE_OPTIONAL}V{$ELSE}TOptionalValue
      {$ENDIF}; virtual; abstract;
  public
    property Current : {$IFNDEF USE_OPTIONAL}V{$ELSE}TOptionalValue{$ENDIF}
      read GetCurrent;
  end;

  { Common bidirectional iterator. }
  {$IFDEF FPC}generic{$ENDIF} TBidirectionalIterator<V, Iterator> = class 
    ({$IFDEF FPC}specialize{$ENDIF} TForwardIterator<V, Iterator>)
  public
    { Retrieve the previous entry. }
    function Prev : Iterator;
      virtual; abstract;
  end;

  { Class adds counter to an iterable and returns it (the enumerate object) like
    in a Python language. }
  {$IFDEF FPC}generic{$ENDIF} TEnumerator<V; Iterator
    {$IFNDEF FPC}: TForwardIterator<V, Iterator>{$ENDIF}> = class
  public
    type
      {$IFDEF USE_OPTIONAL}
      TOptionalValue = {$IFDEF FPC}specialize{$ENDIF} TOptional<V>;
      {$ENDIF}

      TIterator = class; { Fix for FreePascal compiler. }
      TIterator = class ({$IFDEF FPC}specialize{$ENDIF} TForwardIterator<V,
        TIterator>)
      protected
        constructor Create (AIterator : Iterator; AIndex : Integer);
      public
        { Return true if iterator has correct value. }
        function HasValue : Boolean; override;

        { Retrieve the next entry. }
        function Next : TIterator; override;

        { Return True if we can move to next element. }
        function MoveNext : Boolean; override;

                { Return enumerator for in operator. }
        function GetEnumerator : TIterator; override;

        { Move iterator to the next entry in place. }
        procedure Advance; override;
      protected
        { Get item value. }
        function GetValue : {$IFNDEF USE_OPTIONAL}V{$ELSE}TOptionalValue
          {$ENDIF}; override;

        { Return current item iterator and move it to next. }
        function GetCurrent : TIterator; reintroduce;

        { Return current item index. }
        function GetIndex : Integer;
          {$IFDEF DEBUG}inline;{$ENDIF}
      public
        property Index : Integer read GetIndex;
        property Value : {$IFNDEF USE_OPTIONAL}V{$ELSE}TOptionalValue
          {$ENDIF} read GetValue;

        property Current : TIterator read GetCurrent;
            public
        destructor Destroy; override;
      protected
        FInnerIterator : Iterator;
        FIndex : Integer;
        FStarted : Boolean;
      end;
  public
        constructor Create (AIterator : Iterator; AStartIndex : Integer = 0);
    destructor Destroy; override;

    { Return True if we can move to next element. }
    function MoveNext : Boolean;

    { Retrive the first entry. }
    function FirstEntry : TIterator;

    { Return enumerator for in operator. }
    function GetEnumerator : TIterator;
      {$IFNDEF DEBUG}inline;{$ENDIF}
  protected
    { Return current item iterator and move it to next. }
    function GetCurrent : TIterator;
  public
    property Current : TIterator read GetCurrent;
  protected
    FStartIndex : Integer;
    FBaseIterator : Iterator;
    FIterator : TIterator; 
  end;

  { Create filtering enumerator to an iterable object. }
  {$IFDEF FPC}generic{$ENDIF} TFilterEnumerator<V; Iterator
    {$IFNDEF FPC}: TForwardIterator<V, Iterator>{$ENDIF}; 
    Functor{$IFNDEF FPC}: TUnaryFunctor<V, Boolean>{$ENDIF}> = class
  public
    type
      {$IFDEF USE_OPTIONAL}
      TOptionalValue = {$IFDEF FPC}specialize{$ENDIF} TOptional<V>;
      {$ENDIF}

      TIterator = class; { Fix for FreePascal compiler. }
      TIterator = class ({$IFDEF FPC}specialize{$ENDIF} TForwardIterator<V,
        TIterator>)
      protected
        constructor Create (AIterator : Iterator; AFilter : Functor);
      public
        { Return true if iterator has correct value. }
        function HasValue : Boolean; override;

        { Retrieve the next entry. }
        function Next : TIterator; override;

        { Return True if we can move to next element. }
        function MoveNext : Boolean; override;

                { Return enumerator for in operator. }
        function GetEnumerator : TIterator; override;

        { Move iterator to the next entry in place. }
        procedure Advance; override;
      protected
        { Get item value. }
        function GetValue : {$IFNDEF USE_OPTIONAL}V{$ELSE}TOptionalValue
          {$ENDIF}; override;

        { Return current item iterator and move it to next. }
        function GetCurrent : TIterator; reintroduce;
      public
        property Value : {$IFNDEF USE_OPTIONAL}V{$ELSE}TOptionalValue
          {$ENDIF} read GetValue;

        property Current : TIterator read GetCurrent;
            public
        destructor Destroy; override;
      protected
        { Move inner iterator to the first entry accepted by filter. }
        procedure SkipUnmatched;
      protected
        FInnerIterator : Iterator;
        FFunctor : Functor;
        FStarted : Boolean;
      end;
  public
        constructor Create (AIterator : Iterator; AFilter : Functor);
    destructor Destroy; override;

    { Return True if we can move to next element. }
    function MoveNext : Boolean;

    { Retrive the first entry. }
    function FirstEntry : TIterator;

    { Return enumerator for in operator. }
    function GetEnumerator : TIterator;
      {$IFNDEF DEBUG}inline;{$ENDIF}
  protected
    { Return current item iterator and move it to next. }
    function GetCurrent : TIterator;
  public
    property Current : TIterator read GetCurrent;
  protected
    FBaseIterator : Iterator;
    FIterator : TIterator; 
    FFunctor : Functor;
  end;

implementation

{ TForwardIterator }

procedure TForwardIterator{$IFNDEF FPC}<V, Iterator>{$ENDIF}.Advance;
begin
  GetCurrent{$IFDEF USE_OPTIONAL}.Free{$ENDIF};
end;

{ TEnumerator.TIterator }

constructor TEnumerator{$IFNDEF FPC}<V, Iterator>{$ENDIF}.TIterator.Create 
  (AIterator : Iterator; AIndex : Integer);
begin
  FInnerIterator := AIterator;
  FIndex := AIndex;
  FStarted := False;
end;

destructor TEnumerator{$IFNDEF FPC}<V, Iterator>{$ENDIF}.TIterator.Destroy;
begin
  FInnerIterator.Free;
  inherited Destroy;
end;

function TEnumerator{$IFNDEF FPC}<V, Iterator>{$ENDIF}.TIterator.HasValue : 
  Boolean;
begin
  Result := FInnerIterator.HasValue;
end;

function TEnumerator{$IFNDEF FPC}<V, Iterator>{$ENDIF}.TIterator.Next : 
  TIterator;
begin
  Result := TIterator.Create(Iterator(FInnerIterator.Next), FIndex + 1);
end;

function TEnumerator{$IFNDEF FPC}<V, Iterator>{$ENDIF}.TIterator.MoveNext : 
  Boolean;
begin
  if FStarted then
    Advance
  else
    FStarted := True;
  Result := FInnerIterator.HasValue;
end;

function TEnumerator{$IFNDEF FPC}<V, Iterator>{$ENDIF}.TIterator.GetEnumerator :
  TIterator;
begin
  Result := TIterator.Create(Iterator(FInnerIterator.GetEnumerator), FIndex);
end;

procedure TEnumerator{$IFNDEF FPC}<V, Iterator>{$ENDIF}.TIterator.Advance;
begin
  FInnerIterator.Advance;
  Inc(FIndex);
end;

function TEnumerator{$IFNDEF FPC}<V, Iterator>{$ENDIF}.TIterator.GetValue : 
  {$IFNDEF USE_OPTIONAL}V{$ELSE}TOptionalValue{$ENDIF};
begin
  Result := FInnerIterator.GetValue;
end;

function TEnumerator{$IFNDEF FPC}<V, Iterator>{$ENDIF}.TIterator.GetCurrent : 
  TIterator;
begin
  Result := Self;
end;

function TEnumerator{$IFNDEF FPC}<V, Iterator>{$ENDIF}.TIterator.GetIndex : 
  Integer;
begin
  Result := FIndex;
end;

{ TEnumerator }

constructor TEnumerator{$IFNDEF FPC}<V, Iterator>{$ENDIF}.Create (AIterator : 
  Iterator; AStartIndex : Integer);
begin
  FStartIndex := AStartIndex;
  FBaseIterator := AIterator;
  FIterator := FirstEntry;
end;

destructor TEnumerator{$IFNDEF FPC}<V, Iterator>{$ENDIF}.Destroy;
begin
  FIterator.Free;
  inherited Destroy;
end;

function TEnumerator{$IFNDEF FPC}<V, Iterator>{$ENDIF}.MoveNext : Boolean;
begin
  Result := FIterator.MoveNext;
end;

function TEnumerator{$IFNDEF FPC}<V, Iterator>{$ENDIF}.FirstEntry : 
  TIterator;
begin
  Result := TIterator.Create(Iterator(FBaseIterator.GetEnumerator),
    FStartIndex);
end;

function TEnumerator{$IFNDEF FPC}<V, Iterator>{$ENDIF}.GetEnumerator : 
  TIterator;
begin
  Result := FirstEntry;
end;

function TEnumerator{$IFNDEF FPC}<V, Iterator>{$ENDIF}.GetCurrent : TIterator;
begin
  Result := FIterator;
end;

{ TFilterEnumerator.TIterator }

constructor TFilterEnumerator{$IFNDEF FPC}<V, Iterator, Functor>{$ENDIF}
  .TIterator.Create (AIterator : Iterator; AFilter : Functor);
begin
  FInnerIterator := AIterator;
  FFunctor := AFilter;
  FStarted := False;
  SkipUnmatched;
end;

destructor TFilterEnumerator{$IFNDEF FPC}<V, Iterator, Functor>{$ENDIF}
  .TIterator.Destroy;
begin
  FInnerIterator.Free;
  inherited Destroy;
end;

procedure TFilterEnumerator{$IFNDEF FPC}<V, Iterator, Functor>{$ENDIF}
    .TIterator.SkipUnmatched;
{$IFDEF USE_OPTIONAL}
var
  Opt : TOptionalValue;
{$ENDIF}
begin
  while FInnerIterator.HasValue do
  begin
    {$IFDEF USE_OPTIONAL}
    Opt := FInnerIterator.GetValue;
    try
      if Boolean(FFunctor.Call(Opt.Unwrap)) then
        Exit;
    finally
      Opt.Free;
    end;
    {$ELSE}
    if Boolean(FFunctor.Call(FInnerIterator.GetValue)) then
      Exit;
    {$ENDIF}
    FInnerIterator.Advance;
  end;
end;

function TFilterEnumerator{$IFNDEF FPC}<V, Iterator, Functor>{$ENDIF}
  .TIterator.HasValue : Boolean;
begin
  Result := FInnerIterator.HasValue;
end;

function TFilterEnumerator{$IFNDEF FPC}<V, Iterator, Functor>{$ENDIF}
  .TIterator.Next : TIterator;
begin
  Result := TIterator.Create(Iterator(FInnerIterator.Next), FFunctor);
end;

function TFilterEnumerator{$IFNDEF FPC}<V, Iterator, Functor>{$ENDIF}
  .TIterator.MoveNext : Boolean;
begin
  if FStarted then
    Advance
  else
    FStarted := True;
  Result := FInnerIterator.HasValue;
end;

function TFilterEnumerator{$IFNDEF FPC}<V, Iterator, Functor>{$ENDIF}
  .TIterator.GetEnumerator : TIterator;
begin
  Result := TIterator.Create(Iterator(FInnerIterator.GetEnumerator), FFunctor);
end;

procedure TFilterEnumerator{$IFNDEF FPC}<V, Iterator, Functor>{$ENDIF}
  .TIterator.Advance;
begin
  FInnerIterator.Advance;
  SkipUnmatched;
end;

function TFilterEnumerator{$IFNDEF FPC}<V, Iterator, Functor>{$ENDIF}
  .TIterator.GetValue : {$IFNDEF USE_OPTIONAL}V{$ELSE}TOptionalValue{$ENDIF};
begin
  Result := FInnerIterator.GetValue;
end;

function TFilterEnumerator{$IFNDEF FPC}<V, Iterator, Functor>{$ENDIF}
  .TIterator.GetCurrent : TIterator;
begin
  Result := Self;
end;

{ TFilterEnumerator }

constructor TFilterEnumerator{$IFNDEF FPC}<V, Iterator, Functor>{$ENDIF}
  .Create (AIterator : Iterator; AFilter : Functor);
begin
  FBaseIterator := AIterator;
  FFunctor := AFilter;
  FIterator := FirstEntry;
end;

destructor TFilterEnumerator{$IFNDEF FPC}<V, Iterator, Functor>{$ENDIF}
  .Destroy;
begin
  FIterator.Free;
  inherited Destroy;
end;

function TFilterEnumerator{$IFNDEF FPC}<V, Iterator, Functor>{$ENDIF}
  .MoveNext : Boolean;
begin
  Result := FIterator.MoveNext;
end;

function TFilterEnumerator{$IFNDEF FPC}<V, Iterator, Functor>{$ENDIF}
  .FirstEntry : TIterator;
begin
  Result := TIterator.Create(Iterator(FBaseIterator.GetEnumerator), FFunctor);
end;

function TFilterEnumerator{$IFNDEF FPC}<V, Iterator, Functor>{$ENDIF}
  .GetEnumerator : TIterator;
begin
  Result := FirstEntry;
end;

function TFilterEnumerator{$IFNDEF FPC}<V, Iterator, Functor>{$ENDIF}
  .GetCurrent : TIterator;
begin
  Result := FIterator;
end;

end.
