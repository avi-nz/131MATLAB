% This script caluclate the current within a ciruit
% Auther: Avishai Narsey

R1 = input("Enter a value for R1: "); % allow the user to input R1
R2 = input("Enter a value for R2: "); % allow the user to input R2
R3 = input("Enter a value for R3: "); % allow the user to input R3
V = input("Enter a value for V: "); % allow the user to input V

% calc the value of first branch
branch_one = ResistanceParallel(R1, R2);
% calc the value of second branch
branch_two = R3;
% calc the value of third branch
branch_three = ResistanceParallel(R2, R3);

% addding all the branches in series
RTotal = branch_one + branch_two + branch_three;

I = V/RTotal; % calculate the current using Ohm's law

% Display the total resistance
disp("The total resistance RTotal in Ohms is: " + RTotal)
% Display the total Current
disp("The total current I in Amperes is: " + I)