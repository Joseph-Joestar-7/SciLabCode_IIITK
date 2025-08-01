function [A_new, b_new]=make_diagonal_dominant(A, b)
    A_new = A;
    b_new = b;
    n=size(A_new,1);
    for i = 1:n
        max_index = i;
        max_value = abs(A_new(i, i));
        
        for j = i:n
            if abs(A_new(j, i)) > max_value
                max_index = j;
                max_value = abs(A_new(j, i));
            end
        end
        

        if max_index <> i
            temp_row = A_new(i, :);
            A_new(i, :) = A_new(max_index, :);
            A_new(max_index, :) = temp_row;
            
            temp_b = b_new(i);
            b_new(i) = b_new(max_index);
            b_new(max_index) = temp_b;
        end
    end
endfunction

A = [10 -2 -1 -1; 
     -2 10 -1 -1; 
     -1 -1 10 -2;
     -1 -1 -2 10];

B = [3; 
    15; 
    27; 
    -9];

[A, B] = make_diagonal_dominant(A, B);

iter = 0;
max_iter = 100;
tol = 1e-6;
n = size(A, 1);
x = zeros(n, 1);
x_prev = x;

while iter < max_iter
    for i = 1:n
        x_prev = x;
        sum = (A(i, :) * x_prev) - (A(i, i) * x_prev(i));
        x(i) = (B(i) - sum) / A(i, i);  
    end
    
    if norm(x - x_prev, "inf") < tol
        break; 
    end
   /*if ( abs(x(1)- x_prev(1))<tol)
       break;
   end */  
    iter = iter + 1;
end

disp("Gauss Seidel");
disp(x);
