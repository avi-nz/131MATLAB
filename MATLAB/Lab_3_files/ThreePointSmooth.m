function [newPoint] = ThreePointSmooth(oldPoints)
% ThreePointSmooth takes an array of three points and returns a weighted
% average of these three points.
%
% Input:
%   oldPoints: An array of 3 adjacent points from a signal.
% Output:   
%   newPoint: A smoothed point.
%
% Author: Peter Bier

newPoint = (oldPoints(1) + 2 * oldPoints(2) + oldPoints(3)) ./ 4;

end