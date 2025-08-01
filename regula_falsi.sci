p = poly([7 10 10 3], "x", "coeff");
disp(p);

a = -2.4;
b = -2.3;

fa = horner(p, a);
fb = horner(p, b);

tolerance = 1e-5;
iteration = 0;
max_iterations = 14;

if fa * fb > 0 then
    disp("Positive product");
else
    while abs(b - a) > tolerance & iteration < max_iterations
        h=(b-a)*abs(fa)/(abs(fa)+abs(fb))
        c= a+h
        fc = horner(p, c);
        
        if abs(fc) < tolerance then
            break;
        elseif fc * fa < 0 then
            b = c;
        else
            a = c;
        end
        
        iteration = iteration + 1;
    end

    mprintf("The root is  %.5f\n",c)
end
