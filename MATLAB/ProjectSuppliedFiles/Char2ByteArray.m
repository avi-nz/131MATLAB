function outputArray = Char2ByteArray(character)
% Char2ByteArray Convert a single ASCII character to an 8-element binary array
%
% Syntax:
%   outputArray = Char2ByteArray(character)
%
% Input:
%   character - A single ASCII character
%
% Output:
%   outputArray - 1x8 row vector of type uint8 containing the binary
%                 representation of the ASCII value of the input character
%
% Notes:
%   - Converts decimal ASCII value to binary manually using repeated division by 2.
%   - Preallocates an 8-element uint8 array for output.
%   - Leading zeros are automatically included to make 8 bits.
%
% Author: Avishai Narsey

    % Convert ASCII character to its decimal value
    characterDecimal = double(character);
    
    % Preallocate output array of 8 zeros (uint8)
    outputArray = zeros(1, 8, 'uint8');

    % Index to fill the output array from the end
    index = 8;

    % Repeatedly divide by 2 and store remainders
    while characterDecimal > 0
        % Get least significant bit
        remainder = mod(characterDecimal, 2);

        % Store in output array
        outputArray(index) = remainder;

        % Reduce decimal
        characterDecimal = floor(characterDecimal / 2);

        % Move left in array
        index = index - 1;
    end

end