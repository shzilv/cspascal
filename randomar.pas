program randarrays(output);

CONST
 SIZE = 10;

TYPE
  list = ARRAY[1..SIZE] of INTEGER;
VAR
 arr : list;
 i : INTEGER;
 sum : INTEGER;
BEGIN
  Randomize;
    FOR i := 1 TO SIZE DO arr[i] := Random(101);
  FOR i := 1 TO SIZE DO writeln('Array #', i, ' is ', arr[i]);
  sum := 0;
  FOR i := 1 to SIZE DO sum := sum + arr[i];

  Writeln('The sum of the array is ', sum);

  min := arr[1];
  FOR i := 2 TO SIZE DO



  Readln(i);
END.
