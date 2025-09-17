function isSuccessful = IsMissionSuccessful(randomNumber)
% IsMissionSuccessful determines whether the space shuttle mission is
% successful or not. A random value between 0 and 100 is used to simulate
% the probability, with a value of 1 or less indicating failure.
%
% Input:
%   randomNumber: random value between 0-100.
% Output:
%   isSuccessful: logical value indicating whether the mission was
%       successful or not.
%
% Author: Michael Zhang

if randomNumber <= 1
    isSuccessful = false;
else
    isSuccessful = true;
end

end
