p = uint8([10, 20, 30]);  % total sum = 60, which is even
disp(IsPixelSumEven(p))   % should print: 1 (true)

p2 = uint8([1, 2, 3]);    % total sum = 6, even → true
disp(IsPixelSumEven(p2)) 
p3 = uint8([1, 2, 4]);    % total sum = 7, odd → false
disp(IsPixelSumEven(p3)) 
