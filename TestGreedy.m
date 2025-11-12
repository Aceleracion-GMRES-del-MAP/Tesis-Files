#CVXQP3_S.mat 75 100
disp("\n CVXQP3_S...\n");
clear;
load("CUTEr/CVXQP3_S.mat");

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

##Greedy
disp("Greedy...");
tic
[x,errGREED,i] = MAPRandomGreedySP(A, B, f,tol,maxit);
tiempoGREED = toc
iterGREED = i
errorGREED = norm(x-xe)
