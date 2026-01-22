program newtype;
CONST
  NUMRECS = 2;
VAR
  name : ARRAY[1..NUMRECS] OF STRING;
  age : ARRAY[1..NUMRECS] OF INTEGER;
  gpa : ARRAY[1..NUMRECS] OF REAL;
  i : INTEGER;
BEGIN
  FOR i := 1 to NUMRECS DO
  BEGIN
  write('What is the name of student ', i, '? ');
  Readln(name[i]);

  write('What is the age of student ', i, '? ');
  Readln(age[i]);

  write('What is the GPA of student ', i, '? ');
  Readln(gpa[i]);
  END;

  writeln('The name of the 2nd student is ', name[2]);
  writeln('The age of the 1st student is ', age[1]);
  writeln('The average gpa of both students is ', (gpa[1] + gpa[2])/2);

  Readln;
END.