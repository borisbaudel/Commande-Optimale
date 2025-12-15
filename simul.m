% simul.m : simulation du modele
% calcule la reponse y du modele la commande u aux instants specifies dans
% tobs


function [y,t]=simul(tobs, u, xinit)

% simulation
options = odeset('RelTol',1e-4,'AbsTol',[1e-4 1e-4]);
% options =[];
[t,y] = ode45(@modele, tobs, xinit, options, u); % [0:Te:tf]
% [t,y] = ode45(@(t,y) modele(t,y,u), tobs, xinit, options);
