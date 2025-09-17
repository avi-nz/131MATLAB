%% Test Script: SmoothSignalPass

% Helper to compare floats with tolerance
function result = isClose(actual, expected, tol)
    if nargin < 3
        tol = 1e-10;
    end
    result = all(abs(actual - expected) < tol);
end

fprintf('--- Running SmoothSignalPass Tests ---\n\n');

%% Test 1: Example from brief
input1 = [4 1 12 3 8];
expected1 = [4 4.5 7 6.5 8];
actual1 = SmoothSignalPass(input1);
assert(isClose(actual1, expected1), 'Test 1 failed: Example from brief');
disp('✅ Test 1 passed: Basic smoothing works');

%% Test 2: Very short signal (length 2) – nothing to smooth
input2 = [5 10];
expected2 = [5 10]; % No smoothing done
actual2 = SmoothSignalPass(input2);
assert(isClose(actual2, expected2), 'Test 2 failed: Short signal');
disp('✅ Test 2 passed: Short signal (length 2)');

%% Test 3: Very short signal (length 1)
input3 = [7];
expected3 = [7];
actual3 = SmoothSignalPass(input3);
assert(isClose(actual3, expected3), 'Test 3 failed: Single value signal');
disp('✅ Test 3 passed: Single value signal');

%% Test 4: All same values
input4 = [3 3 3 3 3];
expected4 = input4; % Smoothing won't change it
actual4 = SmoothSignalPass(input4);
assert(isClose(actual4, expected4), 'Test 4 failed: All constant values');
disp('✅ Test 4 passed: All same values');

%% Test 5: Increasing values
input5 = [1 2 3 4 5];
% Middle values:
% idx 2: (1 + 2*2 + 3)/4 = 8/4 = 2
% idx 3: (2 + 2*3 + 4)/4 = 12/4 = 3
% idx 4: (3 + 2*4 + 5)/4 = 16/4 = 4
expected5 = [1 2 3 4 5];
actual5 = SmoothSignalPass(input5);
assert(isClose(actual5, expected5), 'Test 5 failed: Increasing values');
disp('✅ Test 5 passed: Increasing values');

%% Test 6: Noisy signal
input6 = [10 20 5 15 30 5 10];
% Just check it runs and preserves first and last
actual6 = SmoothSignalPass(input6);
assert(actual6(1) == input6(1) && actual6(end) == input6(end), ...
    'Test 6 failed: Noisy signal edges');
disp('✅ Test 6 passed: Noisy signal with preserved edges');


