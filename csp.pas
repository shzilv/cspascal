UNIT csp;

INTERFACE

{ List Data Type }
CONST
  SIZE = 255;


TYPE
  LIST = ARRAY[0..SIZE] OF INTEGER;


{ List Functions/Procedures }
PROCEDURE PrintList(aList : LIST);
FUNCTION Length(aList : LIST ) : INTEGER;
PROCEDURE Append(VAR aList : LIST; value : INTEGER);
PROCEDURE Insert(VAR aList : LIST; i, value : INTEGER);
PROCEDURE Remove(VAR aList : LIST; i : INTEGER);
FUNCTION IsInList(aList : LIST; val : INTEGER) : BOOLEAN;
PROCEDURE RandomList(VAR aList : LIST; n : INTEGER);
{ List Data Functions/Procedures }
FUNCTION Sum(aList : LIST) : INTEGER;
FUNCTION Average(aList : LIST) : REAL;
FUNCTION Smallest(aList : LIST) : INTEGER;
FUNCTION Median(aList : LIST) : REAL;
FUNCTION BinarySearch (aList : LIST; value : INTEGER) : BOOLEAN;
FUNCTION LinearSearch(aList : LIST; value : INTEGER) : BOOLEAN;
PROCEDURE BubbleSort(VAR aList : LIST);
PROCEDURE Swap(VAR a, b : INTEGER);
PROCEDURE SelectionSort(VAR aList : LIST);
PROCEDURE InsertionSort(VAR aList : LIST);

{ String Functions }
FUNCTION Substring(s : STRING; start, n : INTEGER) : STRING;
FUNCTION Prefix(s : STRING; n : INTEGER) : STRING;
FUNCTION Reverse(s : STRING) : STRING;
FUNCTION Len(s : STRING) : INTEGER;
FUNCTION Concat(s1, s2 : STRING) : STRING;





IMPLEMENTATION
{ List Procedures/Functions }
PROCEDURE PrintList(aList : LIST);
VAR
  i : INTEGER;
BEGIN
  FOR i := 1 to Length(aList) DO
    Writeln('aList[', i, '] = ', aList[i]);
END;

FUNCTION Length(aList : LIST) : INTEGER;
BEGIN
  Length := aList[0];
END;

PROCEDURE Append(VAR aList : LIST; value : INTEGER);
BEGIN
  IF Length(aList) < SIZE Then
  BEGIN
    aList[0] := Length(aList) + 1;
    aList[Length(aList)] := value;
  END;
END;

PROCEDURE Insert(VAR aList : LIST; i, value : INTEGER);
VAR
  index : INTEGER;
BEGIN
  IF i > Length(aList) Then Append(aList, value)
  ELSE IF (i > 0) AND (Length(aList) < SIZE) THEN
    BEGIN
      aList[0] := Length(aList) + 1;
      For index := Length(aList) DOWNTO i + 1 DO
       aList[index] := aList[index - 1];
      aList[i] := value;
    END;
END;

PROCEDURE Remove(VAR aList : LIST; i : INTEGER);
VAR
  index : INTEGER;
BEGIN
  If(0 < i) AND (i < Length(aList) + 1) THEN
  BEGIN
    aList[0] := Length(aList) - 1;
      FOR index := i TO Length(aList) DO
        aList[index] := aList[index + 1];
  END;
END;

FUNCTION IsInList(aList : LIST; val : INTEGER) : BOOLEAN;
VAR
  i : INTEGER;
  found : BOOLEAN;
BEGIN
  found := false;
  For i := 1 TO Length(aList) DO
  BEGIN
    If aList[i] = val then
    BEGIN
      found := true;
      break;
    END;
  END;
  IsInList := found;
END;

PROCEDURE RandomList(VAR aList : LIST; n : INTEGER);
VAR
  i : INTEGER;
BEGIN
  Randomize;
  For i := 1 to n DO
    Append(aList, Random(100));
END;

{ List Data Functions/Procedures }
FUNCTION Sum(aList : LIST) : INTEGER;
VAR
  total, i : INTEGER;
BEGIN
  total := 0;
  FOR i := 1 TO Length(aList) DO
    total := aList[i] + total;
  Sum := total;
END;

FUNCTION Average(aList : LIST) : REAL;
BEGIN
  Average := Sum(aList) / Length(aList);
END;

FUNCTION Smallest(aList : LIST) : INTEGER;
VAR
  i, min : INTEGER;
