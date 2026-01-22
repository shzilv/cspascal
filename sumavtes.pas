PROGRAM sumavetest;
USES csp;
VAR
  myList : LIST;
  i : INTEGER;
  ave : REAL;
BEGIN
  Append(myList, 3);
  Append(myList, 7);
  Append(myList, 12);
  Append(myList, 2);
  Append(myList, 5);
  Append(myList, 1);
  writeln(Sum(myList));
  writeln(Average(myList));
  PrintList(myList);
  readln(i);
END.