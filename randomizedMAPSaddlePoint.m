%A = Matriz SPD de dimensión nxn
%B = Matriz de dimensión mxn (m<=n)
%f = Vector  de dimensión nx1
%tol = Tolerancia
%maxit = Número máximo de iteraciones
function [x,err,k] = randomizedMAPSaddlePoint(A,B,f,tol,maxit)
   ite = 0;
   m = size(B,1);
   norms_squared = sum(B.^2, 2);
   norm_frobenius = norm(B, 'fro')^2;
   probabilities = norms_squared/norm_frobenius;
   x = A\f;
   maxitrandom=maxit*m;
  for k=1:maxitrandom
    x_prev = x;
    residuo = -(B * x);
    i = randsample(size(B,1), 1, true, probabilities);
    x = AprojectionsSubspaces(A,B(i,:),x);
    if mod(k, m) == 0
      ite = ite + 1;
      e = norm(x - x_prev);
      err(ite) = e;
    endif

    if (abs(residuo) < tol) %Condicion de parada
      return
    endif

##    if (norm(B*x) < tol && abs(dot(f - A*x,x)) < tol) %Condición de parada
##     return
##    endif
##    if (e < tol) %Condicion de parada
##      return
##    endif
  endfor
  printf("Excedio el numero maximo de iteraciones\n");
endfunction
