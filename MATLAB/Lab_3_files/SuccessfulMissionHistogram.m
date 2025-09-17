function [] = SuccessfulMissionHistogram(successful_missions)
% SuccessfulMissionHistogram produces a labeled histogram of sucessful
% space shuttle missions before failure.
% 
% Inputs:   
%   successful_missions: array of successful missions.
%
% Author: Michael Zhang

figure();

% Use "help histogram" to understand what the histogram function (and what
% the various inputs do).
histogram(successful_missions, ...
    'BinWidth', 10,...
    'BinLimits',[-0.5,ceil(max(successful_missions)/10)*10-0.5], ...
    "Normalization","probability");
ylabel("Probability");
xlabel("Successful Missions Before Failure");

end