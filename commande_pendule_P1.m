%----------------------------------------------
% Commande à énergie minimale du pendule
%----------------------------------------------


close all, clear all, clc;
global tmax

tmax=10;

% Résolution du problème aux deux bouts 
options = optimset('display','iter','tolx',1e-6,'tolfun',1e-6);
%MaxIter 
lambda0=[0 ; 0];
[Lambda0_opt,fval]=fminunc(@Critere,lambda0,options);
% récupération de la solution 
[Val_Critere,T,Z]=Critere(Lambda0_opt)
u_estime = -Z(:,4)/2;
energie = trapz(T,u_estime.^2)


% ------------------------------------
% % méthode de tir (si besoin)
%-------------------------------------
% Meilleur_cout = Val_Critere;
% Meilleur_lambda = Lambda0_opt;
% N_tir = 10;
% for k=1: N_tir
% L0=10*randn(2,1);
% [L_opt,fval]=fminunc(@Critere,L0,options);
% Meilleur_cout = fval;
% Meilleur_lambda = L_opt;
% end
% 
% Lambda0_opt = Meilleur_lambda;
% [Val_Critere,T,Z]=Critere(Lambda0_opt)
% u_estime = -Z(:,4)/2;
% energie = trapz(T,u_estime.^2)


%------------------------------------------------
% Visualisation de la solution optimale 
%------------------------------------------------
figure(1)
subplot(1,2,1)
plot(T,Z(:,1:2))
title('Etats');
subplot(1,2,2)
plot(T,Z(:,3:4))
title('Etats adjoints');

figure(2)
subplot(1,3,1)
plot(T,Z(:,1:2))
title('angle \theta (t) et vitesse \theta'' (t)')
xlabel('temps (s)')
subplot(1,3,2)
plot(Z(:,1),Z(:,2)),grid on
xlabel('angle \theta (t)'), ylabel('vitesse \theta'' (t)')
subplot(1,3,3)
plot(T,u_estime)
xlabel('temps (s)'), ylabel('commande u(t)')
title(['energie : ',num2str(energie)])


% --------------------------------------------------------------
% Verification avec une commande constante par morceaux
% --------------------------------------------------------------
Te=0.01; % Période d'échantillonnage
Tspan=[0: Te:tmax];
Z0=[pi/2 0]';

[Tnew,Znew] = ode45(@systeme_diff_verif,Tspan,Z0,[],T,u_estime);


% Visualisation
figure(3)
subplot(1,3,1)
plot(Tnew,Znew)
title('angle \theta (t) et vitesse \theta'' (t)')
xlabel('temps (s)')
subplot(1,3,2)
plot(Znew(:,1),Znew(:,2)),grid on
xlabel('angle \theta (t)'), ylabel('vitesse \theta'' (t)')
subplot(1,3,3)
stairs(T,u_estime)
xlabel('temps (s)'), ylabel('commande u(t)')
title(['energie : ',num2str(energie)])




