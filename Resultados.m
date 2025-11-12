clear;

Tabla=[];
#PRIMALC2.mat 7 238
clear -x Tabla;
disp("\n PRIMALC2...\n");
load("results/PRIMALC2Results.mat");
Tablanew=[iterMAP,tiempoMAP,errorMAP,iterMAPCG,tiempoMAPCG,errorMAPCG,iterCIMCG,tiempoCIMCG,errorCIMCG,iterMAPGMRES,tiempoMAPGMRES,errorMAPGMRES,iterGREED,tiempoGREED,errorGREED,tiempoRandomMAP,iterRandomMAP,errorRandomMAP];
Tabla = [Tabla; Tablanew];

#PRIMALC1.mat 9 239
clear -x Tabla;
disp("\n PRIMALC1...\n");
load("results/PRIMALC1Results.mat");
Tablanew=[iterMAP,tiempoMAP,errorMAP,iterMAPCG,tiempoMAPCG,errorMAPCG,iterCIMCG,tiempoCIMCG,errorCIMCG,iterMAPGMRES,tiempoMAPGMRES,errorMAPGMRES,iterGREED,tiempoGREED,errorGREED,tiempoRandomMAP,iterRandomMAP,errorRandomMAP];
Tabla = [Tabla; Tablanew];
csvwrite('output.csv', Tabla);

#PRIMAL4.mat 75 1564
clear -x Tabla;
disp("\n PRIMAL4...\n");
load("results/PRIMAL4Results.mat");
Tablanew=[iterMAP,tiempoMAP,errorMAP,iterMAPCG,tiempoMAPCG,errorMAPCG,iterCIMCG,tiempoCIMCG,errorCIMCG,iterMAPGMRES,tiempoMAPGMRES,errorMAPGMRES,iterGREED,tiempoGREED,errorGREED,tiempoRandomMAP,iterRandomMAP,errorRandomMAP];
Tabla = [Tabla; Tablanew];

#PRIMAL1.mat 85 410
clear -x Tabla;
disp("\n PRIMAL1...\n");
load("results/PRIMAL1Results.mat");
Tablanew=[iterMAP,tiempoMAP,errorMAP,iterMAPCG,tiempoMAPCG,errorMAPCG,iterCIMCG,tiempoCIMCG,errorCIMCG,iterMAPGMRES,tiempoMAPGMRES,errorMAPGMRES,iterGREED,tiempoGREED,errorGREED,tiempoRandomMAP,iterRandomMAP,errorRandomMAP];
Tabla = [Tabla; Tablanew];

#PRIMAL2.mat 96 745
clear -x Tabla;
disp("\n PRIMAL2...\n");
load("results/PRIMAL2Results.mat");
Tablanew=[iterMAP,tiempoMAP,errorMAP,iterMAPCG,tiempoMAPCG,errorMAPCG,iterCIMCG,tiempoCIMCG,errorCIMCG,iterMAPGMRES,tiempoMAPGMRES,errorMAPGMRES,iterGREED,tiempoGREED,errorGREED,tiempoRandomMAP,iterRandomMAP,errorRandomMAP];
Tabla = [Tabla; Tablanew];

#PRIMAL3.mat 111 856
clear -x Tabla;
disp("\n PRIMAL3...\n");
load("results/PRIMAL3Results.mat");
Tablanew=[iterMAP,tiempoMAP,errorMAP,iterMAPCG,tiempoMAPCG,errorMAPCG,iterCIMCG,tiempoCIMCG,errorCIMCG,iterMAPGMRES,tiempoMAPGMRES,errorMAPGMRES,iterGREED,tiempoGREED,errorGREED,tiempoRandomMAP,iterRandomMAP,errorRandomMAP];
Tabla = [Tabla; Tablanew];

#DUALC1.mat 215 223
clear -x Tabla;
disp("\n DUALC1...\n");
load("results/DUALC1Results.mat");
Tablanew=[iterMAP,tiempoMAP,errorMAP,iterMAPCG,tiempoMAPCG,errorMAPCG,iterCIMCG,tiempoCIMCG,errorCIMCG,iterMAPGMRES,tiempoMAPGMRES,errorMAPGMRES,iterGREED,tiempoGREED,errorGREED,tiempoRandomMAP,iterRandomMAP,errorRandomMAP];
Tabla = [Tabla; Tablanew];

#DUALC5.mat 278 285
clear -x Tabla;
disp("\n DUALC5...\n");
load("results/DUALC5Results.mat");
Tablanew=[iterMAP,tiempoMAP,errorMAP,iterMAPCG,tiempoMAPCG,errorMAPCG,iterCIMCG,tiempoCIMCG,errorCIMCG,iterMAPGMRES,tiempoMAPGMRES,errorMAPGMRES,iterGREED,tiempoGREED,errorGREED,tiempoRandomMAP,iterRandomMAP,errorRandomMAP];
Tabla = [Tabla; Tablanew];

#QGROW15.mat 300 645
clear -x Tabla;
disp("\n QGROW15...\n");
load("results/QGROW15Results.mat");
Tablanew=[iterMAP,tiempoMAP,errorMAP,iterMAPCG,tiempoMAPCG,errorMAPCG,iterCIMCG,tiempoCIMCG,errorCIMCG,iterMAPGMRES,tiempoMAPGMRES,errorMAPGMRES,iterGREED,tiempoGREED,errorGREED,tiempoRandomMAP,iterRandomMAP,errorRandomMAP];
Tabla = [Tabla; Tablanew];

