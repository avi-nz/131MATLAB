function outputArray = ExtractHiddenByte(inputArray,position)
% ExtractHiddenByte - Extracts a hidden byte from an array based on LSBs
%
% Syntax: outputArray = ExtractHiddenByte(inputArray, position)
%
% Inputs:
%    inputArray - A vector of integers (e.g., pixel values or data bytes)
%    position   - The byte position to extract (1-based index)
%
% Outputs:
%    outputArray - A row vector of 8 bits (0s and 1s) representing the hidden byte
%
% Description:
%    This function extracts a hidden byte from the input array by looking at the
%    least significant bit (LSB) of each element. The 'position' input determines
%    which byte (group of 8 elements) to process.
%
% Author: Avishai Narsey


% Number of bits in a byte
byteSize = 8; 

% Calculate start and end indices of the byte to extract
startIndex = (position-1) * byteSize + 1;
endIndex = position * byteSize;

% Extract the portion of the input array corresponding to the byte
processedArray = inputArray(startIndex:endIndex);

% initialise row vector of 8 values of zero
outputArray = zeros(1, byteSize);

% Loop through each element and extract the LSB
for i = 1:length(processedArray)
    if mod(processedArray(i), 2) == 0
        % If element is even, LSB is 0
        outputArray(i) = 0;
    else
        % If element is odd, LSB is 1
        outputArray(i) = 1;
    end
end

% convert to type uint8
outputArray = uint8(outputArray);

% Ensure output is a row vector
outputArray = reshape(outputArray, 1, byteSize);

end