function finalState = MarkovChain(T,initialState, n)
    % MarkovChain returns the state at time step n (forwards or backwards)
    % Inputs:
    %   T  - i-by-i transition matrix
    %   x0 - i-by-1 initial state vector
    %   n  - number of steps (positive forward, negative backward)
    % Output:
    %   xn - i-by-1 state vector at step n
    
    if n == 0
        % No time steps, just return initial state
        finalState = initialState;
    elseif n > 0
        % Forward in time: multiply by T^n
        finalState = T^n * initialState;
    else
        % Backwards in time: multiply by (T^-1)^|n|
        finalState = inv(T)^abs(n) * initialState;
    end
end
