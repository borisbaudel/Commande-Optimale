function Zder = systeme_diff_verif(t,Z,T,U);

m=1;g=10;L=1; k=0.1;

th=Z(1); dth=Z(2);
Zder=NaN*ones(2,1);
Zder(1)=dth;
u=interp1(T,U,t,'previous');
Zder(2)=-m*g*L*sin(th) -k*dth + u;
