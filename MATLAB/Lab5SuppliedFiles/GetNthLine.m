function desiredLine = GetNthLine(filename, n)
% GetNthLine - Retrieve the N-th line from a text file
%
% Description:
%   This function opens a text file and reads through it line by line 
%   until it reaches the N-th line. The N-th line is returned as a string.
%
% Inputs:
%   filename - (string) The path to the text file to read from
%   n        - (integer) The line number to retrieve (1-based index)
%
% Outputs:
%   desiredLine - (string) The contents of the N-th line in the file
%
% Notes:
%   - If 'n' exceeds the total number of lines in the file, the function 
%     will return "" (empty string scalar).
%   - If the file cannot be opened, the function also returns "".
%
% Author: Avishai Narsey

    % Open the file for reading (text mode, read-only)
    fid = fopen(filename, 'r');

    % If file could not be opened, return empty string scalar
    if fid == -1
        desiredLine = "";
        return;
    end

    % Initialize counter
    index = 1;
    desiredLine = "";

    % Read lines until reaching the N-th line
    while index <= n
        % Read one line at a time
        currentLine = fgetl(fid);

        if currentLine == -1
            % End-of-file reached before N-th line
            desiredLine = "";
            break;
        end

        if index == n
            % Always return as string scalar
            desiredLine = string(currentLine);
            break;
        end

        % Increment counter
        index = index + 1;
    end

    % Close the file 
    fclose(fid);

end
