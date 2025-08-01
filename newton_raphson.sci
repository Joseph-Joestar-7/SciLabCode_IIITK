function y = f(x)
    y = 10*x*exp(-x^2) - 1;
endfunction

function y = df(x)
    y = (10*exp(-x^2) - 20*x^2*exp(-x^2));
endfunction

x0 = 0.1;
tol = 1e-7;
max_iter = 100;

iter = 0;
while iter < max_iter
    fx = f(x0);
    dfx = df(x0);
    
    x1 = x0 - fx / dfx;
    
    if abs(x1 - x0) < tol
        mprintf("The root is  %.6f\n",x1)
        break;
    end
    
    x0 = x1;
    iter = iter + 1;
end

if iter == max_iter
    disp("Maximum iterations reached without convergence.");
end

