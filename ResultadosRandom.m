clear;

Tabla=[];
#PRIMALC2.mat 7 238
clear -x Tabla;
disp("\n PRIMALC2...\n");
load("ResultsRandom/PRIMALC2Results.mat");
Tablanew=[mediaGreedIter,mediaGreedTime];
Tabla = [Tabla; Tablanew];

#PRIMALC1.mat 9 239
clear -x Tabla;
disp("\n PRIMALC1...\n");
load("ResultsRandom/PRIMALC1Results.mat");
Tablanew=[mediaGreedIter,mediaGreedTime];
Tabla = [Tabla; Tablanew];
csvwrite('output.csv', Tabla);

#PRIMAL4.mat 75 1564
clear -x Tabla;
disp("\n PRIMAL4...\n");
load("ResultsRandom/PRIMAL4Results.mat");
Tablanew=[mediaGreedIter,mediaGreedTime];
Tabla = [Tabla; Tablanew];

#PRIMAL1.mat 85 410
clear -x Tabla;
disp("\n PRIMAL1...\n");
load("ResultsRandom/PRIMAL1Results.mat");
Tablanew=[mediaGreedIter,mediaGreedTime];
Tabla = [Tabla; Tablanew];

#PRIMAL2.mat 96 745
clear -x Tabla;
disp("\n PRIMAL2...\n");
load("ResultsRandom/PRIMAL2Results.mat");
Tablanew=[mediaGreedIter,mediaGreedTime];
Tabla = [Tabla; Tablanew];

#PRIMAL3.mat 111 856
clear -x Tabla;
disp("\n PRIMAL3...\n");
load("ResultsRandom/PRIMAL3Results.mat");
Tablanew=[mediaGreedIter,mediaGreedTime];
Tabla = [Tabla; Tablanew];

#DUALC1.mat 215 223
clear -x Tabla;
disp("\n DUALC1...\n");
load("ResultsRandom/DUALC1Results.mat");
Tablanew=[mediaGreedIter,mediaGreedTime];
Tabla = [Tabla; Tablanew];

#DUALC5.mat 278 285
clear -x Tabla;
disp("\n DUALC5...\n");
load("ResultsRandom/DUALC5Results.mat");
Tablanew=[mediaGreedIter,mediaGreedTime];
Tabla = [Tabla; Tablanew];

#QGROW15.mat 300 645
clear -x Tabla;
disp("\n QGROW15...\n");
load("ResultsRandom/QGROW15Results.mat");
Tablanew=[mediaGreedIter,mediaGreedTime];
Tabla = [Tabla; Tablanew];

#QGROW22.mat 440 946
clear -x Tabla;
disp("\n QGROW22...\n");
load("ResultsRandom/QGROW22Results.mat");
Tablanew=[mediaGreedIter,mediaGreedTime];
Tabla = [Tabla; Tablanew];

#DUALC8.mat 503 510
clear -x Tabla;
disp("\n DUALC8...\n");
load("ResultsRandom/DUALC8Results.mat");
Tablanew=[mediaGreedIter,mediaGreedTime];
Tabla = [Tabla; Tablanew];

#MOSARQP1.mat 700 3200
clear -x Tabla;
disp("\n MOSARQP1...\n");
load("ResultsRandom/MOSARQP1Results.mat");
Tablanew=[mediaGreedIter,mediaGreedTime];
Tabla = [Tabla; Tablanew];

###QSCFXM3.mat 990 1800
##clear -x Tabla;
##disp("\n QSCFXM3...\n");
##load("ResultsRandom/QSCFXM3Results.mat");
##Tablanew=[mediaGreedIter,mediaGreedTime];
##Tabla = [Tabla; Tablanew];
##
###KSIP.mat 1001 1021
##clear -x Tabla;
##disp("\n KSIP...\n");
##load("ResultsRandom/KSIPResults.mat");
##Tablanew=[mediaGreedIter,mediaGreedTime];
##Tabla = [Tabla; Tablanew];

###AUG2DCQP.mat 1600 3280
##clear -x Tabla;
##disp("\n AUG2DCQP...\n");
##load("ResultsRandom/AUG2DCQPResults.mat");
##Tablanew=[mediaGreedIter,mediaGreedTime];
##Tabla = [Tabla; Tablanew];

#CVXQP1_S.mat 50 100
clear -x Tabla;
disp("\n CVXQP1_S...\n");
load("ResultsRandom/CVXQP1_SResults.mat");
Tablanew=[mediaGreedIter,mediaGreedTime];
Tabla = [Tabla; Tablanew];

#CVXQP2_S.mat 25 100
clear -x Tabla;
disp("\n CVXQP2_S...\n");
load("ResultsRandom/CVXQP2_SResults.mat");
Tablanew=[mediaGreedIter,mediaGreedTime];
Tabla = [Tabla; Tablanew];

###CVXQP3_S.mat 75 100
##clear -x Tabla;
##disp("\n CVXQP3_S...\n");
##load("ResultsRandom/CVXQP3_SResults.mat");
##Tablanew=[mediaGreedIter,mediaGreedTime];
##Tabla = [Tabla; Tablanew];
csvwrite('output.csv', Tabla);
clear;

