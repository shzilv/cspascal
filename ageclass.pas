PROGRAM AgeClassifer(Input,Output);
VAR
  Age : INTEGER;
  Class : CHAR;
PROCEDURE PrintClass(Class : CHAR);
BEGIN
  IF Class = 'c' THEN Writeln('You are a child')
  ELSE IF Class = 't' THEN Writeln('You are a teenager')
  ELSE IF Class = 'a' THEN Writeln('You are an adult');
END;
FUNCTION ClassifyAge(Age : INTEGER) : CHAR;

BEGIN
  IF Age<=12 THEN ClassifyAge := 'c' ELSE IF Age>=13 Then ClassifyAge := 't';
  IF Age>19 THEN ClassifyAge := 'a' ELSE IF (Age>=13) AND(Age<=19) THEN ClassifyAge := 't';
END;
BEGIN
  REPEAT
  Write('Enter your age: ');
  Read(Age);
  IF (Age < 0) OR (Age > 120) THEN Writeln('That age is out of range');
  UNTIL (Age >= 0) AND (Age > 120);
  Class := ClassifyAge(Age);
  PrintClass(Class);
  Read(age);
END.
