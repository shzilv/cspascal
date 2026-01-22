Program loops;
CONST
  SIZE = 7;
TYPE
  GradeList = ARRAY[1..SIZE] of INTEGER;
VAR
  num : INTEGER;
  sum : INTEGER;
  i   : INTEGER;
  times : INTEGER;
  grades : GradeList;
FUNCTION GetNum(low, high : INTEGER) : INTEGER;
  VAR num : INTEGER;
  FUNCTION Valid(n, low, high : INTEGER) : BOOLEAN;
  BEGIN
    Valid := (n >= low) AND (num <=high);
    END;

BEGIN
  REPEAT
    Writeln('Insert a number between ', low ,' and ', high ,': ');
    Read(num);
    If NOT Valid(num, low , high) THEN writeln('Try Again')
    UNTIL Valid(num,low, high);
    GetNum := num;
END;
BEGIN

  times := GetNum(4,SIZE);
  sum := 0;
  FOR i := 1 TO times DO
  BEGIN
   num := GetNum(0, 100);
   grades[i] := num;
   END;
   FOR i:= 1 to times do Writeln('grades[' , i', '] = ', grades[i]);
   FOR i := 1 to times DO sum := sum + grades[i];
   Writeln('Average = ', sum/times);
  read(num);
END.