PROGRAM testrand;
USES csp;
VAR
  myList : LIST;
  n : INTEGER;


BEGIN
  REPEAT
    Writeln('How many elements do you want? ');
    readln(n);
    IF (n <= 0) OR (n > SIZE) THEN
      writeln('Pick a number between 1 and ', SIZE);
  UNTIL (n > 0) AND (n <= SIZE);
  RandomList(myList, n);
  PrintList(myList);
  Readln;
  write('The smallest element in the list is ', Smallest(myList));
  readln;
END.