% TestSmoothSignal.m
% Robust test suite for the SmoothSignal function


% Helper function for comparing arrays with rounding
areEqual = @(a, b) isequal(round(a, 6), round(b, 6));

%% Test 1: One pass on known signal
input1 = [4 1 12 3 8];
expected1 = [4 4.5 7 6.5 8];
result1 = SmoothSignal(input1, 1);
disp("Test 1: One Pass");
disp("Passed? " + areEqual(result1, expected1));

%% Test 2: Two passes on known signal
expected2 = [4 5 6.25 7 8];
result2 = SmoothSignal(input1, 2);
disp("Test 2: Two Passes");
disp("Passed? " + areEqual(result2, expected2));

%% Test 3: Three passes on known signal
expected3 = [4 5.3125 6.3125 7.0625 8];
result3 = SmoothSignal(input1, 3);
disp("Test 3: Three Passes");
disp("Passed? " + areEqual(result3, expected3));

%% Test 4: Zero passes (should return original array)
input4 = [10 20 30 40];
expected4 = input4;
result4 = SmoothSignal(input4, 0);
disp("Test 4: Zero Passes");
disp("Passed? " + isequal(result4, expected4));

%% Test 5: All equal elements (should remain unchanged after smoothing)
input5 = [5 5 5 5 5];
expected5 = input5; % All smoothing results in 5
result5 = SmoothSignal(input5, 10);
disp("Test 5: All Equal Elements");
disp("Passed? " + areEqual(result5, expected5));

%% Test 6: Single element (edge case)
input6 = [42];
expected6 = [42]; % Can't smooth a single element
result6 = SmoothSignal(input6, 5);
disp("Test 6: Single Element");
disp("Passed? " + isequal(result6, expected6));

%% Test 7: Two elements (edge case)
input7 = [3 9];
expected7 = [3 9]; % Can't smooth with only 2 elements
result7 = SmoothSignal(input7, 3);
disp("Test 7: Two Elements");
disp("Passed? " + isequal(result7, expected7));

%% Test 8: Negative pass count (should error)
try
    SmoothSignal([1 2 3], -1);
    disp("Test 8: Negative Passes - ❌ Failed (no error thrown)");
catch
    disp("Test 8: Negative Passes - ✅ Passed (error thrown)");
end

%% Test 9: Non-integer pass count (should error)
try
    SmoothSignal([1 2 3 4], 2.5);
    disp("Test 9: Non-integer Passes - ❌ Failed (no error thrown)");
catch
    disp("Test 9: Non-integer Passes - ✅ Passed (error thrown)");
end

%% Test 10: Empty array (should return empty)
input10 = [];
expected10 = [];
result10 = SmoothSignal(input10, 5);
disp("Test 10: Empty Array");
disp("Passed? " + isequal(result10, expected10));

disp("==== Testing Complete ====");
