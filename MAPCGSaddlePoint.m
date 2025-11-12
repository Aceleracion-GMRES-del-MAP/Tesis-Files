%x = iterado inicial
%A = Matriz de coeficientes
%b = terminos independientes
%tol = tolerancia
%n = numero maximo de iteraciones
function [x,err,i] = MAPCGSaddlePoint(A,B,f,tol,maxit)
  x = A\f;
  aux = x-TSubspaces(A,B,x,'vonNeumann');
  r = -(aux-TSubspacesAdjoint(A,B,aux,'vonNeumann'));
  rr = r'*(A*r);
  e0=sqrt(rr);
  u = r;
  for i=1:maxit
    e=sqrt(rr)/e0;
    err(i)=e;
    %{
    if (norm(B*x) < tol && abs(dot(f - A*x,x)) < tol) %Condicion de parada
      return
    endif
    %}
    if (e < tol) %Condicion de parada
      return
    endif
    aux = u-TSubspaces(A,B,u,'vonNeumann');
    v = aux-TSubspacesAdjoint(A,B,aux,'vonNeumann');
    alpha = rr/((A*u)'*v);
    x = x+alpha*u;
    r0 = rr;
    r = r-alpha*v;
    rr = r'*(A*r);
    beta = rr/r0;
    u = r+beta*u;
  endfor
  printf("Excedio el numero maximo de iteraciones\n");
endfunction
