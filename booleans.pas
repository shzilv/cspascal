Program booleans;
USES crt;
VAR
 a, b : INTEGER;
 p, q : BOOLEAN;
 c    : CHAR;
Begin
 p := 2 + 2 = 4;
 q := 5+5 <> 10;
 IF p or q then Writeln('if')
 ELSE Writeln('else');
 c := 'b';
 if c = 'a' then writeln('if')
 else writeln('then');

 a := 1;

 Repeat
   Writeln('Repeating ', a);
   a := a + 1;
   if keypressed then
   Begin
     c := readkey;
     a := 1;
   End
 Until c = 'q';
 writeln('out of loop');
 read(a);
END.