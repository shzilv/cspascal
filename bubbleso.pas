program testsort;
USES csp;
VAR
  myList : LIST;
  i, j, temp : INTEGER;
BEGIN
  RandomList(myList, 255);
  Writeln('Unsorted : ');
  PrintList(myList);
  BubbleSort(myList);
  Writeln('Sorted : ');
  PrintList(myList);
  Readln;
END.