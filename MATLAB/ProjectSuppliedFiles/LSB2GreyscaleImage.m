function outputArray = LSB2GreyscaleImage(inputArray)
%LSB2GREYSCALEIMAGE Converts a 3D array of LSBs into a greyscale image
%
%   outputArray = LSB2GreyscaleImage(inputArray) takes a 3D uint8 array
%   of size (H x W x 3) containing the least significant bits (0 or 1) 
%   extracted from an RGB image and converts it into a 2D greyscale image.
%
%   Inputs:
%       inputArray - H x W x 3 uint8 array, each element is 0 or 1
%                    representing the LSB of the corresponding RGB channel
%
%   Outputs:
%       outputArray - H x W uint8 array representing the greyscale image
%                     with 8 possible shades of grey (16, 48, ..., 240)
%
%   Method:
%       - Treat the 3 LSBs as a 3-bit binary number: 
%         bit1 = red LSB (leftmost), bit2 = green LSB (middle), bit3 = blue LSB (rightmost)
%       - Convert binary to decimal (0-7)
%       - Map decimal value to greyscale using g = 16 + 32*v
%
% Author: Avishai Narsey

% Get the hight and width of the input 3D array
[H, W, ~] = size(inputArray);

% Preallocate output array for speed
outputArray = zeros(H, W, 'uint8'); 


for i = 1:H
    for j = 1:W
        % Extract LSBs for the current pixel
        red   = inputArray(i,j,1);   % Leftmost bit
        green = inputArray(i,j,2);   % Middle bit
        blue  = inputArray(i,j,3);   % Rightmost bit

        % Convert 3-bit binary to decimal (0-7)
        v = (red * 2^2) + (green * 2^1) + (blue);

        % Map decimal value to greyscale shade 
        g = 16 + (32 * v);

        % Assign greyscale value to output array
        outputArray(i,j) = g;
    end
end
end