BEGIN
  min := aList[1];
  FOR i := 2 to Length(aList) DO
    IF aList[i] < min THEN min := aList[i];

  Smallest := min;
END;

FUNCTION Median(aList : LIST) : REAL;
VAR
  i : INTEGER;
  med : REAL;
BEGIN
  IF Length(aList) MOD 2 = 0 Then
  BEGIN
    med := aList[Length(aList) DIV 2] + aList[Length(aList) div 2 + 1];
    med := med/2;
  END
  ELSE
    med := aList[Length(aList) div 2 + 1];

  med := Median(aList);
End;

FUNCTION BinarySearch(aList : LIST; value : INTEGER) : BOOLEAN;
VAR
  l, r, mid, count : INTEGER;
  Found : BOOLEAN;
BEGIN
  Found := FALSE;
  l := 1;
  r := Length(aList);
  count := 0;
  REPEAT
    mid := (l + r) DIV 2;
    IF aList[mid] = value THEN
    BEGIN
      Found := TRUE;
      Break;
    END
    ELSE IF aList[mid] < value THEN l := mid + 1
    ELSE r := mid - 1;
  UNTIL l > r;
  Writeln('Number of searches = ', count);
  BinarySearch := Found;
END;

FUNCTION LinearSearch(aList : LIST; value : INTEGER) : BOOLEAN;
VAR
  i, count : INTEGER;
  Found : BOOLEAN;
BEGIN
  Found := FALSE;
  count := 0;
  For i := 1 to Length(aList) DO
  BEGIN
    count := count + 1;
    If aList[i] = value THEN
    BEGIN
      Found := TRUE;
      Break;
    END;
  END;
  Writeln('Number of searches = ', count);
  LinearSearch := Found;
END;

PROCEDURE BubbleSort(VAR aList : LIST);
VAR
  i, j : INTEGER;
BEGIN
  FOR i := 1 to Length(aList) - 1 DO
    FOR j := 1 TO Length(aList) - i DO
      IF aList[j] > aList[j + 1] THEN
        Swap(aList[j], aList[j + 1]);
END;

PROCEDURE Swap(VAR a, b : INTEGER);
VAR
  temp : INTEGER;
BEGIN
  temp := a;
  a := b;
  b := temp;
END;

PROCEDURE SelectionSort(VAR aList : LIST);
VAR
 i, j, min : INTEGER;
BEGIN
  FOR i := 1 to Length(aList) - 1 DO
    BEGIN
      min := i;
      FOR j := i + 1 TO Length(aList) DO
        IF aList[j] < aList[min] THEN min := j;
      Swap(aList[i], aList[min]);
    END;
END;
PROCEDURE InsertionSort(VAR aList : LIST);
VAR
  i, j : INTEGER;
BEGIN
  FOR i := 1 to Length(aList) - 1 DO
    BEGIN

    END;
END;
{ String Functions }
FUNCTION Substring(s : STRING; start, n : INTEGER) : STRING;
VAR
  i : INTEGER;
  temps : STRING;
BEGIN
  IF start > Len(s) THEN start := Len(s);
  FOR i := 1 to n DO
   temps[i] := s[start + i - 1];
  temps[0] := chr(n);
  Substring := temps;
END;

FUNCTION Prefix(s : STRING; n : INTEGER) : STRING;
VAR
  i : INTEGER;
  temps: STRING;
BEGIN
  IF n > Len(s) THEN n := Len(s);
  FOR i := 1 to n DO
    temps[i] := s[i];
   temps[0] := chr(n);
   Prefix := temps;

End;




FUNCTION Reverse(s : STRING) : STRING;
VAR
  i : INTEGER;
  temps : STRING;
BEGIN
  FOR i := 1 TO Len(s) DO
  temps[i] := s[len(s) - i + 1];

  temps[0] := s[0];
END;


FUNCTION Len(s : STRING) : INTEGER;
  BEGIN
    Len := ord(s[0]);
  END;


FUNCTION Concat(s1, s2 : STRING) : STRING;
VAR
  i : INTEGER;
  temps : STRING;
BEGIN
  For i:= 1 to Len(s1) DO
    temps[i] := s1[i];

  temps[0] := Chr(Len(s1) + Len(s2));


  FOR i := 1 to Len(s2) DO
    temps[i + Len(s1)] := s2[i];

      Concat := temps;
END;
END.
