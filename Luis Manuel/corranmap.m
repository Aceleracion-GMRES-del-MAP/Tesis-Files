nombre1='Graficos/aPruebamap.eps';
nombre2='Graficos/bPruebamap.eps';
titulo='Saddle Point';
maxiter=2000;
tol=1e-7;
[m,n]=size(B)
x0=AA\F;
x1=ones(n,1);
S=B*(AA\B');
lambda=S\(B*(AA\F));
xe=AA\(F-B'*lambda);
norm(B*xe)
%
tpo=cputime;
[x,ergc,tgc]=LMCIMGC(x0,B,AA,tol,maxiter);
tpo=cputime-tpo
tpoq=tpo/m
itergc=length(ergc)
errorgc=norm(x - xe)
%
tpomap=cputime;
[xmap,ergcmap,tgcmap]=LMMAPGC(x0,B,AA,tol,maxiter);
tpogcmap=cputime-tpomap
tpogcqmap=tpomap/m
itergcmap=length(ergcmap)
errorgcmap=norm(xmap - xe)
%
%tpogcnr=cputime;
%[xgcnr,ergcnr,tgcnr]=LMGCNR(x0,B,AA,tol,maxiter);
%tpogcnr=cputime-tpogcnr
%tpogcqnr=tpogcnr/m
%itergcnr=length(ergcnr)
%errorgcnr=norm(xgcnr - xe)
% tgcq=tgc/m
%maxitercim=min([3*iterbb maxiter]);
%
[xc, errc,tcim]=cimminosaddle(x0,B,AA,tol,maxiter);
itercim=length(errc)
errorcim=norm(xc - xe)
tcim=tcim
tcimq=tcim/m
%
[xmap, ermap,tmap]=mapsaddle(x0,B,AA,tol, maxiter);
itermap=length(ermap)
errormap=norm(xmap- xe)
tmap=tmap
tmapq=tmap/m
%}
%semilogy(1:length(ergc),ergc,1:length(errc),errc,1:length(ergcmap),ergcmap,1:length(ermap),ermap,1:length(ergcnr),ergcnr );
%legend('Cimmino-CG', 'Cimmino','MAPSym-GC','MAP','GCNR');
semilogy(1:length(ergc),ergc,1:length(errc),errc,1:length(ergcmap),ergcmap,1:length(ermap),ermap);
legend('Cimmino-CG', 'Cimmino','MAPSym-GC','MAP');
xlabel('Iterations');
ylabel('Gradient norm');
title(titulo);
%print('-depsc',nombre1)
%beep;
% pause;
%beep;
%beep;
%beep;
