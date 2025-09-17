function hiddenMessage = HideText(integerArray, characterVector)
% HideText Hides a text message in the LSB of elements of a 1D integer array
%
% Syntax:
%   hiddenMessage = HideText(integerArray, characterVector)
%
% Inputs:
%   integerArray     - 1D array (row or column vector) of integers (double or uint8)
%   characterVector  - Character vector containing the message to hide
%
% Outputs:
%   hiddenMessage    - 1D array of same size and type as integerArray, with the
%                      hidden message stored in the least significant bits (LSB)
%
% Description:
%   This function hides a text message in the least significant bit of each element
%   of a 1D array. Each character is converted to its 8-bit binary representation,
%   and the bits are sequentially stored in the LSBs of the array. 
%   - To hide a '1', the element is made odd.
%   - To hide a '0', the element is made even.
%
% Notes:
%   - This function uses Char2ByteArray as a helper function in order to 
%     single ASCII character to an 8-element binary array
%
% Author: Avishai Narsey

    % Initialize output array with the same values as input
    hiddenMessage = integerArray; 

    % Counter for the position in integerArray
    bitIndex = 1;

    % Loop through each character in the message
    for i = 1:length(characterVector)

        % Convert character to an 8-bit binary array
        bits = Char2ByteArray(characterVector(i));

        % Loop through each bit
        for j = 1:8
            if bits(j) == 1
                % Make element odd if bit is 1
                if mod(hiddenMessage(bitIndex), 2) == 0
                    hiddenMessage(bitIndex) = hiddenMessage(bitIndex) + 1;
                end
            else
                % Make element even if bit is 0
                if mod(hiddenMessage(bitIndex), 2) == 1
                    hiddenMessage(bitIndex) = hiddenMessage(bitIndex) - 1;
                end
            end
            
        % Move to next element
        bitIndex = bitIndex + 1;
        end
    end

end