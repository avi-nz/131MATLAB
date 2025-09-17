%% IsMissionSuccessful Test Suite
% Author: Avishai Narsey

% Define test cases
testInputs = [0, 0.9251, 0.9999, 1, 1.0001, 72.5315, 99.9, 100];
expectedResults = [false, false, false, false, true, true, true, true];

% Run tests
fprintf("Running IsMissionSuccessful tests...\n\n");

for i = 1:length(testInputs)
    inputVal = testInputs(i);
    expected = expectedResults(i);
    result = IsMissionSuccessful(inputVal);

    % Display result
    fprintf("Test %d:\n", i);
    fprintf("Input: %.4f\n", inputVal);
    fprintf("Expected Result: %s\n", string(expected));
    fprintf("Actual Result:   %s\n", string(result));

    % Check pass/fail
    if result == expected
        fprintf("✅ Test passed\n\n");
    else
        fprintf("❌ Test failed\n\n");
    end
end
