% MonteCarloShuttleLaunches.m uses a Monti Carlo simulation to show the
% distribution of the number of successful missions before failure and
% displays an estimated probability that an input number of successful
% missions occur before a failure.
%
% Author: Michael Zhang

% Ask user for x_missions before failure to estimate P(x_missions).
num_samples = input("Enter number of samples to use:");
num_rand = 1000; % Number of random numbers to represent success/failure.

% Initialise our array of successful missions.
successful_missions = zeros(1, num_samples);

% Perform n number of samples.
for i = 1:num_samples
    % Create a random array from in the interval [0, 100] representing
    % success or failure.
    r = 100 * rand([1 num_rand]);

    % Call the NumberOfSuccessfulMissions with the random array r to obtain
    % a number of successful missions and store it in the array.
    successful_missions(i) = NumberOfSuccessfulMissions(r);

end

% Plot the probability distribution of the successful missions obtained by
% our Monte Carlo simulation.
SuccessfulMissionHistogram(successful_missions);
