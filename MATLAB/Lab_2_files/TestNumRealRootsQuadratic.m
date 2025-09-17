%% TestNumRealRootsQuadratic.m
% TestNumRealRootsQuadratic.m tests the function NumRealRootsQuadratic 
% and displays both the function output and the expected values.
% Each test case checks the output and displays 'pass' or 'fail'.
%
% Author: Avishai Narsey


%% Test 1 - Two real roots (discriminant > 0)
expected1 = 2;
n1 = NumRealRootsQuadratic(1, -3, 2); % Discriminant = 1
disp("NumRealRootsQuadratic returned: " + n1);
disp("Expected value: " + expected1);
if n1 == expected1
    disp("Result: pass");
else
    disp("Result: fail");
end


%% Test 2 - One real root (discriminant == 0)
expected2 = 1;
n2 = NumRealRootsQuadratic(1, 2, 1); % Discriminant = 0
disp("NumRealRootsQuadratic returned: " + n2);
disp("Expected value: " + expected2);
if n2 == expected2
    disp("Result: pass");
else
    disp("Result: fail");
end


%% Test 3 - No real roots (discriminant < 0)
expected3 = 0;
n3 = NumRealRootsQuadratic(1, 0, 1); % Discriminant = -4
disp("NumRealRootsQuadratic returned: " + n3);
disp("Expected value: " + expected3);
if n3 == expected3
    disp("Result: pass");
else
    disp("Result: fail");
end
disp(" ");

%% Test 4 - Edge case: discriminant slightly less than 0
expected4 = 0;
n4 = NumRealRootsQuadratic(1, 0.632, 0.1); % Discriminant ≈ -0.1
disp("NumRealRootsQuadratic returned: " + n4);
disp("Expected value: " + expected4);
if n4 == expected4
    disp("Result: pass");
else
    disp("Result: fail");
end


%% Test 5 - Edge case: discriminant exactly 0
expected5 = 1;
n5 = NumRealRootsQuadratic(1, 0, 0); % Discriminant = 0
disp("NumRealRootsQuadratic returned: " + n5);
disp("Expected value: " + expected5);
if n5 == expected5
    disp("Result: pass");
else
    disp("Result: fail");
end


%% Test 6 - Edge case: discriminant slightly greater than 0
expected6 = 2;
n6 = NumRealRootsQuadratic(1, 0.632, -0.1); % Discriminant ≈ +0.1
disp("NumRealRootsQuadratic returned: " + n6);
disp("Expected value: " + expected6);
if n6 == expected6
    disp("Result: pass");
else
    disp("Result: fail");
end


%% Test 7 - Larger values with two real roots
expected7 = 2;
n7 = NumRealRootsQuadratic(2, 5, -3); % Discriminant = 49
disp("NumRealRootsQuadratic returned: " + n7);
disp("Expected value: " + expected7);
if n7 == expected7
    disp("Result: pass");
else
    disp("Result: fail");
end


%% Test 8 - Another test for one real root
expected8 = 1;
n8 = NumRealRootsQuadratic(1, 4, 4); % Discriminant = 0
disp("NumRealRootsQuadratic returned: " + n8);
disp("Expected value: " + expected8);
if n8 == expected8
    disp("Result: pass");
else
    disp("Result: fail");
end


%% Test 9 - Another test for no real roots
expected9 = 0;
n9 = NumRealRootsQuadratic(5, 2, 1); % Discriminant = -16
disp("NumRealRootsQuadratic returned: " + n9);
disp("Expected value: " + expected9);
if n9 == expected9
    disp("Result: pass");
else
    disp("Result: fail");
end
