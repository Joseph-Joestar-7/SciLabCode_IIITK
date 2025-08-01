clc;
A = [1 1 3; 
     2 2 4; 
     4 1 2];
B = [6; 120; 283];
n = size(A, 1);

for i = 1:n-1
    if A(i, i) == 0
        for k = i+1:n
            if A(k, i) <> 0
                temp = A(i, :);
                A(i, :) = A(k, :);
                A(k, :) = temp;
                temp = B(i);
                B(i) = B(k);
                B(k) = temp;
                break;
            end
        end
    end
    
    for j = i+1:n
        factor = A(j, i) / A(i, i);
        A(j, :) = A(j, :) - factor * A(i, :);
        B(j) = B(j) - factor * B(i);
    end
end

disp('Upper Triangular Matrix:');
disp(A);

X = zeros(n, 1);  

X(n) = B(n) / A(n, n);

for i = n-1:-1:1
    X(i) = (B(i) - A(i, i+1:n) * X(i+1:n)) / A(i, i);
end

disp('Solution of the equations are:');
disp(X);
