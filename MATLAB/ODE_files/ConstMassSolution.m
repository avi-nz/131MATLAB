function [v] = ConstMassSolution(t, v0)
% ConstMassSolution: Analytic solution for rocket velocity with constant mass
    % Inputs:
    %   t  - row vector of time values (s)
    %   v0 - initial velocity (km/s)
    % Outputs:
    %   v  - velocity values (km/s)
% Author: Avishai Narsey


% Rocket parameters
m = 3e6;        % kg (constant mass, no propellant burn)
T = 1.2e8;      % N (thrust)
c = 2000;       % Ns/m (drag coefficient)
g = 9.81;       % m/s^2 (gravity)

% Convert initial velocity from km/s → m/s
v0_m = v0 * 1000;

% Analytic solution (Eqn 3)
v_m = (v0_m + (m*g - T)/c) .* exp(-(c/m) .* t) - (m*g - T)/c;

% Convert back to km/s
v = v_m / 1000;
end