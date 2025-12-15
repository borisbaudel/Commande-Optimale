% Ce script n'est qu'un exemple illustrant la résolution d'EDO avec Matlab
% Les valeurs prises pour définir la commande u(t) sont arbitraires 

clear, close all

tf     = 10;       % temps final 
tsimul = [0 tf];   % intervalle temporel sur lesquel est réalisé la simulation
xinit  = [pi/2,0]; % état initial

% définition de la commande
n      = 20;                 % nombre d'instants de transition
u.t    = linspace(0,tf,n);   % instants de transitions [0 : Te : tf]
u.val  = cos(u.t);           % valeurs entre les instants de transition
energie = trapz(u.t,u.val.^2);

% résolution de l'EDO par une technique de Range-Kutta
[x,t]=simul(tsimul, u, xinit);


% tracé des résultats
figure
subplot(1,3,1)
plot(t,x)
legend('angle \theta (t)','vitesse \theta'' (t)')
xlabel('temps (s)')
subplot(1,3,2)
plot(x(:,1),x(:,2)),grid on
xlabel('angle \theta (t)'), ylabel('vitesse \theta'' (t)')
subplot(1,3,3)
stairs(u.t,u.val)
xlabel('temps (s)'), 
title(['commande u(t) d''énergie ',num2str(energie)])