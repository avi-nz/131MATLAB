%% TestMetricToImperial.m
% TestMetricToImperial.m tests the function MetricToImperial and displays
% both the function output and displays the expected values.
%
% Author: Michael Zhang
clear();
clc();

%% Test 1
[feet1, inches1] = MetricToImperial(2);
disp("MetricToImperial returned: " + feet1 + "ft and " + inches1 + "in");
disp("Expected value (m): 6ft and 6.7402in");

%% Test 2
[feet2, inches2] = MetricToImperial(0.7874);
disp("MetricToImperial returned: " + feet2 + "ft and " + inches2 + "in");
disp("Expected value (m): ...ft and ...in");

%% Test 3
[feet3, inches3] = MetricToImperial(0.0254);
disp("MetricToImperial returned: " + feet3 + "ft and " + inches3 + "in");
disp("Expected value (m): ...ft and ...in");

%% Test 4
% We highly recommended that you create more tests below and thoroughly
% test the function to make sure it is working correctly.
