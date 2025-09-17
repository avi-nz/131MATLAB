function plaintext = BlockCipherDecrypt(ciphertext, key)
% BlockCipherDecrypt - Decrypts a ciphertext using a simple block cipher scheme
%
% Description:
%   This function decrypts a given ciphertext by subtracting the key values
%   and then mapping the result back to printable ASCII characters.
%   The algorithm assumes that the ciphertext was encrypted using a
%   corresponding "BlockCipherEncrypt" function with the same key.
%
% Inputs:
%   key        - A string (or numeric array) used as the decryption key
%   ciphertext - A string representing the encrypted text
%
% Outputs:
%   plaintext  - The decrypted text as a character array
%
% Author: Avishai Narsey

% start with empty row vector of strings
sizeMatchKey = '';

% Loop through 1 to n to build the extended key that matchs the length of
% the cipher
for i = 1:length(ciphertext)
    % Compute index in shortKey (cycle back when reaching the end)
    j = mod(i-1, length(key)) + 1;
    % Append the corresponding character from shortKey
    sizeMatchKey(end + 1) = key(j);
end

% Convert characters to numeric values and subtract the key values
subtractKeyCipher = double(ciphertext) - double(sizeMatchKey);

 % Apply modulo 95 to keep results within printable ASCII range (32–126)
formatText = mod(subtractKeyCipher, 95) + 32;

% Convert numeric values back to characters to get the plaintext
plaintext = char(formatText);

end
