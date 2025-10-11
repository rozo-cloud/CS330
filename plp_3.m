%% if/else
x = true;
if x
    disp("x is true");
else
    disp("x is false");
end


%% if / elseif / else
score = 85;
if score >= 90
    grade = "A";
elseif score >= 80
    grade = "B";
else
    grade = "C or below";
end
disp("Grade: " + grade);

%% short-circuits
hasSeeds = true;
isFruit = false;

if isFruit && hasSeeds %% skips checking the second part if the first is F
    disp("This plant grows fruit with seeds!");
elseif isFruit && ~hasSeeds
    disp("This fruit has no seeds!");
else
    disp("Not a fruit!");
end

%% switch-case
fruit = "apple";

switch fruit
    case "orange"
        disp("Oranges have vitamin C!");
    case "apple"
        disp("Apples have seeds");
    case "banana"
        disp("Bananas don't have seeds!");
    otherwise
        disp("Not sure about this fruit, but I'm sure it's tasty!");
end