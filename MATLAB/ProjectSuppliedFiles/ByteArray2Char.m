function outputCharacter = ByteArray2Char(inputArray)
% ByteArray2Char Converts a binary array (byte) to its corresponding character.
%
%   outputCharacter = ByteArray2Char(inputArray) takes a row or column vector
%   'inputArray' consisting of 0s and 1s representing a binary number. The
%   function computes the decimal value of this binary number and returns the
%   corresponding ASCII character.
%
% Input:
%   inputArray - Array of 0s and 1s representing a binary number
%
% Output:
%   outputCharacter - Character corresponding to the decimal value of the binary input
%
% Author: Avishai Narsey

% Initialize total decimal value
totalValue = 0;

for i = 1:length(inputArray)
    % If the current bit is 1, add its corresponding power of 2 to totalValue
    if inputArray(i) == 1
        % Add the value of this bit
        totalValue = totalValue + 2^(length(inputArray)-i);
    end
end

% Convert the total decimal value to its corresponding character
outputCharacter = char(totalValue);

end