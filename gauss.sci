clc;
A = [1 1 3;
     2 2 4;
     4 1 2];


B = [6; 120; 283];

Aug = [A B];

n = size(A, 1);

for k = 1:n-1

    [maxVal, maxIndex] = max(abs(Aug(k:n, k)));
    maxIndex = maxIndex + (k - 1); 
   
    if maxIndex <> k then
        temp = Aug(k, :);
        Aug(k, :) = Aug(maxIndex, :);
        Aug(maxIndex, :) = temp;
    end
   
    for i = k+1:n
        factor = Aug(i, k) / Aug(k, k);
        Aug(i, k:n+1) = Aug(i, k:n+1) - factor * Aug(k, k:n+1);
    end
end

disp("Upper triangular matrix after partial pivoting:");
disp(Aug);

x = zeros(n, 1);
for i = n:-1:1
    sum = 0;
    for j = i+1:n
        sum = sum + Aug(i, j) * x(j);
    end
    x(i) = (Aug(i, n+1) - sum) / Aug(i, i);
end

disp("Solution for x1, x2, x3:");
disp(x);
