function EndArray = SmoothSignalPass(StartArray)
% SMOOTHSIGNALPASS Performs one pass of three-point smoothing on a signal.
% 
%   Given a 1D input array representing a signal, this function returns a
%   smoothed version of the signal using a three-point weighted average.
%   The first and last elements are left unchanged.
%
%   Input:
%       StartArray - 1D array of numeric values (the original signal)
%
%   Output:
%       EndArray - 1D array of same size, smoothed version of StartArray
%
%   Author: Avishai Narsey

% create an empty array for the end result
EndArray = zeros(1, length(StartArray)); 

% Keep the first and last elements the same
EndArray(1) = StartArray(1);
EndArray(end) = StartArray(end);

for index = 2:length(StartArray) - 1 % start at index 2 and go to the second to last element
    % Extract a 3-element range centered on the current index
    range = [StartArray(index - 1), StartArray(index), StartArray(index + 1)];
    % Apply weighted smoothing using the helper function ThreePointSmooth
    EndArray(index) = ThreePointSmooth(range);
end


end