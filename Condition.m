#PRIMALC2.mat 7 238
#PRIMALC1.mat 9 239
#PRIMAL4.mat 75 1564
#PRIMAL1.mat 85 410
#PRIMAL2.mat 96 745
#PRIMAL3.mat 111 856
#DUALC1.mat 215 223
#DUALC5.mat 278 285
#QGROW15.mat 300 645
#QGROW22.mat 440 946
#DUALC8.mat 503 510
#MOSARQP1.mat 700 3200
#QSCFXM3.mat 990 1800
#KSIP.mat 1001 1021
#AUG2DCQP.mat 1600 3280
#CVXQP1_S.mat 50 100
#CVXQP2_S.mat 25 100
#CVXQP3_S.mat 75 100

load("CUTEr/PRIMALC2.mat");
A = H;
B = J;
m = size(B, 1);
M = [A, B'; B, zeros(m)];
disp("PRIMALC2");
cond_M = cond(M)
clear;

load("CUTEr/PRIMALC1.mat");
A = H;
B = J;
m = size(B, 1);
M = [A, B'; B, zeros(m)];
disp("PRIMALC1");
cond_M = cond(M)
clear;

load("CUTEr/PRIMAL4.mat");
A = H;
B = J;
m = size(B, 1);
M = [A, B'; B, zeros(m)];
disp("PRIMAL4");
cond_M = cond(M)
clear;

load("CUTEr/PRIMAL1.mat");
A = H;
B = J;
m = size(B, 1);
M = [A, B'; B, zeros(m)];
disp("PRIMAL1");
cond_M = cond(M)
clear;

load("CUTEr/PRIMAL2.mat");
A = H;
B = J;
m = size(B, 1);
M = [A, B'; B, zeros(m)];
disp("PRIMAL2");
cond_M = cond(M)
clear;

load("CUTEr/PRIMAL3.mat");
A = H;
B = J;
m = size(B, 1);
M = [A, B'; B, zeros(m)];
disp("PRIMAL3");
cond_M = cond(M)
clear;

load("CUTEr/DUALC1.mat");
A = H;
B = J;
m = size(B, 1);
M = [A, B'; B, zeros(m)];
disp("DUALC1");
cond_M = cond(M)
clear;

load("CUTEr/DUALC5.mat");
A = H;
B = J;
m = size(B, 1);
M = [A, B'; B, zeros(m)];
disp("DUALC5");
cond_M = cond(M)
clear;

load("CUTEr/QGROW15.mat");
A = H;
B = J;
m = size(B, 1);
M = [A, B'; B, zeros(m)];
disp("QGROW15");
cond_M = cond(M)
clear;

load("CUTEr/QGROW22.mat");
A = H;
B = J;
m = size(B, 1);
M = [A, B'; B, zeros(m)];
disp("QGROW22");
cond_M = cond(M)
clear;

load("CUTEr/DUALC8.mat");
A = H;
B = J;
m = size(B, 1);
M = [A, B'; B, zeros(m)];
disp("DUALC8");
cond_M = cond(M)
clear;

load("CUTEr/MOSARQP1.mat");
A = H;
B = J;
m = size(B, 1);
M = [A, B'; B, zeros(m)];
disp("MOSARQP1");
cond_M = cond(M)
clear;

load("CUTEr/QSCFXM3.mat");
A = H;
B = J;
m = size(B, 1);
M = [A, B'; B, zeros(m)];
disp("QSCFXM3");
cond_M = cond(M)
clear;

load("CUTEr/KSIP.mat");
A = H;
B = J;
m = size(B, 1);
M = [A, B'; B, zeros(m)];
disp("KSIP");
cond_M = cond(M)
clear;

load("CUTEr/AUG2DCQP.mat");
A = H;
B = J;
m = size(B, 1);
M = [A, B'; B, zeros(m)];
disp("AUG2DCQP");
cond_M = cond(M)
clear;

load("CUTEr/CVXQP1_S.mat");
A = H;
B = J;
m = size(B, 1);
M = [A, B'; B, zeros(m)];
disp("CVXQP1_S");
cond_M = cond(M)
clear;

load("CUTEr/CVXQP2_S.mat");
A = H;
B = J;
m = size(B, 1);
M = [A, B'; B, zeros(m)];
disp("CVXQP2_S");
cond_M = cond(M)
clear;

load("CUTEr/CVXQP3_S.mat");
A = H;
B = J;
m = size(B, 1);
M = [A, B'; B, zeros(m)];
disp("CVXQP3_S");
cond_M = cond(M)
clear;


