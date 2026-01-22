program strings;
VAR
  name, msg : string;
  len, i : INTEGER;
  money : REAL;

BEGIN
  Writeln('What is your name?  ');
  readln(name);
  msg := 'Hello ' + name + '.';
  len := length(msg);
  writeln('Your msg is ', len, ' long');
  msg := msg + ' It is nice to meet you.';
  len := ord(msg[0]);
  writeln('Your msg is ', len, ' long');
  writeln(msg);
  for i := 1 to length(msg) do
    writeln('msg[', i, '] = ', msg[i]);
  readln(name);

END.