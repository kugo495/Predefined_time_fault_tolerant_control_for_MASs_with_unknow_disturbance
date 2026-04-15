function y = v_fcn(c, gamma_t, h_gamma, z, t)
epslion = 0.02;
cc = c; 
% a = cc*epslion*epslion;
a= 0.4;
p = 2;
if gamma_t <= a && gamma_t > 0
    temp = ((4*c*p)/(a*h_gamma*h_gamma))*((gamma_t/a-1)^(2*p-1));
    beta = Beta_t(t);
    dbeta = dBeta_t(t);
    y = temp*beta*dbeta*z;
else
    y = 0;
end