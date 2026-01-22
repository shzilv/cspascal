PROGRAM FindMedian;
USES csp;
VAR
  myList : LIST;
  n : INTEGER;

FUNCTION Median(aList : LIST) : REAL;
VAR
  i : INTEGER;
  med : REAL;
BEGIN
  IF Length(aList) MOD 2 = 0 Then BubbleSort(aList);
  med := aList[Length(aList) DIV 2] + aList[Length(aList) div 2 + 1];
  med := med/2;
  IF Length(aList) MOD 2 = 1 Then BubbleSort(aList);
  med := aList[Length(aList) div 2 + 1];

  med := Median(aList);

END;
BEGIN
  REPEAT
  Writeln('How many random elements do you want ? ');
  readln(n);
  If (n <= 0) or (n > SIZE) THEN
     writeln('N should be positive and less than ', SIZE);
  UNTIL (n > 0) and (n <= SIZE);
  RandomList(myList, n);
  PrintList(myList);
  writeln('Average of myList =  ', Average(myList):3:2);
  BubbleSort(myList);
  PrintList(myList);
  readln;
  Median(myList);
  writeln('The median is = ', Median(myList));
  readln;
END.