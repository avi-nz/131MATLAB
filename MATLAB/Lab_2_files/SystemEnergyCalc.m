function [T, V_g, U_dash] = SystemEnergyCalc(delta, theta, x)
% SystemEnergyCalc calculates the kinetic, graviational and frictional
% energy loss of a metal ring at point x for a specific mass-rod-spring
% system.
%
% Inputs:
%   delta: initial spring compression (in m).
%   theta: system orientation with respect to horizontal (in degrees).
%   x: displacement up the metal rod (in m).
% Outputs:
%   T: kinetic energy.
%   V_g: gravitational potential energy gained
%   U_dash: work done against friction.
%
% Author: Avishai Narsey

%%% Do not change %%%
% System Parameters.
mu_k = 0.5; % default value of 0.5
k = 1e3; % default value of 1000 Nm^-1
S = 1; % default value of 1 m
R = 10; % default value of 10 m
m = 1; % default value of 1 kg
g = 9.81; % gravity in ms^-2
%%%%%%%%%%%%%%%%%%%%%


% Check inputs
if delta > S
    disp("Delta is larger than length of spring!");
end
if x < delta
    disp("x is less than initial position!");
end

% Elastic potential energy
V_e = 0.5 * k * delta^2;

% Gravitational potential energy gained (Eq 2.3)
V_g = m * g * (x - (S - delta)) * sin(deg2rad(theta));

% Friction distance x_F (Eq 2.5)
if x <= S && x > (S - delta)
    x_F = 0;
elseif x > S && x <= (R + S)
    x_F = x - S;
elseif x > (R + S)
    x_F = R;
else
    x_F = 0;  % fail-safe
end

% Energy lost to friction (Eq 2.4)
U_dash = mu_k * m * g * x_F * cos(deg2rad(theta));

% Final kinetic energy (Eq 2.6)
T = V_e - V_g - U_dash;

% Enforce conservation: no negative energy allowed
if T < 0
    T = 0;
    V_g = 0;
    U_dash = 0;
end

end