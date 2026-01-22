Program Graphics;
uses Graph, Crt;
CONST
  MAXX = 640;
  MAXY = 480;
TYPE
  Triangle = ARRAY[1..4] of PointType;
var
  Gd, Gm: Integer;
  c: Char;
  x, y, i, p: Integer;
  Color, MyColor : WORD;
  MyTri : Triangle;
  MyPt : PointType;

begin
  Gd := Detect;
  InitGraph(Gd, Gm, 'C:\DOS\TP7\BGI');
  SetColor(Red);
  Color := GetMaxColor;
  Randomize;
  Repeat
    p := Random(8);
    For i := 1 to 3 DO
    BEGIN
      If p < 5 Then
      BEGIN
        MyTri[i].X := Random(MAXX DIV 2);
        MyTri[i].Y := Random(MAXY DIV 2);
     END
     ELSE
     If p < 7 Then
      BEGIN
        MyTri[i].X := Random(MAXX DIV 2) + MAXX DIV 2;
        MyTri[i].Y := Random(MAXY DIV 2);
     END
     ELSE If p < 9 Then
     BEGIN
        MyTri[i].X := Random(MAXX DIV 2);
        MyTri[i].Y := Random(MAXY DIV 2) + MAXY DIV 2;
     END
     ELSE
     BEGIN
        MyTri[i].X := Random(MAXX DIV 2) + MAXX DIV 2;
        MyxTri[i].Y := Random(MAXY DIV 2) + MAXY DIV 2;
    END;
    MyTri[4] := MyTri[1];
    MyColor := Random(Color);
    SetColor(myColor);
    SetFillStyle(SolidFill, MyColor);
    FillPoly(4, MyTri);
  UNTIL KeyPressed;
  x := 0;
  y := 0;
  Repeat
    if KeyPressed then
    begin
      c := ReadKey;
      ClearDevice;
      CASE C of
        'w': y := y - 5;
        's': y := y + 5;
        'a': x := x - 5;
        'd': x := x + 5;
      END;
      Circle(x + 150, y + 150, 50);
    end;
  Until c = 'q';
  CloseGraph;
end.