
function ec = ecart_tmin(a);
global theta_initial

[resultat,y,T,X]=resoudre_edo_tmin(a);
ec=abs(y-theta_initial);
