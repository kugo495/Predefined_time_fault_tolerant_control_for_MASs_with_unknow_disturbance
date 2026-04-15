function y = dBeta_t(t)
epslion = 0.02;
T = 0.8;
p = 2;
if t <= T
    y = -2*p*(1/(t*t))*((1/t-1/T)^(2*p-1));
else
    y = 0;
end