program teamweights;
CONST
  MAXSIZE = 20;
TYPE
  List = ARRAY[1..MAXSIZE] OF REAL;
VAR
  weights : List;
  teamSize : INTEGER;
  average : REAL;
  sum : REAL;
  i : INTEGER;
BEGIN
  Write('What is the amount of players on the team:  ');
  Read(teamSize);

  FOR i := 1 TO teamSize DO
  BEGIN
     Write('What are the weights for each player: ');
     Read(weights[i]);
  END;
  FOR i := 1 TO teamSize DO Writeln('These are all the weights: ', weights[i]);
    Readln(teamSize);

    sum := 0;
    FOR i := 1 TO MAXSIZE DO
      sum := sum + weights[i];

    average := sum/teamSize

END.