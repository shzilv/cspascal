program binary;
VAR
  i : INTEGER;
  w : WORD;
FUNCTION IntToBinary(n : INTEGER) : STRING;
  VAR
    result, sign : STRING;
  BEGIN
    If n = 0 THEN result := '0'
    ELSE
    BEGIN
      result := '';
      WHILE n > 0 DO
      BEGIN
        result := Chr(Ord('0') + (n MOD 2)) + result;
        n := n DIV 2;
      END;
    END;
    IntToBinary := result;
  END;

FUNCTION StrToInt(s : STRING) : WORD;
  VAR
    w, i : WORD;

  BEGIN
    i := 32768;
    w := 0;
    WHILE s <> '' O
    BEGIN
      IF

BEGIN
  i := 1;
  w := 1; { 0 to 2^16-1 }
  WHILE i <> 0 DO
  BEGIN
    writeln(i, ' = ', IntToBinary(i));
    i := i + 1;
  END;

  WHILE w > 0 DO
  BEGIN
    writeln(w, ' = ', IntToBinary(w));
    w := 2*w;
  END;
  writeln(w);
  Readln;
END.