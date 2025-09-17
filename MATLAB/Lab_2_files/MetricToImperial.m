function [feet, inches] = MetricToImperial(meters)
% This program convert a mertic distance of meters into feet and inches
% Inputs: Distance in Meters
% Output: Distance in Feet and Inches

totalInches = meters * 39.3701; % Convert meters to total inches
feet = floor(totalInches / 12); % Calculate feet
inches = mod(totalInches, 12);    % Calculate remaining inches

end