function y = ddBeta_t(t)
epslion = 0.02;
T = 0.8;
p = 2;
if t <= T
    y = (4*p/(t^3))*((1/t-1/T)^(2*p-1))+(2*p*(2*p-1)/(t^4))*((1/t-1/T)^(2*p-2));
else
    y = 0;
end