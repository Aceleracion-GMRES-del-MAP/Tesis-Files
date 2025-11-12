function [l]= gadmap(x,B,A,W)
% global w;
format long
[m,n]=size(B);
sum=0;
%  w=A\B';
p=x;
for j=1:m
        b=B(j,:); b=b';
        k=W(:,j);
        p= PH(p,b,A,k);
end
l1=x-p;
p=l1;
for j=m:-1:1
        b=B(j,:); b=b';
        k=W(:,j);
        p= PH(p,b,A,k);
end
l=l1-p;
