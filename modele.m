function dx = modele(t, x, u_struct)
% modele dynamique d'un pendule amorti
% 
% CALL: [dx] = modele(t, x, u)
%   t  = scalaire (le temps)
%   x  = vecteur d'etat de dimension 2
%   u  = structure de la commande
%   dx = vecteur des derivees du vecteur d'etat
%
% MODELE calcule la valeur de la fonction f donnant la derivee du vecteur
% d'etat du modele physique mis sous forme d'EDO x'=f(x,u)
% 
% x1=x(1) : position angulaire
% x2=x(2) : vitesse angulaire

%% constantes

J = 1;
m = 1;
l = 1;
g = 10;
k = 0.1;  
%% EDO 

ind = find (t < u_struct.t , 1);
if isempty(ind)
    u = 0.0;
else
    u = u_struct.val (ind);
end

dx = zeros(2,1);
dx(1) = x(2);
dx(2) = 1/J * ( -k * x(2)  - m*g*l*sin(x(1)) + u);

% dx=[
% x(2)
% 1/J*(-k*x(2)-m*g*l*sin(x(1))+u)
% ];

 