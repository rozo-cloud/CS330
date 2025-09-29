% Data types and naming

int = 5;

float = 3.14;

str = "Hello";

bool = true;

arr = [1, 2, 3, 4];

x = "5" + 6;
disp(x); % prints 56

% cell array (allows mixed types)
c = {1, "two", 3.0, false};

% dictionary (map)
d = containers.Map({'a','b'}, {1,2});

div = 7 / 2;  % 3.5 (float result);
disp("Dividing 7 / 2 = " + div);

concatStr = str + " World";  % string concatenation
disp("Concatenated string = " + concatStr);

% conversion
numFromStr = str2double("42");  % convert string to number
strFromNum = string(123); % convert number to string
