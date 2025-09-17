%% TestSystemEnergyCalc.m
% TestSystemEnergyCalc tests the SystemEnergyCalc function and optionally
% produces plots to see all the energies for varying x values.
%
% Author: Michael Zhang
clear();
close("all");
clc();

%% Test 1
delta = 0.7;
theta = 45;
x = 10;
[T, Vg, Udash] = SystemEnergyCalc(delta, theta, x);
disp("Obtained T: " + T + ", Obtained Vg: " + Vg + ", Obtained Udash: " + Udash)
disp("Expected T: 146.4986, Expected Vg: 67.2862, Expected Udash: 31.2152")

% Uncomment to visualise the different energies for different x values, as
% well as the total energy of the system.
% PlotEnergies(delta, theta)

%% Test 2
delta = 0.6;
theta = 30;
x = 10;
[T, Vg, Udash] = SystemEnergyCalc(delta, theta, x);
disp("Obtained T: " + T + ", Obtained Vg: " + Vg + ", Obtained Udash: " + Udash)
disp("Expected T: 94.6813, Expected Vg: 47.088, Expected Udash: 38.2307")

% Uncomment to visualise the different energies for different x values, as
% well as the total energy of the system.
% PlotEnergies(delta, theta)

%% Test 3
delta = 0.9;
theta = 90;
x = 50;
[T, Vg, Udash] = SystemEnergyCalc(delta, theta, x);
disp("Obtained T: " + T + ", Obtained Vg: " + Vg + ", Obtained Udash: " + Udash)
disp("Expected T: 0, Expected Vg: 0, Expected Udash: 0")

% Uncomment to visualise the different energies for different x values, as
% well as the total energy of the system.
% PlotEnergies(delta, theta)

%% Test 4
% Create more tests for different scenarios to make sure that the function
% fully works.
