# PLP Assignement
## PLP 5: Classes and Inheritance
### Objects
Modern MATLAB supports full object-oriented programming with classdef definitions. Classes can have properties, methods, events, etc. You create objects by calling the class constructor (a method with the same name as the class)

Sources: https://www.mathworks.com/help/matlab/matlab_oop/create-a-simple-class.html
https://www.mathworks.com/help/matlab/object-oriented-programming-in-matlab.html

### Naming conventions
It uses the same naming conventions as other languages, such as: class names using CamelCase or Capitalized, and property and method names using lowerCamelCase or lower_case 

### Standard methods
MATLAB doesn't have one universal required method like Java's toString(), but it does have several standard method names that many classes are expected to implement because MATLAB calls them automatically. Some are: 
- disp / display: MATLAB automatically calls these when you type an object’s name in the command window. This is the closest equivalent to toString() 
- eq, lt, gt, etc: operator methods that let objects define what ==, <, >, +, etc.

### How does inheritance work?
To make a subclass that inherits properties and methods from SuperClass, use: 
```
classdef SubClass < SuperClass 
```
When inheriting from multiple classes, use the & character to indicate the combination of the superclasses:
```
classdef ClassName < SuperClass1 & SuperClass2
```

Source: https://www.mathworks.com/help/matlab/matlab_oop/subclass-syntax.html

### How are method-name conflicts / overloading resolved?
When a subclass inherits from a superclass, MATLAB looks for methods in a specific order. If the subclass defines a method with the same name as one in the parent class, the subclass version always wins (this is just normal method overriding). If several superclasses are listed using multiple inheritance, MATLAB requires that the inherited methods don't conflict. If two parent classes define the same method name and MATLAB can’t tell which one you mean, it gives an error and forces you to resolve the conflict by writing your own version in the subclass. This ensures that MATLAB never guesses or uses an ambiguous method


