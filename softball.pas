 program softballHeights(input, output);
 CONST
   MAXTEAM = 22;
TYPE
  List = ARRAY[1..MAXTEAM] OF INTEGER;

 VAR
  teamNum : INTEGER;
  average : REAL;
  heights : List;

FUNCTION AverageHeight(heightList : List; num : INTEGER) : REAL;
VAR
 i, sum : INTEGER;
BEGIN
 sum := 0
 FOR i n:=
BEGIN
  write('How many players are on the team: ');
  readln(teamNum);
  FOR i := 1 TO teamNum DO
  BEGIN
    write('What is the height of each player: ');
    readln(heights[i]);
  END;
  sum := 0;
  FOR i := 1 TO teamNum DO sum := sum + heights[i];
  writeln('average = ', sum/teamNum);
  readln(i);






END.