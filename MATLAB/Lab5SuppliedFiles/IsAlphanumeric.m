function IsAlphaNumeric = IsAlphanumeric(input)
% ISALPHANUMERIC Checks if a single character is alphanumeric (0–9 or a–z).
% 
%   takes a single character 'input' 
%   and returns true if it is alphanumeric (a letter or digit), and false otherwise.
%   The function is case-insensitive, meaning 'A' and 'a' are both recognized as letters.
%
% Author: Avishai Narsey

% Default output is false (assume not alphanumeric)
IsAlphaNumeric = false;

% Convert input character to lowercase and get its ASCII numeric value
value = double(lower(input));

% Check if the ASCII value corresponds to '0'–'9'
if value >= 48 && value <= 57
    IsAlphaNumeric = true;

% Check if the ASCII value corresponds to 'a'–'z'
elseif value >= 97 && value <= 122
    IsAlphaNumeric = true;
end

end