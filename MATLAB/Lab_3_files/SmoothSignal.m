function EndArray = SmoothSignal(StartArray, NumberOfPasses)
% SMOOTHSIGNAL Smooths a signal using n passes of three-point smoothing.
%
%   This function applies the SmoothSignalPass function multiple times
%   to progressively smooth a 1D numeric array.
%
%   Inputs:
%       StartArray - 1D numeric array representing the original signal.
%       NumberOfPasses - Non-negative integer indicating how many times
%                        the signal should be smoothed.
%
%   Output:
%       EndArray - 1D numeric array after n smoothing passes.
%
%   Author: Avishai Narsey

% Validate input (checks if a number, if less than zero or if a decimal)
if ~isscalar(NumberOfPasses) || NumberOfPasses < 0 || floor(NumberOfPasses) ~= NumberOfPasses
    error('NumberOfPasses must be a non-negative integer.');
end

EndArray = StartArray;
n = 0;
while n < NumberOfPasses
    EndArray = SmoothSignalPass(EndArray);
    n = n + 1; % increment the value of n
end

end