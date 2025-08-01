clc;
A = [1 1 3;
     2 2 4;
     4 1 2];

B = [6; 120; 283];

Aug = [A B];  
n = size(A, 1);
col_order = 1:n;  
for k = 1:n-1

    [maxVal, index] = max(abs(Aug(k:n, k:n)));
    [maxVal, row_offset] = max(maxVal);
    col_offset = index(row_offset);

    row_index = row_offset + (k - 1);
    col_index = col_offset + (k - 1);

    if row_index <> k then
        temp = Aug(k, :);
        Aug(k, :) = Aug(row_index, :);
        Aug(row_index, :) = temp;
    end

    if col_index <> k then
        temp = Aug(:, k);
        Aug(:, k) = Aug(:, col_index);
        Aug(:, col_index) = temp;

        temp = col_order(k);
        col_order(k) = col_order(col_index);
        col_order(col_index) = temp;
    end

    for i = k+1:n
        factor = Aug(i, k) / Aug(k, k);
        Aug(i, k:n+1) = Aug(i, k:n+1) - factor * Aug(k, k:n+1);
    end
end

disp("Upper triangular matrix after complete pivoting:");
disp(Aug);

x = zeros(n, 1);
for i = n:-1:1
    sum = 0;
    for j = i+1:n
        sum = sum + Aug(i, j) * x(j);
    end
    x(i) = (Aug(i, n+1) - sum) / Aug(i, i);
end

final_x = zeros(n, 1);
for i = 1:n
    final_x(col_order(i)) = x(i);
end

disp("Solution for x1, x2, x3 after complete pivoting:");
disp(final_x);
