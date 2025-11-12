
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

tries=500;

ResultadoGreedy = [];
ResultadoRandom =[];

for t=1:tries
  fprintf('%d/%d\n', t, tries);

  tic;
  [x,errGREED,i] = MAPRandomGreedySP(A, B, f,tol,maxit);
  tiempoGREED = toc;
  iterMAP = i;
  ResultadoGreedy = [ResultadoGreedy ; iterMAP,tiempoGREED];

##  tic;
##  [x,errRandomMAP,i] = randomizedMAPSaddlePoint(A,B,f,tol,maxit);
##  tiempoRandomMAP = toc;
##  iterRandomMAP = i;
##  ResultadoRandom = [ResultadoRandom ; iterRandomMAP,tiempoRandomMAP];

endfor

mediaGreedIter=mean(ResultadoGreedy(:,1))
mediaGreedTime=mean(ResultadoGreedy(:,2))
##mediaRandomIter=mean(ResultadoRandom(:,1))
##mediaRandomTime=mean(ResultadoRandom(:,2))

