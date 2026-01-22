program concattest;
USES csp;
VAR
  s : STRING;
BEGIN
  writeln(Concat('Hello ', 'world'));
  writeln(Concat('Mr ', 'Murray'));
  writeln(Concat('Shazil ', 'Virani'));
  readln(s);
END.