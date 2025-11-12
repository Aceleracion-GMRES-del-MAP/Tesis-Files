function [x,er,tp]=LMMAPGC(x0,B,A,tol,maxiter)
%
% global A
% global B
% global W
format long;
% maxiter=10;
% tol=1e-8;
delta=1e-16;
er=[];
%
tp=cputime;
x=x0;
W=A\B';
r=(-1.d0)*gadmap(x,B,A,W)
rtr=r'*(A*r);
nr0=sqrt(rtr);
u=r;
for k=1:maxiter
    nr=sqrt(rtr)/nr0;
    er=[er nr];
    if (nr < tol),
       break;
    else
        aux=gadmap(u,B,A,W);
          uaux=(A*u)'*aux;
        if (uaux < delta)
            break;
        end;
        alpha= rtr/uaux;
        x=x + alpha*u;
  %      r0=r;
 %        r=(-1.d0)*gad(x,B,A,W);
        r=r - alpha*aux;
         abajo=rtr;
        rtr=r'*(A*r);
        beta=rtr/abajo;
        u=r + beta*u;
    end
    tp=cputime - tp;
end
