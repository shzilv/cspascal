program ordinal;
VAR
  num : INTEGER;
  ans : STRING;
FUNCTION toOrdinal(n : WORD) : STRING;
VAR
  ending : STRING;
  BEGIN
    IF n = 1 THEN ending := 'st'
    ELSE IF n = 2 THEN ending := 'nd'
    ELSE IF n = 3 THEN ending := 'rd'
    ELSE ending := 'th';
    toOrdinal := chr(n + 48) + ending;

  END;
BEGIN
  writeln(toOrdinal(1));
  writeln(toOrdinal(2));
  writeln(toOrdinal(3));
  writeln(toOrdinal(4));
  writeln(toOrdinal(5));
  writeln(toOrdinal(9));
  readln(num);

END.