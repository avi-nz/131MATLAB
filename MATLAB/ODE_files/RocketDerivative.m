function dvdt = RocketDerivative(t, v)
% RocketDerivative computes the time derivative of the rocket's velocity
% using the variable-mass rocket ODE.
%
%   dvdt = RocketDerivative(t, v) returns the derivative dv/dt (in km/s^2)
%   for the ENGGEN 131 rocket at time t (seconds) and velocity v (km/s).
%
%   Inputs:
%       t - Current time (seconds)
%       v - Current rocket velocity (km/s)
%
%   Outputs:
%       dvdt - Derivative of velocity (km/s^2)
%
%   The function uses the following rocket parameters:
%       Initial mass m0 = 3.0e6 kg
%       Propellant consumption rate p = 1.4e4 kg/s
%       Thrust T = 1.2e8 N
%       Drag coefficient c = 2000 Ns/m
%       Gravity g = 9.81 m/s^2
%
%   This function is intended to be used with MATLAB ODE solvers such as ode45.
%
% Author: Avishai Narsey

% Parameters
m0 = 3e6;          % kg
p  = 1.4e4;        % kg/s
T  = 1.2e8;        % N
c  = 2000;         % Ns/m
g  = 9.81;         % m/s^2

% Convert v from km/s to m/s
v_m = v * 1000;

% Compute derivative in m/s^2
dvdt_m = (T - c*v_m - (m0 - p*t)*g + p*v_m) / (m0 - p*t);

% Convert back to km/s^2
dvdt = dvdt_m / 1000;

end