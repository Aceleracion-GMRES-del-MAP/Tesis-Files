%--------------SADDLE POINT PROBLEM------------------------

%Inicializando parámetros y ajustando matriz A para mejorar
%el comportamiento de todos los métodos considerados.
A = H;
B = J;
gamma = norm(A, 'fro') / (norm(B, 'fro')^2);
I = eye(size(A));
A = A + gamma * (B' * B) + 0.01 * I;
f = g;
maxit=1000;
tol=1e-8;
pkg load statistics;

%Encontrando solución exacta
S = B*(A\B');
lambda = S\(B*(A\f));
xe = A\(f-B'*lambda);

%Invocando los métodos a comparar.

##Greedy
disp("Greedy...");
tic
[x,errGREED,i] = MAPRandomGreedySP(A, B, f,tol,maxit);
tiempoGREED = toc
iterGREED = i
errorGREED = norm(x-xe)

%Randomized MAP
disp("Randomized MAP...");
tic
[x,errRandomMAP,i] = randomizedMAPSaddlePoint(A,B,f,tol,maxit);
tiempoRandomMAP = toc
iterRandomMAP = i
errorRandomMAP = norm(x-xe)

##%MAP de von Neumann-Halperin
##disp("MAP de von Neumann-Halperin...");
##tic
##[x,errMAP,i] = MAPSaddlePoint(A,B,f,tol,maxit);
##tiempoMAP = toc
##iterMAP = i
##errorMAP = norm(x-xe)
##
##%MAP-Gradientes Conjugados (Mínimos cuadrados)
##disp("MAP-Gradientes Conjugados (Mínimos cuadrados)...");
##tic
##[x,errMAPCG,i] = MAPCGSaddlePoint(A,B,f,tol,maxit);
##tiempoMAPCG = toc
##iterMAPCG = i
##errorMAPCG = norm(x-xe)
##
##%Cimmino-Gradientes Conjugados
##disp("Cimmino-Gradientes Conjugados...");
##tic
##[x,errCIMCG,i] = cimminoCGSaddlePoint(A,B,f,tol,maxit);
##tiempoCIMCG = toc
##iterCIMCG = i
##errorCIMCG = norm(x-xe)
##
##%MAP-GMRES
##disp("MAP-GMRES...");
##tic
##[x,rMAPGMRES,i] = MAPGMRESSaddlePoint(A,B,f,tol,maxit);
##tiempoMAPGMRES = toc
##iterMAPGMRES = i
##errorMAPGMRES = norm(x-xe)

##%Cimmino-Gradientes Conjugados Luis Manuel
##disp("Cimmino-Gradientes Conjugados Luis Manuel...");
##tic
##[x,er,tp]=LMCIMGC(f,B,A,tol,maxit);
##tiempoLMCIMCG = toc
##iterLMCIMCG = length(er)
##errorLMCIMCG = norm(x-xe)
##
##%MAP-Gradientes Conjugados Luis Manuel
##disp("MAP-Gradientes Conjugados Luis Manuel...");
##tic
##[x,er,tp]=LMMAPGC(f,B,A,tol,maxit);
##tiempoLMMAPGC = toc
##iterLMMAPGC = length(er)
##errorLMMAPGC = norm(x-xe)

%Graficando
%{
semilogy(1:iterMAP,errMAP,1:iterRandomMAP,errRandomMAP,1:iterMAPCG,errMAPCG,1:iterCIMCG,errCIMCG,1:iterMAPGMRES,rMAPGMRES);
legend('MAP','Random-MAP','MAP-GC-MC','Cimmino-CG', 'MAP-GMRES');
xlabel('Iterations');
ylabel('Gradient norm');
title('Saddle Point Problem');
%}
