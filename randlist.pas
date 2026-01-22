PROGRAM RandList;
USES csp;
VAR
  myList : LIST;
  i, n : INTEGER;
BEGIN
  Randomize;
  Writeln('How many elements do you want in your list?');
  n := 30;

  If n > SIZE THEN n := SIZE;


  For i := 1 to n DO
    Append(myList, Random(10));

  PrintList(myList);
  IF IsInList(myList, 3) THEN writeln('3 is in there')
  ELSE writeln('3 is not in there');
  Readln;

END.