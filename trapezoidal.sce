clear;clc;

function y = f(x)
    y = exp(-x.^2) .* cos(x);
endfunction

a = 0;
b = 1;

n = 13; 

if modulo(n-1, 2) <> 0 then
    error("For Simpsons 1/3 rule, n-1 must be even.");
end

h = (b - a) / (n-1);
x = linspace(a, b, n);
y = f(x);

I_trap = (h/2) * (y(1) + 2*sum(y(2:$-1)) + y($));

I_simp13 = (h/3) * (y(1) + 4*sum(y(2:2:$-1)) + 2*sum(y(3:2:$-2)) + y($));

if modulo(n-1, 3) <> 0 then
    error("For Simpsons 3/8 rule, n-1 must be a multiple of 3.");
end
I_simp38 = (3*h/8) * (y(1) + 3*sum(y(2:3:$-2)) + 3*sum(y(3:3:$-1)) + 2*sum(y(4:3:$-3)) + y($));

error_trap =(abs)(integrate("exp(-x^2)*cos(x)","x",a,b) - I_trap);
error_simp13 =(abs)(integrate("exp(-x^2)*cos(x)","x",a,b) - I_simp13);
error_simp38 =(abs)(integrate("exp(-x^2)*cos(x)","x",a,b) - I_simp38);

disp("Exact: "+ string(integrate("exp(-x^2)*cos(x)","x",a,b)))
disp("Trapezoidal Rule Result: " + string(I_trap));
disp("Simpsons 1/3 Rule Result: " + string(I_simp13));
disp("Simpsons 3/8 Rule Result: " + string(I_simp38));

disp("Error in Trapezoidal: "+ string(error_trap));
disp("Error in Simpson 1/3 Rule: "+ string(error_simp13));
disp("Error in Simpson 3/8 Rule: "+ string(error_simp38));


