%% Extended Test Suite for NumberOfSuccessfulMissions

tests = {
    % Format: {input array, expected output, description}
    {[4.4 3.3 2.2 0.4 1.1 5.5], 3, 'Fail at 0.4 (4th element)'},
    {[12.3 45.2 17.8 91.2], 4, 'All succeed'},
    {[0.5 50 60], 0, 'Fail immediately (0.5)'},
    {[], 0, 'Empty input array'},
    {[1 1 1 1], 0, 'All fail (all equal 1)'},
    {[1.1 2 3 0.9 5], 3, 'Fail at 4th element (0.9)'},
    
    % New edge cases:
    {[1 1 1], 0, 'All exactly 1 (fail)'},
    {[0 0 0], 0, 'All exactly 0 (fail)'},
    {[1.00001], 1, 'Single element just above failure threshold (success)'},
    {[0.99999], 0, 'Single element just below failure threshold (fail)'},
    {[1 2 3 4 5], 0, 'First element fail, rest success ignored'},
    {[2 3 4 0.5 6], 3, 'Fail in middle of array'},
    {[1.0001 1.0002 1.0003 1.0004], 4, 'All success just above threshold'},
    
    % Large arrays
    {ones(1,100)*2, 100, '100 successes, no failure'},  % all 2 (success)
    {[2*ones(1,99) 0.5], 99, 'Failure at last element in large array'},
};

fprintf('Running extended tests for NumberOfSuccessfulMissions...\n\n');

for i = 1:length(tests)
    inputArray = tests{i}{1};
    expected = tests{i}{2};
    description = tests{i}{3};
    
    try
        result = NumberOfSuccessfulMissions(inputArray);
        passFail = (result == expected);
    catch ME
        result = ['Error: ' ME.message];
        passFail = false;
    end
    
    fprintf('Test %d - %s\n', i, description);
    fprintf('Expected: %d, Got: %s\n', expected, mat2str(result));
    fprintf('%s\n\n', ternary(passFail, '✅ Passed', '❌ Failed'));
end


function out = ternary(cond, trueResult, falseResult)
    if cond
        out = trueResult;
    else
        out = falseResult;
    end
end
