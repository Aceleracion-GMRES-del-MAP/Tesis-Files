[m,n]=size(J);
%AA=H + 0.01*eye(n);
AA=H;
sym=norm(AA - AA','fro')
AA=(AA+AA')/2;
B=J;
F=g;
gamma=norm(AA,'fro')/(norm(B,'fro')^2)
AA=AA + gamma*B'*B;
fprintf('A correr...');
corranmap
