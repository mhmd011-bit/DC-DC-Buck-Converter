clc;
clear all;
s = tf('s');
L=33.95*10^(-6);
C=220*10^(-6);
Vin=18;
R=10
f=50000;
h=0.001;
G=Vin/(L*C*s*s+(L/R)*s +1);
bode(G);
wc = 50000;
wc_new = 6200;
[mag,phase]=bode(G,wc_new);
K = 1/mag;
G1= K*G;
bode(G1);
Ti = 25/wc_new;
KP = K/3;
KI = K/Ti;
PI = KP + KI/s;
bode(PI*G);
H = feedback(PI*G,1);
step(H);
PIz = c2d(PI,h)
% 0.0133 z - 0.003405
% -------------------
%        z - 1
%u(n)=u(n-1)+0.0133e(n)-0.083405e(n-1);



