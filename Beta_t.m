function y = Beta_t(t)
epslion = 0.02;
T = 0.8;
p = 2;
if t <= T
    y = (1/t-1/T)^(2*p)+epslion;
else
    y = epslion;
end