function outputFile = WriteDecryptedFile(outputFilename, encryptedMessages, decryptedMessages)
%WRITEDECRYPTEDFILE Writes encrypted and decrypted messages to a text file.
%   outputFile = WriteDecryptedFile(outputFilename, encryptedMessages, decryptedMessages)
%
%   This function creates a text file where each line of the encrypted 
%   message is followed by its corresponding decrypted message, separated 
%   by a blank line. The last decrypted message is not followed by a blank line.
%
%   INPUTS:
%       outputFilename     - Name of the output text file (string/char).
%       encryptedMessages  - n-by-1 string array of encrypted messages.
%       decryptedMessages  - n-by-1 string array of decrypted messages.
%
%   OUTPUT:
%       outputFile         - The filename of the written output file.
%                            Returns '' if the file failed to open.
%
% Author: Avishai

% opening the file
fileID = fopen(outputFilename, "w");

% Check if file opened successfully
if fileID == -1
    fprintf('%s failed to open!\n', outputFilename);
    outputFile = ''; % return empty if failed
    return;
end

% get the length of the encrypted messages array
n = length(encryptedMessages);

for i = 1:n
    % Use {} to extract text from string array
    fprintf(fileID, '%s\n', encryptedMessages{i});
    fprintf(fileID, '%s', decryptedMessages{i});
    
    % Add blank line between pairs except the last one
    if i < n
        fprintf(fileID, '\n\n');
    end
end

% Close the file
fclose(fileID);

% Return the filename as output (optional, but matches function signature)
outputFile = outputFilename;
end

