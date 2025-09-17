function [t, s, v] = DisplacementEstimate(tf)
% DisplacementEstimate uses ode45 to solve rocket velocity and cumtrapz to estimate displacement
%
% Inputs:
%   tf - Final time (s)
%
% Outputs:
%   t - Times at which the solution was evaluated (s)
%   s - Displacement (height) at each time t (km)
%   v - Velocity at each time t (km/s)
%
% Author: Avishai Narsey

% Solve velocity using ode45
[t, v] = ode45(@RocketDerivative, [0 tf], 0);

% Estimate displacement using cumulative trapezoidal integration
s = cumtrapz(t, v);  % units: km, because v is in km/s and t in s
end