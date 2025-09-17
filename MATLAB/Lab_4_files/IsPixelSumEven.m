function isPixelEven = IsPixelSumEven(image)
% IsPixelSumEven checks if the sum of RGB pixel intensities is even.
%
% Input:
%   image - A 1x3 or 1x1x3 uint8 RGB pixel array representing a single pixel.
%
% Output:
%   isPixelEven - Logical true if the sum of the pixel's red, green, and blue
%                 intensity values is even; false otherwise.
%
% Description:
%   This function converts the input pixel to double precision, sums the
%   red, green, and blue values, and determines if the sum is even by
%   using the modulo operation. The result is a logical indicating evenness.
%
% Author: Avishai Narsey

    % Convert the input pixel from uint8 to double 
    imageDouble = double(image);

    % Sum all the values in the pixel
    totalSum = sum(imageDouble);

    % Check if the total sum is even using the modulo operator
    if mod(totalSum, 2) == 0
        isPixelEven = true;   % If remainder is 0, sum is even
    else
        isPixelEven = false;  % Otherwise, sum is odd
    end
end
