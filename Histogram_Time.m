clear;
load("ResultsRandom/CVXQP2_SResults.mat");

hist(ResultadoGreedy(:,2),500, 'FaceColor', 'k');

line([0.034543 0.034543], ylim(), 'color', 'r', 'linewidth', 2);
line([0.042641 0.042641], ylim(), 'color', 'b', 'linewidth', 2);

legend('Greedy', 'MAP-GMRES', "CimminoCG", 'location', 'northeast');

xlabel('Time (Seconds)');
ylabel('Frequency');

title('CVXQP2_S');
