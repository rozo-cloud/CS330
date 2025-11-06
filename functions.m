a = 4;
b = 3;

% multiply two numbers
function result = multiplyNums(a, b)
    result = a * b;
end

% recursive
function result = factorialRec(n)
    if n <= 1
        result = 1;
    else
        result = n * factorialRec(n - 1);
    end
end

% split a string in two halves
function [firstHalf, secondHalf] = splitString(s)
    mid = floor(strlength(s)/2);
    firstHalf = extractBefore(s, mid+1);
    secondHalf = extractAfter(s, mid);
end

% pass-by-value vs pass-by-reference
function testPassBy()
    x = 5;
    changeValue(x);
    disp(['After calling changeValue, x = ', num2str(x)]);
end

function changeValue(num)
    num = 10;
end




productResult = multiplyNums(a, b);
disp(['Product: ', num2str(productResult)]);

factResult = factorialRec(5);
disp(['Factorial: ', num2str(factResult)]);

[first, second] = splitString("HelloWorld");
disp(['First half: ', first, ', Second half: ', second]);

testPassBy();

