%A = Matriz SPD de dimensión nxn
%B = Matriz de dimensión mxn (m<=n)
%f = Vector  de dimensión nx1
%tol = Tolerancia
%maxit = Número máximo de iteraciones
function [x,err,i] = cimminoCGSaddlePoint(A,B,f,tol,maxit)
  x = A\f;
  r = -(x-TSubspaces(A,B,x,'cimmino'));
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
    v = u-TSubspaces(A,B,u,'cimmino');
    if (((A*u)'*v) < 1e-16)
      return
    end;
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
