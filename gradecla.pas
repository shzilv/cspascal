Program GradeClassifier;
VAR
  grade : INTEGER;
  letter : CHAR;
Procedure Printletter(letter : CHAR);
Begin
  IF letter = 'a' THEN Writeln('You have an A grade')
  ELSE IF letter = 'b' THEN Writeln('You have a B grade')
  ELSE IF letter = 'c' THEN Writeln('You have a C grade')
  ELSE IF letter = 'd' THEN Writeln('You have a D grade')
  ELSE IF letter = 'f' THEN Writeln('You are failing the class');
END;
FUNCTION Classifygrade(grade : INTEGER) : CHAR;

BEGIN
  IF grade>=90 THEN Classifygrade := 'a'
  ELSE IF grade>=80 THEN Classifygrade := 'b'
  ELSE IF grade>=70 THEN Classifygrade := 'c'
  ELSE IF grade>=60 THEN Classifygrade := 'd'
  ELSE IF grade<=59 THEN Classifygrade := 'f'
END;
BEGIN
  REPEAT
  Write('Enter your number grade: ');
  read(grade);
  IF (grade<0) OR (grade>100) THEN writeln('That grade is out of range')
  UNTIL (grade>0) AND (grade<100);
  letter := Classifygrade(grade);
  Printletter(letter);
  Read(grade);
END.






