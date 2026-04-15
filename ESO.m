function [sys,x0,str,ts,simStateCompliance] = ESO(t,x,u,flag)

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

sizes.NumContStates  = 4;
sizes.NumDiscStates  = 0;
sizes.NumOutputs     = 4;
sizes.NumInputs      = 9;
sizes.DirFeedthrough = 0;
sizes.NumSampleTimes = 1;   % at least one sample time is needed

sys = simsizes(sizes);

x0  = [0.3 0.1 0.2 0.12];

str = [];

ts  = [0 0];

simStateCompliance = 'UnknownSimState';

function sys=mdlDerivatives(t,x,u)
x1 = u(1); x2 = u(2); l1 = u(3); l2 = u(4); l3 = u(4); w = u(6); uu = u(7); beta = u(8); d1_hat = u(9);
f1 = 0.2*x(1)*sin(x(1)*x(1));
f2 = 0.2*x(1)*x(2)*x(2);
sys(1) = x(2)+f1+d1_hat+l1*w*(x1-x(1));
sys(2) = uu+f2+x(3)+l2*w*w*(x1-x(1));
sys(3) = l3*w*w*w*(x1-x(1));
sys(4) = -beta*(x(2)+f1+x(4)+beta*x(1));


function sys=mdlUpdate(t,x,u)

sys = [];

function sys=mdlOutputs(t,x,u)
beta = u(8);
sys(1) = x(1);
sys(2) = x(2);
sys(3) = x(3);
sys(4) = x(4);
% sys(5) = x(4)+beta*x(1);


function sys=mdlGetTimeOfNextVarHit(t,x,u)
sys=[];

function sys=mdlTerminate(t,x,u)
sys = [];

