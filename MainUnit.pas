unit MainUnit;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, ExtCtrls, Math;

type
  { TMainForm }
  TMainForm = class(TForm)
    btnCalculate: TButton;
    cbProblem: TComboBox;
    edtLimit: TEdit;
    lblProblem: TLabel;
    lblLimit: TLabel;
    memoDescription: TMemo;
    memoResult: TMemo;
    pbSDF: TPaintBox;
    Timer1: TTimer;
    procedure btnCalculateClick(Sender: TObject);
    procedure cbProblemChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure pbSDFPaint(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
  private
    FTime: Double;
    procedure UpdateDescription;
    
    function SolveProblem1(Limit: Int64): String;
    function SolveProblem2(Limit: Int64): String;
    function SolveProblem3(Limit: Int64): String;
    function SolveProblem4(Limit: Int64): String;
    function SolveProblem5(Limit: Int64): String;
    function SolveProblem6(Limit: Int64): String;
    function SolveProblem7(Limit: Int64): String;
    function SolveProblem8(Limit: Int64): String;
    function SolveProblem9(Limit: Int64): String;
    function SolveProblem10(Limit: Int64): String;
    function SolveProblem11(Limit: Int64): String;
    function SolveProblem12(Limit: Int64): String;
    function SolveProblem13(Limit: Int64): String;
    function SolveProblem14(Limit: Int64): String;
    function SolveProblem15(Limit: Int64): String;
    
    // SDF helpers
    function SDFCircle(px, py, cx, cy, r: Double): Double;
    function SDFBox(px, py, cx, cy, bx, by: Double): Double;
    function SDFUnion(d1, d2: Double): Double;
    function SDFSubtraction(d1, d2: Double): Double;
    function SDFIntersection(d1, d2: Double): Double;
    function SDFSmoothUnion(d1, d2, k: Double): Double;
  public

  end;

var
  MainForm: TMainForm;

implementation

{$R *.lfm}

{ TMainForm }

procedure TMainForm.FormCreate(Sender: TObject);
var
  i: Integer;
begin
  for i := 1 to 15 do
    cbProblem.Items.Add('Problem ' + IntToStr(i));
  cbProblem.ItemIndex := 0;
  edtLimit.Text := '1000';
  FTime := 0;
  UpdateDescription;
end;

procedure TMainForm.cbProblemChange(Sender: TObject);
begin
  UpdateDescription;
end;

procedure TMainForm.UpdateDescription;
var
  Desc: String;
begin
  case cbProblem.ItemIndex + 1 of
    1: Desc := 'Problem 1: Multiples of 3 and 5.' + #13#10 + 'Find the sum of all the multiples of 3 or 5 below N.';
    2: Desc := 'Problem 2: Even Fibonacci numbers.' + #13#10 + 'By considering the terms in the Fibonacci sequence whose values do not exceed N, find the sum of the even-valued terms.';
    3: Desc := 'Problem 3: Largest prime factor.' + #13#10 + 'What is the largest prime factor of the number N?';
    4: Desc := 'Problem 4: Largest palindrome product.' + #13#10 + 'Find the largest palindrome made from the product of two numbers up to N.';
    5: Desc := 'Problem 5: Smallest multiple.' + #13#10 + 'What is the smallest positive number that is evenly divisible by all of the numbers from 1 to N?';
    6: Desc := 'Problem 6: Sum square difference.' + #13#10 + 'Find the difference between the sum of the squares of the first N natural numbers and the square of the sum.';
    7: Desc := 'Problem 7: 10001st prime.' + #13#10 + 'What is the Nth prime number?';
    8: Desc := 'Problem 8: Largest product in a series.' + #13#10 + 'Find the greatest product of adjacent digits in a large number.';
    9: Desc := 'Problem 9: Special Pythagorean triplet.' + #13#10 + 'There exists exactly one Pythagorean triplet for which a + b + c = N. Find the product abc.';
    10: Desc := 'Problem 10: Summation of primes.' + #13#10 + 'Find the sum of all the primes below N.';
    11: Desc := 'Problem 11: Largest product in a grid.' + #13#10 + 'What is the greatest product of four adjacent numbers in the same direction in a grid?';
    12: Desc := 'Problem 12: Highly divisible triangular number.' + #13#10 + 'What is the value of the first triangle number to have over N divisors?';
    13: Desc := 'Problem 13: Large sum.' + #13#10 + 'Work out the first ten digits of the sum of many 50-digit numbers.';
    14: Desc := 'Problem 14: Longest Collatz sequence.' + #13#10 + 'Which starting number, under N, produces the longest chain?';
    15: Desc := 'Problem 15: Lattice paths.' + #13#10 + 'Starting in the top left corner of a NxN grid, how many such routes are there through the grid?';
    else Desc := 'Select a problem.';
  end;
  memoDescription.Text := Desc;
end;

procedure TMainForm.Timer1Timer(Sender: TObject);
begin
  FTime := FTime + 0.1;
  pbSDF.Invalidate;
end;

procedure TMainForm.btnCalculateClick(Sender: TObject);
var
  ProbIdx: Integer;
  Limit: Int64;
  Res: String;
begin
  ProbIdx := cbProblem.ItemIndex + 1;
  Limit := StrToIntDef(edtLimit.Text, 0);
  
  memoResult.Clear;
  memoResult.Lines.Add('Calculating Problem ' + IntToStr(ProbIdx) + ' with Limit = ' + IntToStr(Limit) + '...');
  
  case ProbIdx of
    1: Res := SolveProblem1(Limit);
    2: Res := SolveProblem2(Limit);
    3: Res := SolveProblem3(Limit);
    4: Res := SolveProblem4(Limit);
    5: Res := SolveProblem5(Limit);
    6: Res := SolveProblem6(Limit);
    7: Res := SolveProblem7(Limit);
    8: Res := SolveProblem8(Limit);
    9: Res := SolveProblem9(Limit);
    10: Res := SolveProblem10(Limit);
    11: Res := SolveProblem11(Limit);
    12: Res := SolveProblem12(Limit);
    13: Res := SolveProblem13(Limit);
    14: Res := SolveProblem14(Limit);
    15: Res := SolveProblem15(Limit);
    else Res := 'Not implemented yet.';
  end;
  
  memoResult.Lines.Add('Result: ' + Res);
end;

// Existing problem solvers below...
function TMainForm.SolveProblem1(Limit: Int64): String;
var
  i: Int64;
  sum: Int64;
begin
  sum := 0;
  for i := 1 to Limit - 1 do
  begin
    if (i mod 3 = 0) or (i mod 5 = 0) then
      sum := sum + i;
  end;
  Result := IntToStr(sum);
end;

function TMainForm.SolveProblem2(Limit: Int64): String;
var
  a, b, c, sum: Int64;
begin
  a := 1;
  b := 2;
  sum := 0;
  while b <= Limit do
  begin
    if b mod 2 = 0 then
      sum := sum + b;
    c := a + b;
    a := b;
    b := c;
  end;
  Result := IntToStr(sum);
end;

function TMainForm.SolveProblem3(Limit: Int64): String;
var
  n, d, largest: Int64;
begin
  n := Limit;
  d := 2;
  largest := 1;
  while n > 1 do
  begin
    if n mod d = 0 then
    begin
      largest := d;
      while n mod d = 0 do
        n := n div d;
    end;
    if d = 2 then d := 3 else d := d + 2;
    if d * d > n then
    begin
      if n > 1 then largest := n;
      break;
    end;
  end;
  Result := IntToStr(largest);
end;

function TMainForm.SolveProblem4(Limit: Int64): String;
  function IsPalindrome(n: Int64): Boolean;
  var
    s, rev: String;
    i: Integer;
  begin
    s := IntToStr(n);
    rev := '';
    for i := Length(s) downto 1 do
      rev := rev + s[i];
    Result := s = rev;
  end;
var
  i, j, maxPal, prod, maxFactor: Int64;
begin
  maxPal := 0;
  maxFactor := Limit; 
  for i := maxFactor downto 100 do
  begin
    for j := i downto 100 do
    begin
      prod := i * j;
      if prod <= maxPal then break;
      if IsPalindrome(prod) then
        maxPal := prod;
    end;
  end;
  Result := IntToStr(maxPal);
end;

function TMainForm.SolveProblem5(Limit: Int64): String;
  function GCD(a, b: Int64): Int64;
  var
    temp: Int64;
  begin
    while b <> 0 do
    begin
      temp := b;
      b := a mod b;
      a := temp;
    end;
    Result := a;
  end;
  function LCM(a, b: Int64): Int64;
  begin
    Result := (a div GCD(a, b)) * b;
  end;
var
  i, res: Int64;
begin
  res := 1;
  for i := 2 to Limit do
    res := LCM(res, i);
  Result := IntToStr(res);
end;

function TMainForm.SolveProblem6(Limit: Int64): String;
var
  sumOfSquares, squareOfSum, i: Int64;
begin
  sumOfSquares := 0;
  squareOfSum := 0;
  for i := 1 to Limit do
  begin
    sumOfSquares := sumOfSquares + (i * i);
    squareOfSum := squareOfSum + i;
  end;
  squareOfSum := squareOfSum * squareOfSum;
  Result := IntToStr(squareOfSum - sumOfSquares);
end;

function TMainForm.SolveProblem7(Limit: Int64): String;
var
  count, current, i: Int64;
  isPrime: Boolean;
begin
  if Limit < 1 then Exit('0');
  count := 0;
  current := 1;
  while count < Limit do
  begin
    Inc(current);
    isPrime := True;
    for i := 2 to Trunc(Sqrt(current)) do
      if current mod i = 0 then
      begin
        isPrime := False;
        break;
      end;
    if isPrime then Inc(count);
  end;
  Result := IntToStr(current);
end;

function TMainForm.SolveProblem8(Limit: Int64): String;
begin
  Result := 'Problem 8 requires a specific 1000 digit string. Implementation depends on full string input.';
end;

function TMainForm.SolveProblem9(Limit: Int64): String;
var
  a, b, c: Int64;
begin
  Result := 'Not found';
  for a := 1 to Limit div 3 do
  begin
    for b := a + 1 to Limit div 2 do
    begin
      c := Limit - a - b;
      if (a * a + b * b) = (c * c) then
      begin
        Result := IntToStr(a * b * c);
        Exit;
      end;
    end;
  end;
end;

function TMainForm.SolveProblem10(Limit: Int64): String;
var
  sum: Int64;
  primes: array of Boolean;
  i, j: Int64;
begin
  if Limit < 2 then Exit('0');
  SetLength(primes, Limit + 1);
  for i := 2 to Limit do primes[i] := True;
  sum := 0;
  for i := 2 to Limit - 1 do
  begin
    if primes[i] then
    begin
      sum := sum + i;
      j := i * i;
      while j < Limit do
      begin
        primes[j] := False;
        j := j + i;
      end;
    end;
  end;
  Result := IntToStr(sum);
end;

function TMainForm.SolveProblem11(Limit: Int64): String;
begin
  Result := 'Problem 11 requires a 20x20 grid matrix. Limit param not directly applicable.';
end;

function TMainForm.SolveProblem12(Limit: Int64): String;
var
  triangle, i, count, d: Int64;
begin
  triangle := 0;
  i := 1;
  while True do
  begin
    triangle := triangle + i;
    Inc(i);
    count := 0;
    for d := 1 to Trunc(Sqrt(triangle)) do
    begin
      if triangle mod d = 0 then
      begin
        Inc(count, 2);
        if d * d = triangle then Dec(count);
      end;
    end;
    if count > Limit then
    begin
      Result := IntToStr(triangle);
      Exit;
    end;
  end;
end;

function TMainForm.SolveProblem13(Limit: Int64): String;
begin
  Result := 'Problem 13 requires the sum of fifty 50-digit numbers (BigInt).';
end;

function TMainForm.SolveProblem14(Limit: Int64): String;
var
  maxLen, maxStart, i, len, n: Int64;
begin
  maxLen := 0;
  maxStart := 0;
  for i := 1 to Limit - 1 do
  begin
    n := i;
    len := 1;
    while n > 1 do
    begin
      if n mod 2 = 0 then n := n div 2
      else n := 3 * n + 1;
      Inc(len);
    end;
    if len > maxLen then
    begin
      maxLen := len;
      maxStart := i;
    end;
  end;
  Result := IntToStr(maxStart);
end;

function TMainForm.SolveProblem15(Limit: Int64): String;
var
  grid: array of array of Int64;
  i, j: Integer;
begin
  SetLength(grid, Limit + 1, Limit + 1);
  for i := 0 to Limit do
  begin
    grid[i, 0] := 1;
    grid[0, i] := 1;
  end;
  for i := 1 to Limit do
    for j := 1 to Limit do
      grid[i, j] := grid[i - 1, j] + grid[i, j - 1];
  Result := IntToStr(grid[Limit, Limit]);
end;

// Simple 2D SDF functions
function TMainForm.SDFCircle(px, py, cx, cy, r: Double): Double;
begin
  Result := Sqrt(Sqr(px - cx) + Sqr(py - cy)) - r;
end;

function TMainForm.SDFBox(px, py, cx, cy, bx, by: Double): Double;
var
  dx, dy: Double;
begin
  dx := Abs(px - cx) - bx;
  dy := Abs(py - cy) - by;
  Result := Sqrt(Sqr(Max(dx, 0)) + Sqr(Max(dy, 0))) + Min(Max(dx, dy), 0.0);
end;

function TMainForm.SDFUnion(d1, d2: Double): Double;
begin
  if d1 < d2 then Result := d1 else Result := d2;
end;

function TMainForm.SDFSubtraction(d1, d2: Double): Double;
begin
  if -d1 > d2 then Result := -d1 else Result := d2;
end;

function TMainForm.SDFIntersection(d1, d2: Double): Double;
begin
  if d1 > d2 then Result := d1 else Result := d2;
end;

function TMainForm.SDFSmoothUnion(d1, d2, k: Double): Double;
var
  h: Double;
begin
  h := Max(k - Abs(d1 - d2), 0.0) / k;
  Result := Min(d1, d2) - h * h * k * (1.0 / 4.0);
end;

procedure TMainForm.pbSDFPaint(Sender: TObject);
var
  x, y: Integer;
  d, d1, d2, d3: Double;
  cValue: Byte;
  prob: Integer;
  cx, cy: Double;
  cx_osc, cy_osc: Double;
begin
  prob := cbProblem.ItemIndex + 1;
  cx := pbSDF.Width / 2;
  cy := pbSDF.Height / 2;
  
  cx_osc := cx + Sin(FTime) * 40;
  cy_osc := cy + Cos(FTime * 1.3) * 40;
  
  for y := 0 to pbSDF.Height - 1 do
  begin
    for x := 0 to pbSDF.Width - 1 do
    begin
      // Base dynamic shapes driven by time and problem number
      d1 := SDFCircle(x, y, cx_osc, cy_osc, 60 + Sin(FTime * 2) * 10);
      d2 := SDFBox(x, y, cx, cy, 100, 30 + Cos(FTime) * 10);
      
      // Switch shapes based on problem for variety
      if prob mod 3 = 0 then
      begin
        d := SDFSmoothUnion(d1, d2, 30.0);
        d3 := SDFCircle(x, y, cx - 60, cy + 30, 40);
        d := SDFSubtraction(d3, d);
      end
      else if prob mod 2 = 0 then
      begin
        d := SDFIntersection(d1, SDFBox(x, y, cx, cy, 80, 80));
        d := SDFUnion(d, SDFCircle(x, y, cx + Sin(FTime)*60, cy, 20));
      end
      else
      begin
        d := SDFSubtraction(d1, d2);
        d := SDFUnion(d, SDFCircle(x, y, cx, cy_osc + 50, 30));
      end;
      
      // Render color bands (Distance Field visualization)
      if d < 0 then
      begin
        // Inside (Warm/Pulsing)
        cValue := Trunc(Max(0, Min(255, 255 + d * 4 + Sin(FTime * 3) * 20)));
        pbSDF.Canvas.Pixels[x, y] := RGBToColor(cValue, 80, 255 - cValue);
      end
      else
      begin
        // Outside (Cool/Grayscale ripples)
        cValue := Trunc(Max(0, Min(255, 255 - d * 2)));
        // Add contour lines for that cool SDF look that ripples over time
        if (Trunc(d - FTime * 20) mod 20) < 2 then
          pbSDF.Canvas.Pixels[x, y] := clBlack
        else
          pbSDF.Canvas.Pixels[x, y] := RGBToColor(cValue div 2, cValue, cValue);
      end;
    end;
  end;
  
  // Draw Legend UI overlay
  pbSDF.Canvas.Font.Color := clWhite;
  pbSDF.Canvas.Font.Size := 10;
  pbSDF.Canvas.Font.Style := [fsBold];
  pbSDF.Canvas.Brush.Style := bsClear;
  pbSDF.Canvas.TextOut(10, 10, '=== SDF LEGEND ===');
  pbSDF.Canvas.Font.Style := [];
  pbSDF.Canvas.TextOut(10, 30, 'Interior: Warm tones (d < 0)');
  pbSDF.Canvas.TextOut(10, 50, 'Exterior: Cyan/Grayscale (d > 0)');
  pbSDF.Canvas.TextOut(10, 70, 'Black bands: Iso-contours (moving)');
  pbSDF.Canvas.TextOut(10, 90, 'Morphing: Time & Problem modulo driven');
end;

end.