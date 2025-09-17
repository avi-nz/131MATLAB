function character = FirstLetterSecondWord(characterVector)
% FirstLetterSecondWord Extracts the first letter of the second word in a character vector
%
% Syntax:
%   character = FirstLetterSecondWord(characterVector)
%
% Input:
%   characterVector - A 1D character array (row vector) containing one or more words.
%                     Words are assumed to be separated by exactly one space, with no
%                     leading or trailing spaces.
%
% Output:
%   character       - A single character representing the first letter of the second word.
%                     If the input contains fewer than two words, returns a space character ' '.
%
% Author: Avishai Narsey

    % Default output if second word does not exist
    character = ' '; 
    
    % Return immediately if input is empty
    if isempty(characterVector)
        return
    end

    % Find the index of the first space character
    spaceIndex = find(characterVector == ' ', 1);

    % If no space is found, there is no second word
    if isempty(spaceIndex)
        return
    end
    
    % Extract the first letter of the second word
    character = characterVector(spaceIndex + 1);

end