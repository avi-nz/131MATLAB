function count = NumberOfSuccessfulMissions(array)
% NumberOfSuccessfulMissions counts the number of successful missions
% before a faliure
%
% Input:
%   randomNumbers - 1D array of random numbers between 0 and 100.
%
% Output:
%   count - number of successful missions before the first failure.
%
% Uses the IsMissionSuccessful function from Task 3.1.
%
% Auther: Avishai Narsey

count = 0; % % Initialize count of successful missions
index = 1;  % Start from the first element

% find the length of the input array
n = length(array);

while index <= n
    % check to see if mission is successful
    if IsMissionSuccessful(array(index))
        count = count + 1; % increment counter by 1
        index = index + 1; % increment index by 1
    else
        break % Failure encountered, stop counting
    end

end


end