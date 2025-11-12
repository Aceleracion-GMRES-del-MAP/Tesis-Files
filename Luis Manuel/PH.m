function [px]=PH(x,b,A,k)
%     px = x - ((b'*x)/(b'*b))*b;
%  s=b'*(A\b);
%  d= ((b'*x)*b)/s;
%  px = x - (A\d);
% k=A\b;
s=b'*k;
d=((b'*x)*k)/s;
px = x - d;
end
