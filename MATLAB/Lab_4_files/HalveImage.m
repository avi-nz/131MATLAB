function new_image = HalveImage(InputImage)
% HalveImage - Downsamples a square 2D grayscale image by a factor of two.
%
% Syntax:  
%   OutputImage = HalveImage(InputImage)
%
% Inputs:
%   InputImage  - A 2m-by-2m uint8 grayscale image (square, even dimensions)
%
% Outputs:
%   OutputImage - An m-by-m uint8 grayscale image, downscaled by averaging
%                 each 2x2 block of pixels in the input image
%
% Description:
%   This function reduces the size of the input image by half in both
%   dimensions by replacing every non-overlapping 2x2 pixel block with
%   a single pixel whose intensity is the average of the block's pixels.
%
% Author: Avishai Narsey

    % Get rows of image (as rows = cols only rows are needed)
    [rows, ~, ~] = size(InputImage);
    m = rows / 2;  % Since input is 2m-by-2m
    
    % Preallocate the output image
    new_image = zeros(m, m, 'uint8');
    
    % Loop over the image in 2x2 blocks
    for i = 1:m
        for j = 1:m
            % Extract the 2x2 block
            block = InputImage(2*i-1:2*i, 2*j-1:2*j);
            
            % Compute the average intensity of the block
            avg_val = mean(block(:));
            
            % Assign the average to the output pixel (cast to uint8)
            new_image(i,j) = uint8(avg_val);
        end
    end
end


