%----------------------------------------------
% Commande à temps minimal du pendule
%----------------------------------------------
close all, clear all, clc;


global theta_initial epsilon

% Conditions de simulation 
epsilon = 0.001; theta_initial=pi/2;
ub=1;

% Résolution du problème aux 2 bouts 
options = optimset('display','iter','tolx',1e-6,'tolfun',1e-6);
a1=-pi; a2=pi; 
a_est = fminbnd(@ecart_tmin,a1,a2,options);

%-----------------------------------------
% Exploitation de la solution obtenue
%-----------------------------------------
[resultat,y,T,X]=resoudre_edo_tmin(a_est);
u_estime = - ub*sign(X(:,4));
Tvrai = resultat - T;

Te = 0.01; % Période d'échantillonnage
T2=[0 : Te : resultat]; 
u_estime2 = interp1(Tvrai, u_estime,T2,'previous');
energie = trapz(T2,u_estime2.^2);

%----------------------------------------------------------
% Simulation avec une commande constante par morceaux
%----------------------------------------------------------


Tspan=[0,resultat];
Z0=[pi/2 0]';
options = odeset('reltol',1e-6,'abstol',1e-6);
[Tnew,Znew] = ode45(@systeme_diff_verif,Tspan,Z0,options,T2,u_estime2);

%-----------------------------------------
% Visualisation des résultats
%-----------------------------------------

disp(['temps minimal : ',num2str(resultat)])
disp(['Energie de la commande : ',num2str(energie)])

figure
subplot(1,3,1)
plot(Tnew,Znew)
title('angle \theta (t) et vitesse \theta'' (t)')
xlabel('temps (s)')
subplot(1,3,2)
plot(Znew(:,1),Znew(:,2)),grid on
xlabel('angle \theta (t)'), ylabel('vitesse \theta'' (t)')
subplot(1,3,3)
plot(T2,u_estime2)
axis([0 max(T2) -1.05 1.05])
xlabel('temps (s)'), ylabel('commande u(t)')
title(['temps minimal : ',num2str(resultat)])





