function [sys,x0,str,ts,simStateCompliance] = filitter(t,x,u,flag)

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

sizes.NumContStates  = 2;
sizes.NumDiscStates  = 0;
sizes.NumOutputs     = 2;
sizes.NumInputs      = 1;
sizes.DirFeedthrough = 0;
sizes.NumSampleTimes = 1;   % at least one sample time is needed

sys = simsizes(sizes);

x0  = [0.1 0.1];

str = [];

ts  = [0 0];

simStateCompliance = 'UnknownSimState';

function sys=mdlDerivatives(t,x,u)

lada00 = 1; lada01 = 1; L = 1;
lada0 = lada00*L^(1/(2+1));
lada1 = lada01*L^(1/(2-1+1));
w1_tuta = u - x(1);
Tob = 0.8;
if abs(sign(w1_tuta)) == 1
    mu0 = Tob/(Tob - t+0.01);
    w1_bar = mu0/Tob+lada0*(abs(mu0*w1_tuta)^(1/2))*sign(mu0*w1_tuta);
    H2 = lada1*mu0*(abs(w1_tuta)^0)*sign(w1_tuta);
else
    w1_bar = lada0*(abs(w1_tuta)^(1/2)*sign(w1_tuta));
    H2 = lada1*(abs(w1_tuta)^0)*sign(w1_tuta);
end

sys(1) = x(2)+w1_bar;
sys(2) = H2;


function sys=mdlUpdate(t,x,u)

sys = [];

function sys=mdlOutputs(t,x,u)
sys(1) = x(1);
sys(2) = x(2);

function sys=mdlGetTimeOfNextVarHit(t,x,u)
sys=[];

function sys=mdlTerminate(t,x,u)
sys = [];

