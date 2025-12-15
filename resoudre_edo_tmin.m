function [resultat,y,T1,X1]=resoudre_edo_tmin(a);
% Simulation pour les Lambda choisis, en partant de t=10s et remontant à
% t=0, et en recherchant  le temps tel quel l'état vaut l'état initial (i.e.
% dans e cas du TP (pi/2, 0). 

global theta_initial epsilon

X0=[0 0 sin(a) cos(a)]';  % Etat final et état adjoint à l'instant final. 
arret = 0; tmin=0; tmax=10;
iteration = 1;
options = odeset('reltol',1e-4,'abstol',1e-4);
while ~arret
    Tspan=[tmin,tmax];
    [T,X] = ode45(@systeme_diff_tmin,Tspan,X0,options);
    if iteration==1, X1=X; T1=T; end
    iteration = iteration +1;
    indices = find( X(1:end-1,2).*X(2:end,2)<0 ) ;
    if isempty(indices)
        disp('pas de point trouvé')
        resultat=NaN;
        y=NaN;
        break
    end
    [rien,indice] = min(abs(X(indices,1)-theta_initial));
    indice=indices(indice);
    
    if (T(indice+1)-T(indice) < epsilon)
        arret=1;
        resultat=(T(indice+1)+T(indice))/2;
        y=X(indice,1);
    else
        tmin=T(indice);
        tmax=T(indice+1);
        X0=X(indice,:);
        y=NaN;
    end
end