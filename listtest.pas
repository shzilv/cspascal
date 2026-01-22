program listtest;
USES csp;
VAR
  myList : LIST;
  i : INTEGER;
BEGIN
  Writeln('Length = ', Length(myList));
  Append(myList, 10);
  Append(myList, 3);
  Append(myList, 8);

  Writeln('Length = ', Length(myList));
  Readln(myList[1]);

  PrintList(myList);
  readln(myList[1]);

END.