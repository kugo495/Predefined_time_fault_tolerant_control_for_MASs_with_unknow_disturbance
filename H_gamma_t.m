function y = H_gamma_t(c,gamma_t)
epslion = 0.02;
cc = c; 
% a = cc*epslion*epslion;
a= 0.4;
p = 2;
if gamma_t <= a && gamma_t > 0
    y = 1-(gamma_t/a-1)^(2*p);
else
    y = 1;
end