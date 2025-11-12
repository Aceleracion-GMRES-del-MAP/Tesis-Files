function [x, er,t4]=mapsaddle(x0,B,A,tol, maxiter)
% tol=1e-8
t4=cputime;
x=x0;
err=[];
w=0;
i=0;
j=0;
[m,n]=size(B);
W=A\B';
%
er=[];
x=x0;
for k=1:maxiter
    x0=x;
    x=pnp1(x,B,A,W);
%x=p1pn(x,B,A,W);
nr=norm(x0-x);
     er=[er nr];
    if (nr<tol)
        break;
    end
end
%
t4=cputime-t4;
