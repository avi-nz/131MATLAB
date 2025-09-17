%% DecryptFile.m
% DecryptFile.m usesBlockCipherDecrypt the block cipher decrypt algrotihm
% to decrypt a file containing an encrypted message. It will find the key
% from a specified word number, line number and file location.
%
% Note: For this script to work, it requires: the completed GetNthLine,
% BlockCipherDecrypt, and WriteDecryptedMessage functions; the
% debugged DecryptStringArray; and any other helper functions.
%
% For example, consider decrypting the mystery.txt file with
% line 670 from bee-movie.txt.
%
% Author: Michael Zhang and Peter Bier
clc
clear

key_file = input("Key text filename: ", "s");
line_num = input("Line number of the key: ");

% Get the nth line from the key_file.
key_string = GetNthLine(key_file, line_num); 
key = char(key_string); % need a character vector key, not a string


% Read in the encrypted text.
cipher_file = input("Encrypted text filename: ", "s");
cipher_lines = readlines(cipher_file);

% Decrypt the encrypted text.
plain_lines = DecryptStringArray(cipher_lines, key); 

% Write out the encrypted and decrypted text to a file.
WriteDecryptedFile(cipher_file + "_decrypted.txt", ...
                                            cipher_lines, plain_lines); 
