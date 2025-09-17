function outputArray = ExtractImageLSB(inputArray)
% ExtractImageLSB Extracts the least significant bit (LSB) of an image.
%
%   outputArray = ExtractImageLSB(inputArray) takes an input image array
%   and extracts the least significant bit (LSB) 
%   from each pixel value. The result is a binary image of the same size 
%   as the input, where pixel values are either 0 or 1.
%
%   INPUT:
%       inputArray  - An MxN grayscale image or MxNx3 color image 
%                     (uint8)
%
%   OUTPUT:
%       outputArray - An MxN or MxNx3 binary image containing only the LSBs.
%
%
% Author: Avishai Narsey

% Initialize output array with same size as input
outputArray = zeros(size(inputArray), 'uint8');

% Loop over each channel
for k = 1:size(inputArray, 3)
    % Extract one layer (channel)
    layer = inputArray(:,:,k);

    % Extract least significant bit using modulo operation
    outputArray(:,:,k) = mod(layer,2);
end

end