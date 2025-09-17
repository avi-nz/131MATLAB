function p = ApproximatePi(n)
    % ApproximatePi - Approximates the value of pi using vector algebra
    %
    % Description:
    %    This function implements Peter's algorithm to approximate pi by 
    %    iteratively updating vectors a and b, normalizing b, and then
    %    computing the magnitude of the cross product scaled by 2^(n+1).
    %
    % Inputs:
    %    n - Number of iterations to perform (positive integer)
    %
    % Outputs:
    %    p - Approximation of the value of pi after n iterations
    %
    % Auther: Avishai Narsey

    
   
    a = [0; 1; 0]; % Initialize vector a
    b = [1; 0; 0]; % Initialize vector b
    
    % Perform n iterations of the algorithm
    for i = 1:n
        % Update b to be the midpoint of vectors a and b
        b = 0.5 * (a + b);
        
        % Normalize vector b to have unit length
        b = b / norm(b);
    end

    % Calculate approximation of pi:
    p = 2^(n+1) * norm(cross(a, b));
end
