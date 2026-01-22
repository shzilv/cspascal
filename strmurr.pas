program sub;
VAR
  s1, s2 : STRING;
  i, j : INTEGER;

FUNCTION substring(s : STRING; start, len : INTEGER) : STRING;
VAR
  i, stop : INTEGER;
  temps : STRING;
  BEGIN
  IF len > length(s) - start + 1 then stop := length(s) - start + 1
  ELSE stop := len;
    FOR i := 1 TO len DO
      temps[i] := s[start - 1 + i];
    temps[0] := chr(stop);
    substring := temps;

  END;

FUNCTION reverse(s : STRING) : STRING;
  VAR
    i, stop : INTEGER
    temps : STRING;
    tempc : CHAR;
  BEGIN
    temps := s;
    stop := round(length(s)/2);
    FOR i := 1 TO STOP DO
    BEGIN
     tempc := temps[i]
     temps[i] :=

BEGIN
  write('Enter a string: ');
  readln(s1);
  write('Enter the start: ');
  readln(i);
  write('Enter the length: ');
  readln(j);
  s2 := substring(s1, i, j);
  writeln('Your substring is: ',length(s2));
  writeln('The floor of half the substring is :  ', trunc( length(s2)/2 ) );
  readln(i);
END.