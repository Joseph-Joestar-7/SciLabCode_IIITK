clear;
clc;

function dydx = f(x, y)
    dydx = y*(x + 2*y) / (x*(2*x + y));
endfunction

h=0.2;
x0=1;
y0=2;
xf=2;
n = (xf - x0)/h;

xe = x0;
ye = y0;
for i = 1:n
    ye = ye + h * f(xe, ye);
    xe = xe + h;
end

xme=x0;
yme=y0;
tol = 1e-6;
for i=1:n
    y_pred= yme + h* f(xme,yme);
    err = abs(y_pred-yme);
    
    while err>tol
        y_new = yme + (h/2) * (f(xme,yme)+ f(xme + h,y_pred));
        err = abs(y_new - y_pred);
        y_pred= y_new;
    end
    
    yme=y_pred;
    xme=xme+ h;
end

xrk2 = x0;
yrk2 = y0;
for i = 1:n
    k1 =h*f(xrk2, yrk2);
    k2 =h*f(xrk2 + h, yrk2 + k1);
    yrk2 =yrk2 + (k1+k2)/2 ;
    xrk2 = xrk2 + h;
end

yrk4=y0;
xrk4=x0;
for i=1:n
    k1 = h* f(xrk4,yrk4);
    k2= h* f(xrk4 + (h/2), yrk4 + (k1/2));
    k3= h* f(xrk4 + (h/2), yrk4 + (k2/2));
    k4= h* f(xrk4 + h, yrk4 + k3);
    yrk4= yrk4 + ((k1 + 2*k2 + 2*k3 + k4)/6);
    xrk4 =xrk4 + h;
end

mprintf("\nApproximated values at x = %.1f:\n", xf);
mprintf("Euler Method: %.5f\n", ye);
mprintf("Euler Modified Method: %.5f\n", yme);
mprintf("RK 2nd Order Method: %.5f\n", yrk2);
mprintf("RK 4th Order Method: %.5f\n", yrk4);
