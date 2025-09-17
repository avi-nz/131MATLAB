function n = NumRealRootsQuadratic(a, b, c)
% NumRealRootsQuadratic determines the number of real roots of a quadratic equation.
%
% INPUTS:
%   a - coefficient of x^2 (must be non-zero for a quadratic)
%   b - coefficient of x
%   c - constant term
%
% OUTPUT:
%   n - the number of real roots (can be 0, 1, or 2)
%
% This function calculates the discriminant of the quadratic equation
% ax^2 + bx + c = 0 and determines the number of real roots based on it.
%
% Author: Avishai Narsey

    % Compute the discriminant (b^2 - 4ac)
    discriminant = b^2 - 4*a*c;

    % Use the discriminant to determine the number of real roots:
    % If the discriminant is positive, there are two real roots.
    if discriminant > 0
        n = 2;
    % If the discriminant is zero, there is one real (repeated) root.
    elseif discriminant == 0
        n = 1;
    % If the discriminant is negative, there are no real roots.
    else
        n = 0;
    end
end
