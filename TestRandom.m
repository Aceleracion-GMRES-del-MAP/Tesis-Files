#PRIMAL1.mat 85 410
disp("\n PRIMAL1...\n");
clear;
load("CUTEr/PRIMAL1.mat");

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

disp("Randomized MAP...");
tic
[x,errRandomMAP,i] = randomizedMAPSaddlePoint(A,B,f,tol,maxit);
tiempoRandomMAP = toc;
iterRandomMAP = i
errorRandomMAP = norm(x-xe)
