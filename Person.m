classdef Person
    properties
        Name  
        Age    
    end

    methods
        % constructor
        function obj = Person(name, age)
            obj.Name = name;
            obj.Age = age;
        end

        function greet(obj)
            fprintf('Hello! My name is %s and I am %d years old.\n', ...
                    char(obj.Name), obj.Age);
        end

        function obj = birthday(obj)
            obj.Age = obj.Age + 1;
        end

        function disp(obj)
            fprintf('Person: Name="%s", Age=%d\n', char(obj.Name), obj.Age);
        end
    end
end
