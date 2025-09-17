function image = YellowRectangle(r, c)
%YELLOWRECTANGLE Creates an RGB image of a yellow rectangle.
%   IMAGE = YELLOWRECTANGLE(R, C) returns an R-by-C-by-3 uint8 array
%   representing a yellow rectangle. All pixels in the red and green
%   channels are set to 255, and all pixels in the blue channel are set to 0.
%
%   Inputs:
%       R - Number of rows (height) of the rectangle
%       C - Number of columns (width) of the rectangle
%
%   Output:
%       IMAGE - An R-by-C-by-3 uint8 image array representing a yellow rectangle
%
% Author: Avishai Narsey

    % Create individual channels of size r x c
    R = uint8(255 * ones(r, c));   % Red channel (255 everywhere)
    G = uint8(255 * ones(r, c));   % Green channel (255 everywhere)
    B = uint8(zeros(r, c));        % Blue channel (0 everywhere)

    % Combine channels into RGB image
    image = cat(3, R, G, B);  % Concatenate along 3rd dimension
end
