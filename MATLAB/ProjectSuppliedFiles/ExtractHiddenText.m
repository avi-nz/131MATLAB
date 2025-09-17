function outputCharacterVector = ExtractHiddenText(inputArray, n)
% ExtractHiddenText Extracts hidden text from an input array.
%
%   Syntax: 
%       outputCharacterVector = ExtractHiddenText(inputArray, n)
%
%   This function extracts hidden text embedded in the least significant
%   bits (LSBs) of an input array (typically an image or binary data). 
%   It retrieves 'n' characters from the hidden data.
%
%   Inputs:
%       inputArray - Array containing hidden data (e.g., image pixel values)
%       n          - Number of characters to extract
%
%   Outputs:
%       outputCharacterVector - Character vector of length 'n' containing
%                               the extracted hidden text
%
%   The function relies on two helper functions:
%       - ExtractHiddenByte: Extracts the LSB array corresponding to one byte
%       - ByteArray2Char: Converts an array of bits (1 byte) into a character
%
% Author: Avishai Narsey


% Preallocate a character array of length n
outputCharacterVector = char(zeros(1, n));

% Loop through each character to extract
for i = 1:n
    % Extract the LSB array corresponding to the i-th hidden byte
    LsbArray = ExtractHiddenByte(inputArray, i);

    % Convert the extracted byte array into a character
    currentCharacter = ByteArray2Char(LsbArray);

    % Store the character in the output vector
    outputCharacterVector(i) = currentCharacter;
end

end
