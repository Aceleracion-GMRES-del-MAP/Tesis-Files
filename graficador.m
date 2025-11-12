clear;
load('results/AUG2DCQPResults.mat');
xaxis=0:999;
gerrCIMCG=errCIMCG;
grad = gradient(gerrCIMCG);
gerrCIMCG = abs(grad);
gerrCIMCG = [gerrCIMCG, NaN(1, 1000 - length(gerrCIMCG))];

gerrMAP=errMAP;
grad = gradient(gerrMAP);
gerrMAP = abs(grad);
gerrMAP = [gerrMAP, NaN(1, 1000 - length(gerrMAP))];

gerrMAPCG=errMAPCG;
grad = gradient(gerrMAPCG);
gerrMAPCG = abs(grad);
gerrMAPCG = [gerrMAPCG, NaN(1, 1000 - length(gerrMAPCG))];

gerMAPGMRES=rMAPGMRES;
grad = gradient(gerMAPGMRES);
gerMAPGMRES = abs(grad);
gerMAPGMRES = [gerMAPGMRES, NaN(1, 1000 - length(gerMAPGMRES))];


plot(xaxis, gerrMAP, xaxis, gerrMAPCG, xaxis, gerMAPGMRES);

set(gca, 'YScale', 'log');
legend('MAP', "MAP-CG-MC", "MAP-GMRES", 'location', 'northeast');
xlabel('iterations');
ylabel('Gradient Norm');
title('AUG2DCQP');
