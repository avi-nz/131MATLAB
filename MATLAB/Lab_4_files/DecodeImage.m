function binaryImage = DecodeImage(rgbImage)
% DecodeImage decodes a hidden binary image from an RGB image using steganography.
%
% Input:
%   rgbImage - An m-by-n-by-3 uint8 RGB image containing a hidden black & white message
%
% Output:
%   binaryImage - An m-by-n uint8 binary image (0 or 255) where each pixel corresponds
%                 to whether the RGB pixel sum is even (255) or odd (0).
%
% Description:
%   This function checks each pixel in the RGB image using IsPixelSumEven. If the sum
%   of RGB values is even, the pixel in the binary image is set to 255 (white); otherwise,
%   it is set to 0 (black).

    % Get image size
    [rows, cols, ~] = size(rgbImage);

    % Preallocate output binary image
    binaryImage = zeros(rows, cols, 'uint8');

    % Loop through each pixel
    for i = 1:rows
        for j = 1:cols
            % Extract the 1x1x3 pixel
            pixel = rgbImage(i, j, :);

            % Use IsPixelSumEven to decide output
            if IsPixelSumEven(pixel)
                binaryImage(i, j) = 255;  % White for even sum
            else
                binaryImage(i, j) = 0;    % Black for odd sum
            end
        end
    end
end

