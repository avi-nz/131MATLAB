%% TestCubicPolynomial.m
% TestCubicPolynomial.m tests the function CubicPolynomial and displays
% both the function output and expected values.
%
% Author: Michael Zhang
clear();
clc();

%% Test 1
CubicPolynomialValue1 = CubicPolynomial(1);
disp("CubicPolynomial(1) returned: " + CubicPolynomialValue1);
disp("Expected value: 2.4048");

%% Test 2
CubicPolynomialValue2 = CubicPolynomial(0);
disp("CubicPolynomial(0) returned: " + CubicPolynomialValue2);
disp("Expected value: 1.1667");

%% Test 3
CubicPolynomialValue3 = CubicPolynomial(-1);
disp("CubicPolynomial(-1) returned: " + CubicPolynomialValue3);
disp("Expected value: 5.2619");

%% Test 4
% We highly recommended that you create more tests below and thoroughly
% test the function to make sure it is working correctly.
