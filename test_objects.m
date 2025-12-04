% Create a Person
p = Person("Ana", 23);
p.greet();
disp(p);

p = p.birthday();
fprintf("After birthday, age = %d\n", p.Age);

% create a Student (subclass)
s = Student("Jack", 24, "Biology", 3.7);
s.greet();      % inherited
s.study(2);     % student-only
disp(s);

s.GPA = 3.9;
fprintf("%s's new GPA is %.2f\n", s.Name, s.GPA);
