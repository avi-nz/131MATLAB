function extendedKey = CycleCharacters(shortKey, n)
% CycleCharacters - Extends a short key string by cycling through its characters
%
% Description:
%   This function generates a longer key string of length n by repeatedly
%   cycling through the characters of the input string `shortKey`.
%   It is often used in simple cryptographic algorithms such as the
%   Vigenère cipher, where the key must match the message length.
%
% Inputs:
%   shortKey - A string (or character array) representing the short key
%   n        - An integer specifying the desired length of the extended key
%
% Outputs:
%   extendedKey - A string of length n, created by repeating characters
%                 from `shortKey` in a cyclic manner
%
% Author: Avishai Narsey

extendedKey = '';  % start with empty row vector of strings

% Loop through 1 to n to build the extended key
for i = 1:n
    % Compute index in shortKey (cycle back when reaching the end)
    j = mod(i-1, length(shortKey)) + 1;
    % Append the corresponding character from shortKey
    extendedKey(end + 1) = shortKey(j);
end
end