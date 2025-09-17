function [metres] = ImperialToMetric(feet, inches)
% ImperialToMetric converts an imperial measurement (in feet and inches) to
% a metric measurement (in metres).
%
% Input: 
%   ft: a number of feet.
%   In: a number of inches.
% Outputs: 
%   m: metric measurement in metres.
%
% Author: Avishai Narsey

% Calculate total inches.
totalInches = feet * 12 + inches;

% Convert inches to centimetres.
centimetres = totalInches * 2.54;

% Calculate total metres.
metres = centimetres / 100;

end