%A = Matriz SPD de dimensión nxn
%B = Matriz de dimensión mxn (m<=n)
%y = Vector a proyectar
function x = AprojectionsSubspaces(A,B,y)
     S = B*(A\B');
     lambda = S\(B*y);
     x = y - A\(B'*lambda);
endfunction