#QGROW22.mat 440 946
clear -x Tabla;
disp("\n QGROW22...\n");
load("results/QGROW22Results.mat");
Tablanew=[iterMAP,tiempoMAP,errorMAP,iterMAPCG,tiempoMAPCG,errorMAPCG,iterCIMCG,tiempoCIMCG,errorCIMCG,iterMAPGMRES,tiempoMAPGMRES,errorMAPGMRES,iterGREED,tiempoGREED,errorGREED,tiempoRandomMAP,iterRandomMAP,errorRandomMAP];
Tabla = [Tabla; Tablanew];

#DUALC8.mat 503 510
clear -x Tabla;
disp("\n DUALC8...\n");
load("results/DUALC8Results.mat");
Tablanew=[iterMAP,tiempoMAP,errorMAP,iterMAPCG,tiempoMAPCG,errorMAPCG,iterCIMCG,tiempoCIMCG,errorCIMCG,iterMAPGMRES,tiempoMAPGMRES,errorMAPGMRES,iterGREED,tiempoGREED,errorGREED,tiempoRandomMAP,iterRandomMAP,errorRandomMAP];
Tabla = [Tabla; Tablanew];

#MOSARQP1.mat 700 3200
clear -x Tabla;
disp("\n MOSARQP1...\n");
load("results/MOSARQP1Results.mat");
Tablanew=[iterMAP,tiempoMAP,errorMAP,iterMAPCG,tiempoMAPCG,errorMAPCG,iterCIMCG,tiempoCIMCG,errorCIMCG,iterMAPGMRES,tiempoMAPGMRES,errorMAPGMRES,iterGREED,tiempoGREED,errorGREED,iterRandomMAP, tiempoRandomMAP,errorRandomMAP];
Tabla = [Tabla; Tablanew];

###QSCFXM3.mat 990 1800
##clear -x Tabla;
##disp("\n QSCFXM3...\n");
##load("results/QSCFXM3Results.mat");
##Tablanew=[iterMAP,tiempoMAP,errorMAP,iterMAPCG,tiempoMAPCG,errorMAPCG,iterCIMCG,tiempoCIMCG,errorCIMCG,iterMAPGMRES,tiempoMAPGMRES,errorMAPGMRES];
##Tabla = [Tabla; Tablanew];
##
###KSIP.mat 1001 1021
##clear -x Tabla;
##disp("\n KSIP...\n");
##load("results/KSIPResults.mat");
##Tablanew=[iterMAP,tiempoMAP,errorMAP,iterMAPCG,tiempoMAPCG,errorMAPCG,iterCIMCG,tiempoCIMCG,errorCIMCG,iterMAPGMRES,tiempoMAPGMRES,errorMAPGMRES];
##Tabla = [Tabla; Tablanew];
##
###AUG2DCQP.mat 1600 3280
##clear -x Tabla;
##disp("\n AUG2DCQP...\n");
##load("results/AUG2DCQPResults.mat");
##Tablanew=[iterMAP,tiempoMAP,errorMAP,iterMAPCG,tiempoMAPCG,errorMAPCG,iterCIMCG,tiempoCIMCG,errorCIMCG,iterMAPGMRES,tiempoMAPGMRES,errorMAPGMRES];
##Tabla = [Tabla; Tablanew];

#CVXQP1_S.mat 50 100
clear -x Tabla;
disp("\n CVXQP1_S...\n");
load("results/CVXQP1_SResults.mat");
Tablanew=[iterMAP,tiempoMAP,errorMAP,iterMAPCG,tiempoMAPCG,errorMAPCG,iterCIMCG,tiempoCIMCG,errorCIMCG,iterMAPGMRES,tiempoMAPGMRES,errorMAPGMRES,iterGREED,tiempoGREED,errorGREED,tiempoRandomMAP,iterRandomMAP,errorRandomMAP];
Tabla = [Tabla; Tablanew];

#CVXQP2_S.mat 25 100
clear -x Tabla;
disp("\n CVXQP2_S...\n");
load("results/CVXQP2_SResults.mat");
Tablanew=[iterMAP,tiempoMAP,errorMAP,iterMAPCG,tiempoMAPCG,errorMAPCG,iterCIMCG,tiempoCIMCG,errorCIMCG,iterMAPGMRES,tiempoMAPGMRES,errorMAPGMRES,iterGREED,tiempoGREED,errorGREED,tiempoRandomMAP,iterRandomMAP,errorRandomMAP];
Tabla = [Tabla; Tablanew];

#CVXQP3_S.mat 75 100
clear -x Tabla;
disp("\n CVXQP3_S...\n");
load("results/CVXQP3_SResults.mat");
Tablanew=[iterMAP,tiempoMAP,errorMAP,iterMAPCG,tiempoMAPCG,errorMAPCG,iterCIMCG,tiempoCIMCG,errorCIMCG,iterMAPGMRES,tiempoMAPGMRES,errorMAPGMRES,iterGREED,tiempoGREED,errorGREED,tiempoRandomMAP,iterRandomMAP,errorRandomMAP];
Tabla = [Tabla; Tablanew];
csvwrite('output.csv', Tabla);
clear;


