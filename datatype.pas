program datatype;
USES CRT;
VAR
  s : SHORTINT;
  i : INTEGER;
  l : LONGINT;
  b : BYTE;
  w : WORD;
  c : CHAR;
BEGIN
   c := 'a';
   writeln('c = ', c);
   writeln('ord(c) = ', ord(c));
   FOR i := 0 TO 255 DO
     BEGIN
       writeln(i,' = ', chr(i));
       c := ReadKey;
     END;
   s := $7F;
   writeln('s = ', s);
   s := s + 3;
   writeln('s = ', s);
   b := $FF;
   writeln('b = ', b);
   b := b + 1;
   writeln('b = ', b);
   i := $7FFF;
   writeln('i = ', i);
   i := i + 1;
   writeln('i = ',i);
   l :=$7FFFFFFF;
   writeln('l = ',l);
   l := l + 1;
   writeln('l = ',l);
   readln(i);
END.