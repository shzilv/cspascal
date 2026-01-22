program CALCAVG;

CONST
  MAXSIZE = 20;
TYPE
  List = ARRAY[1..MAXSIZE] OF REAL;
VAR
  arr : List;
  average : REAL;
  i : INTEGER;
  sum : REAL;
  numGrades : INTEGER;
BEGIN
  Write('How many assignments do you have? ');
  readln(numGrades);
  FOR i := 1 TO numGrades DO
  BEGIN
   write('What is the grade of each assignment? ');
   readln(arr[i]);
  END;
  sum := 0;
  FOR i := 1 TO numGrades DO
   sum := sum + arr[i];
  average := sum/numGrades;
  readln(average);

END.