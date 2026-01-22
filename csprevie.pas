PROGRAM cspreview;
CONST
  SIZE = 20;
TYPE
  LIST = ARRAY[0..SIZE] OF INTEGER;

VAR
  list1, list2 : LIST;
  i, j, n : INTEGER;

BEGIN
  Randomize;
  For i := 1 to SIZE DO
    list1[i] := Random(50);
  list1[0] := SIZE;
  For i := 1 to SIZE DO
    writeln('list1[', i, '] = ', list1[i]);


  n := 0
  FOR i := 1 to SIZE DO
     n := n + list1[i]l

  n := list1[1];
  FOR i := 2 to SIZE DO
    IF list1[i] = n THEN n := list1[i];

  Writeln(n);
  Readln;

END.