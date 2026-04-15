function [sys,x0,str,ts,simStateCompliance] = my_DOB(t,x,u,flag)

switch flag,

  case 0,
    [sys,x0,str,ts,simStateCompliance]=mdlInitializeSizes;

  case 1,
    sys=mdlDerivatives(t,x,u);

  case 2,
    sys=mdlUpdate(t,x,u);

  case 3,
    sys=mdlOutputs(t,x,u);

  case 4,
    sys=mdlGetTimeOfNextVarHit(t,x,u);

  case 9,
    sys=mdlTerminate(t,x,u);

  otherwise
    DAStudio.error('Simulink:blocks:unhandledFlag', num2str(flag));

end

function [sys,x0,str,ts,simStateCompliance]=mdlInitializeSizes
sizes = simsizes;

sizes.NumContStates  = 1;
sizes.NumDiscStates  = 0;
sizes.NumOutputs     = 1;
sizes.NumInputs      = 14;
sizes.DirFeedthrough = 0;
sizes.NumSampleTimes = 1;   % at least one sample time is needed

sys = simsizes(sizes);

x0  = 0.2;

str = [];

ts  = [0 0];

simStateCompliance = 'UnknownSimState';

function sys=mdlDerivatives(t,x,u)
x1 = u(1); x2 = u(2); z2 = u(3); xi2 = u(4);
Td = u(5); neta1 = u(6); neta2 = u(7); 
elp1 = u(8); elp2 = u(9); v1 = u(10); v2 = u(11);
w2 = u(12); k1 = u(13); k2 = u(14);
neta = neta1/neta2;
f1 = -0.2*x1+0.2*x2;the1 = (1+f1*f1)/v1;
f2 = 0.2*x1-0.2*x2;the2 = (1+f2*f2)/v2;
% f1 = x1*sin(x1*x1); the1 = (1+f1*f1)/v1;
% f2 = x1*x2*x2; the2 = (1+f2*f2)/v2;
n = 2; rou = (2*n)^(neta/2);
h = 2+neta; h_bat = 2-neta;
lada = rou/(2^(1+neta/2)); lada_bar = 1/(2^(1-neta/2));
the0 = (n-1)^(neta/2); gamma = the0/(2^(1+neta/2));
pie2 = z2-xi2;

sys(1) = (-3*lada*pi*h/(2*neta*Td))*(abs(x(1))^(1+neta)*sign(x(1)))+(-3*lada_bar*pi*h_bat/(2*neta*Td))*(abs(x(1))^(1-neta)*sign(x(1)))+the2*pie2*pie2;

function sys=mdlUpdate(t,x,u)

sys = [];

function sys=mdlOutputs(t,x,u)
sys(1) = x(1);

function sys=mdlGetTimeOfNextVarHit(t,x,u)
sys=[];

function sys=mdlTerminate(t,x,u)
sys = [];

