# PLP Assignement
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