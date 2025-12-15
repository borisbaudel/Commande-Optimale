function Zder = systeme_diff_tmin(t,Z);
m=1;g=10;L=1; k=0.1; ub=1;

th=Z(1); dth=Z(2); pth=Z(3); pdth=Z(4);
Zder=NaN*ones(4,1);
Zder(1)=dth;
Zder(2)=-m*g*L*sin(th) -k*dth -ub*sign(pdth);
Zder(3)=pdth*m*g*L*cos(th);
Zder(4)=-pth+k*pdth;
Zder=-Zder;