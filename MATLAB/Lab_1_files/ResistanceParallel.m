function R_Parallel = ResistanceParallel(R_1, R_2)
% ResistanceParallel calculates the parallel resistance of two resistors in
% parallel (R_1 and R_2).
% 
% Author: George Ohm

R_Parallel = (R_1 * R_2) / (R_1 + R_2);
end