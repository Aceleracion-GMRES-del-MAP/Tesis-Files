function [x,err,j] = MAPRandomGreedySP(A,B,f,tol,maxit)
x = A\f;

% Norma de Frobenius de A
inv_norm_Frobenius2 = 1 / norm(B, 'fro')^2;

% Número de filas de A
[m,~] = size(B);

maxitGreed= maxit * m;

for j=1:maxitGreed
    x_prev = x;


    % Calcular el residuo actual
    #residuo = f - A * x;
##    r_primal = A * x + B' * lambda - A * lambda;
    residuo = -(B * x);
    #r_dual = B * x_k;
    #residuo = [r_primal; r_dual];

    % Norma cuadrada del residuo
    norm_residuo2 = norm(residuo, 2)^2;



    % Calcular el máximo entre las filas
    max_val = 0; % Inicialización del valor máximo

    residuo_i = [];
    norm_Ai2 = [];

    for i = 1:m
        #residuo_i = f(i) - A(i, :) * x;  % Residuo para la fila i
        residuo_i = [residuo_i ; -( B(i,:) * x)];
        norm_Ai2 = [norm_Ai2;norm(B(i,:), 2)^2];    % Norma cuadrada de la fila i
        val = abs(residuo_i(i))^2 / norm_Ai2(i); % Valor de la expresión para la fila i
        max_val = max(max_val, val);       % Actualizar el máximo
    endfor


    % Calcular epsilon_k
    epsilon_k = 0.5 * (1 / norm_residuo2 * max_val + inv_norm_Frobenius2);

    % Inicializar el conjunto U_k
    U_k = [];
    % Verificar la condición para cada fila
    for i = 1:m
        % Verificar la condición
        if abs(residuo_i(i))^2 >= epsilon_k * norm_residuo2 * norm_Ai2(i)
            U_k = [U_k; i]; % Agregar el índice i al conjunto U_k
        endif
    endfor

    # Calcular la i-esima entrada del residuo en base a los indices validos
    residuo_aux = zeros(size(residuo_i));
    residuo_aux(U_k) = residuo_i(U_k);

    #Calcular probabilidad
    probs = (residuo_aux.^2) / (norm(residuo_aux, 2)^2);
    selected_index = randsample(1:length(residuo_aux), 1, true, probs);


    #Proyectar
    x = AprojectionsSubspaces(A,B(selected_index,:),x);
    e = norm(x - x_prev);
    err(j) = e;

    if (abs(residuo) < tol) %Condicion de parada
      return
    endif

##    if (e < tol) %Condicion de parada
##      return
##    endif
##
##    if (norm(B*x) < tol && abs(dot(f - A*x,x)) < tol) %Condición de parada
##     return
##    endif

endfor
  printf("Excedio el numero maximo de iteraciones\n");

endfunction
