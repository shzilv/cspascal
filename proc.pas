program proc;
VAR
  m, n : INTEGER;
FUNCTION fplus1(num : integer) : INTEGER;
  BEGIN
    fplus1 := num + 1;
  END;
PROCEDURE pplus1(VAR num : INTEGER);
  BEGIN
    num := num + 1;
  END;
BEGIN
  n := 5;
  m := fplus1(n);
  writeln('n = ', n);
  writeln('m = ', m);
  pplus1(n);
  writeln('n = ', n);
  readln(m);
END.