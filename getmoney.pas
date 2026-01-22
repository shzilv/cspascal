program GetMoney(INPUT, OUTPUT);
CONST
 SIZE = 5;
TYPE
 List = ARRAY[1..SIZE] OF INTEGER;
VAR
  i : INTEGER;
  num : INTEGER;
  arr : List;
BEGIN

 FOR i := 1 TO num DO
 BEGIN
  Writeln('Enter size # of dollars: ');
  readln(num);
  arr[i] := num;
 END;
read(num);
END.