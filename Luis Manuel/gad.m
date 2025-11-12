function [l]= gad(x,B,A,W)
% global w;
format long
[m,n]=size(B);
sum=0;
%  w=A\B';
    for j=1:m
        b=B(j,:); b=b';
        k=W(:,j);
        p= PH(x,b,A,k);
        sum = sum + p;
    end
    l=x-sum/m;
