%x = Iterado inicial
%A = Matriz de coeficientes
%b = Términos independientes
%f = Método asociado al operador T
function x = TSubspacesAdjoint(A,B,y,f)
  m = size(B,1);
  if strcmp(f, 'cimmino')
    sum = 0;
    for i=m:-1:1
      p = AprojectionsSubspaces(A,B(i,:),y);
      sum = sum + p;
    endfor
    x = (1/m)*sum;
  elseif strcmp(f, 'vonNeumann')
    p = y;
    for i=m:-1:1
      p = AprojectionsSubspaces(A,B(i,:),p);
    endfor
     x = p;
  endif
endfunction
