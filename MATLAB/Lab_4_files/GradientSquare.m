function image = GradientSquare(n)
% GradientSquare generates an n-by-n grayscale image with a diagonal gradient.
%
%   Input:
%       n - Size of the square image (positive integer).
%
%   Output:
%       image - An n-by-n uint8 grayscale image with pixel values from 0 to 255.
%
%   This function creates a diagonal gradient image where the top-left pixel
%   is black (0) and the bottom-right pixel is white (255), with shades of
%   gray in between.
%
%   Author: Avishai Narsey

    % Initialize an n-by-n array of zeros as double
    image = zeros(n, n);
    
    % Fill in the pixel values
    for i = 1:n
        for j = 1:n
            image(i,j) = i + j - 2;  % Calculate the pixel value
        end
    end
    
    % Convert the array to uint8 before returning
    image = uint8(image);
end