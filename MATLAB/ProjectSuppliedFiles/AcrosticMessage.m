function extractedMessage = AcrosticMessage(inputStringArray)
% AcrosticMessage Extracts a hidden message from a string array
%
% Syntax:
%   extractedMessage = AcrosticMessage(inputStringArray)
%
% Description:
%   This function extracts a hidden message from a 1D string array by taking
%   the first letter of the second word of each line. Lines with fewer than
%   two words contribute a space character ' ' to the message.
%
% Input:
%   inputStringArray - 1D string array (row or column vector) where each
%                      element is a line of text.
%
% Output:
%   extractedMessage - Row vector of characters representing the hidden
%                      message.
%
% Notes:
%   - This function calls FirstLetterSecondWord, which expects a character
%     array as input.
%   - The output is preallocated for efficiency.
%
% Author: Avishai Narsey

    % Preallocate a character array for the extracted message
    extractedMessage = char(zeros(1, length(inputStringArray)));

    % Loop through each line in the input string array
    for i = 1:length(inputStringArray)
        % extract the first letter of the second word
        extractedMessage(i) = FirstLetterSecondWord(char(inputStringArray(i)));
    end

end