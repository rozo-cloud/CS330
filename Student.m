classdef Student < Person
    % Student inherits from Person
    properties
        Major
        GPA
    end

    methods
        function obj = Student(name, age, major, gpa)
            obj = obj@Person(name, age); 

            obj.Major = major;
            obj.GPA = gpa;
        end

        function study(obj, hours)
            fprintf('%s studies for %g hour(s).\n', obj.Name, hours);
        end

        function disp(obj)
            fprintf('Student: Name="%s", Age=%d, Major="%s", GPA=%.2f\n', ...
                obj.Name, obj.Age, obj.Major, obj.GPA);
        end
    end
end