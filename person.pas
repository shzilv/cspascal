program person;
VAR
  name : string;
  hobby : string;
BEGIN
  write('What is your name? ');
  readln(name);
  write('What is your favorite hobby? ');
  readln(hobby);
  Write('Hello ', name, '. I also like ', hobby, '.');
  readln(name);
END.