### Anything else important about MATLAB objects & inheritance?
- There are value classes (default) and handle classes (< handle). Handle classes have reference semantics (modifying inside methods changes the same object reference), whereas value classes behave more like structs (methods that modify must return the modified object). This is one of the most important practical differences when designing classes
- You can customize how MATLAB displays objects in the command window by overriding display/disp (see: https://www.mathworks.com/help/matlab/matlab_oop/custom-display-interface.html)


## PLP 4: Functions
### Syntax for declaring a function
To declare functions in Matlab, use the function keyword
- With outputs: function [out1,out2] = nameOfFunction(in1,in2)
- Single output (brackets optional): function out = nameOfFunction(in)
- No outputs: function nameOfFunction(in) or function [] = nameOfFunction(x)

The function line must be the first executable line in a function file.

Sources: https://www.mathworks.com/help/matlab/ref/function.html?s_tid=srchtitle_site_search_1_function
https://www.mathworks.com/help/matlab/matlab_prog/create-functions-in-files.html

### Rules about where the function must be placed in the file
In Matlab, when you create a function file (an .m file that starts with a function definition), the file name must match the name of the first (called 'primary') function in that file. If the names don’t match, Matlab will treat the file name as the function name and you may get errors or confusion. If your file starts with regular code and then local functions, Matlab treats it as a script and not a function file. You have to make sure the script file does not have the same name as any local function inside it in this case.

Sources: https://www.mathworks.com/help/matlab/ref/function.html
https://www.mathworks.com/matlabcentral/answers/396964-why-the-function-file-should-have-the-same-name-as-the-first-function-in-the-file


### Recursive functions
Matlab does support functions calling themselves. See functions.m for examples.

Source: https://www.mathworks.com/help/coder/ug/code-generation-for-recursive-functions.html

### Accepting multiple parameters. Can they be of different data types?
Yes. Functions accept multiple input arguments (e.g. functionName(a,b,c) ). Matlab is dynamically typed, so different input types are allowed (numbers, strings, arrays, etc)

### Returning multiple values at the same time. How is that implemented? 
Matlab does support multiple output arguments. Here's an example:
```
% function to return two outputs
function [x, y] = subFunTest(a, b)
    x = a + b;
    y = a * b;
end

% call function with two outputs
[sumResult, productResult] = subFunTest(3, 5);
% sumResult = 8, productResult = 15

% if you call with only one output:
onlyOne = subFunTest(3, 5);
% then onlyOne gets the value of x (in this case 8), and y is ignored
```

Source: https://www.mathworks.com/matlabcentral/answers/499692-how-to-get-multiple-outputs-from-a-function

### Pass-by-reference or pass-by-value
Matlab treats input arguments in functions as if by value in the sense that changes to the input variable inside the function do not affect the caller’s variable. However, for performance reasons Matlab uses a “copy-on-write” mechanism, so the actual data isn’t duplicated immediately when passed. Only when you modify it inside the function does Matlab make a copy.

Sources:https://www.mathworks.com/matlabcentral/answers/96960-does-matlab-pass-parameters-using-call-by-value-or-call-by-reference
https://www.mathworks.com/matlabcentral/answers/450892-passing-by-reference-vs-value

### Where are the arguments, parameters and local variables stored?
When you call a function, arguments are placed in the function workspace (a separate memory area from the caller). Local variables also live in that function workspace. When the function finishes, that workspace is cleared (unless variables are returned).

For large arrays/data, Matlab uses shared memory until modification (copy‐on‐write I mentioned before) so you don’t necessarily get a full copy at the call

Source: https://www.mathworks.com/help/matlab/matlab_prog/avoid-unnecessary-copies-of-data.html

### Scoping rules (visibility and lifetime of variables)
- Variables defined inside a function are local to that function and are cleared when the function finishes (unless returned). 
- Variables in the caller’s workspace are not visible inside the function. 
- Nested functions can see and use variables from their parent function’s workspace.

Here's an useful resource to determine the scope of your variables in Matlab: https://www.mathworks.com/help/matlab/matlab_prog/check-variable-scope-in-editor.html

### Are side-effects possible? Are there guard rails against side-effects?
Yes, side effects are possible. Modifying files or global variables can cause side-effects. Using 'global' or 'assignin' can alter workspace (but maybe avoid these for clean code).

Source: https://www.mathworks.com/help/matlab/matlab_prog/avoid-unnecessary-copies-of-data.html#mw_21a6b4df-b3e5-487e-8fbc-84407d9ba778
### Where are local variable values stored? 
Local variables are stored on the stack

Source: https://www.mathworks.com/help/coder/ug/stack-allocation-and-performance.html

### Other important aspects to know
- Copy-on-write: MATLAB delays copying large data when you pass it to functions until you modify it. This improves performance

## PLP 3: Selection, Loops and Conditionals
### Boolen values
MATLAB represents boolean values using the logical data type, true and false (logical 1 and 0)

https://www.mathworks.com/help/matlab/logical-operations.html
### Conditional statements
if, elseif (not elif!), else, switch, case, otherwise. They all end with 'end'

https://www.mathworks.com/help/matlab/ref/if.html?searchHighlight=elseif&s_tid=srchtitle_support_results_1_elseif

https://www.mathworks.com/help/matlab/ref/switch.html
### Delimiting blocks
Control blocks are terminated with end

### Short-circuit evaluations
MATLAB supports short-circuit logical operators && and ||. They evaluate the right-hand side only if necessary. Use & and | for element-wise logical operations (both sides always evaluated)

https://www.mathworks.com/help/matlab/ref/shortcircuitand.html

### Dangling else problem
else pairs with the nearest unmatched if (so the usual "dangling else" rule applies), using elseif avoids ambiguity and the end keywords make the structure explicit

https://www.mathworks.com/help/matlab/ref/if.html

### Switch/case statements
MATLAB tests cases until one matches, executes that block, then exits the switch (there is no fall-through and you don't use break to exit cases). otherwise is the default branch. continue is a loop control keyword (used inside loops) and does not make switch evaluate all cases

https://www.mathworks.com/help/matlab/ref/switch.html



## PLP 2: Data types and Naming
### Keywords or reserved words?
Yes, same ones as C and C++. https://www.mathworks.com/help/rtw/ug/reserved-keywords.html

### Naming requirements for variables?
Must start with a letter. Can contain letters, digits, and underscores but not start with a number or symbol. Same community standards for lowercase with underscores or camelCase

### Statically or dynamically typed?
MATLAB is dynamically typed. You don’t declare variable types in advance, it's assigned at runtime

### Strongly or weakly typed?
Weakly typed

### Explicitly or implicitly typed?
Implicitly typed, you don’t declare variables explicitly (e.g. x = 5 automatically makes x a double)

### Mutable vs immutable?
Most MATLAB variables (arrays, matrices, strings, etc.) are mutable. But you can define properties that are immutable within classes. https://www.mathworks.com/help/matlab/matlab_oop/mutable-and-immutable-properties.html

### Operators for each data type?
Numeric: + - * / ^ 

Strings: concatenation with [ ] or +, comparison (==)

Boolean (logical): & | ~ 

Dictionaries: dictionary, containers.Map

https://www.mathworks.com/help/matlab/matlab_prog/matlab-operators-and-special-characters.html

### Mixed type operations?
Yes, some are allowed.

e.g. x = "5" + 6 prints "56" (to actually add numerically, use str2double("5") + 6)

### Binding of identifiers and operators?
Variables are bound at runtime when assigned.

### Limitations
MATLAB defaults to double precision floats unless specified.

Regular arrays must store the same type, but cell arrays can hold mixed types.

Must explicitly convert incompatible types (ex. string to double using str2double). https://www.mathworks.com/help/stateflow/ref/str2double.html


### Built-in complex data types?
Yes, complex numbers (e.g., 3 + 4i), cell arrays (store mixed types), containers.Map (dictionary/map equivalent), etc.



## PLP 1: Language overview and setup

### What is the name of your language?
MATLAB (short for MATrix LABoratory)
### When/where was it created, and by whom? Was it written to address a particular problem or need?
It began in the late 1970s and it was created by Cleve Moler to give students easy access to numerical linear-algebra libraries. It has from a simple interactive matrix calculator into a full technical computing environment maintained by MathWorks
### What types of programming is your language primarily used for (ex: web sites, video games, mobile devices, parsing, etc.)? If your language is multi-purpose, provide some examples of different projects it's been used for.
Primarily a numerical computing / engineering language used for numerical linear algebra, algorithm development, scientific computing, data analysis and visualization, control systems, robotics, and simulation (Simulink is tightly integrated)
### Where will you get information about this language when it's time to start programming in it? At the end of your assignment, provide a list of the names of books, website URLs, or any other resources that relate to your language in particular.
MathWorks provides a lot of documentation and tutorials
https://www.mathworks.com/help/matlab/index.html?s_tid=CRUX_topnav
### What did you need to do to install the language?
I installed a VM to access Simmons' server to use the campus license
### Does this language come with a recommended programming environment? What is it? If not,how did you pick the one that you'll be using?
The recommended environment is the MATLAB application
### How do you run programs in that language?
Opening a .m script or .mlx live script in the Editor and pressing Run 
### How do you write comments in your language?
Single line comments begin with a percent sign (%)
Multi-line comments use %{ to start and %} to close it