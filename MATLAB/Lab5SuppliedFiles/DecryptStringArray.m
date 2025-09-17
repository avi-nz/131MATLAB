function plainLines = DecryptStringArray(cipherlines, key)
% DecryptStringArray decrypts all lines contained within the input string
% array with the supplied key and BlockCipherDecrypt function.
% 
% Inputs: 
%   cipherLines: A n-by-1 string array of encrypted text.
%   key: A character vector of the decryption key.
% Output:
%   plainLines: A n-by-1 string array of the decrypted text.
%
% Author: Michael Zhang

for i = 1:length(cipherlines)
    plainLines(i,1) = string(BlockCipherDecrypt(char(cipherlines(i)), key));
end

end