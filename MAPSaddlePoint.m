%A = Matriz SPD de dimensión nxn
%B = Matriz de dimensión mxn (m<=n)
%f = Vector  de dimensión nx1
%tol = Tolerancia
%maxit = Número máximo de iteraciones
function [x,err,i] = MAPSaddlePoint(A,B,f,tol,maxit)
  x = A\f;
  for i=1:maxit
    x_prev = x;
    x = TSubspaces(A,B,x,'vonNeumann');
    e = norm(x - x_prev);
    err(i) = e;
    %{
    if (norm(B*x) < tol && abs(dot(f - A*x,x)) < tol) %Condicion de parada
      return
    endif
    %}
    if (e < tol) %Condicion de parada
      return
    endif
  endfor
  printf("Excedio el numero maximo de iteraciones\n");
endfunction
