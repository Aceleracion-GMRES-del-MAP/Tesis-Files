%x = Iterado inicial
%A = Matriz de coeficientes
%b = Términos independientes
%f = Método asociado al operador T
function x = TSubspaces(A,B,y,f)
  m = size(B,1);
  if strcmp(f, 'cimmino')
    sum = 0;
    for i=1:m
      p = AprojectionsSubspaces(A,B(i,:),y);
      sum = sum + p;
    endfor
    x = (1/m)*sum;
  elseif strcmp(f, 'vonNeumann')
    p = y;
    for i=1:m
      p = AprojectionsSubspaces(A,B(i,:),p);
    endfor
     x = p;
  endif
endfunction
