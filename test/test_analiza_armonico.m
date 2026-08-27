clear;

path_actual = fileparts(mfilename('fullpath'));
path_src = fullfile(path_actual, '..', 'src');
addpath(path_src);

fprintf("PRUEBA UNITARIA: analiza_armonico\n");

% Prueba 1: Caso Base Estándar (k=2, N=8)
try
  k=2;
  N=8;
  [Nk,oscilaciones]=analiza_armonico(k,N);

  if Nk== 4 && oscilaciones == 1
    fprintf("[EXITO] Prueba 1: k=%d, N=%d -> Nk=%d, oscilaciones=%d\n",k, N, Nk, oscilaciones);
  else
    fprintf("[FALLO] Prueba 1: Valores retornados incorrectos\n");
  end
catch e
  fprintf("[ERROR] Prueba 1 lanzó excepción inesperada %s\n", e.message);
end

% Prueba 2: Primos Relativos (k=3, N=8)
try
    k = 3;
    N = 8;
    [Nk, oscilaciones] = analiza_armonico(k, N);
    if Nk == 8 && oscilaciones == 3
        fprintf("[EXITO] Prueba 2: k=%d, N=%d -> Nk=%d, oscilaciones=%d\n", k, N, Nk, oscilaciones);
    else
        fprintf("[FALLO] Prueba 2: Valores retornados incorrectos.\n");
    endif
catch e
    fprintf("[ERROR] Prueba 2 lanzó una excepción: %s\n", e.message);
end

% Prueba 3: Componente Continua (k=0, N=10)
try
    k = 0;
    N = 10;
    [Nk, oscilaciones] = analiza_armonico(k, N);
    if Nk == 1 && oscilaciones == 0
        fprintf("[EXITO] Prueba 3: k=%d, N=%d -> Nk=%d, oscilaciones=%d\n", k, N, Nk, oscilaciones);
    else
        fprintf("[FALLO] Prueba 3: Valores retornados incorrectos.\n");
    endif
catch e
    fprintf("[ERROR] Prueba 3 lanzó una excepción: %s\n", e.message);
end

% Prueba 4: Valor decimal de N
try
    % Generar un error controlado por la función
    [~, ~] = analiza_armonico(2, 8.5);
    fprintf("[FALLO] Prueba 4: El programa permitió un valor N flotante inapropiado.\n");
catch e
    % La función atajó el error correctamente
    fprintf("[EXITO] Prueba 4: Error detectado correctamente -> '%s'\n", strtrim(e.message));
end

% Prueba 5: Valor decimal de k
try
    % Generar un error controlado por la función
    [~, ~] = analiza_armonico(2.5, 8);
    fprintf("[FALLO] Prueba 5: El programa permitió un valor k flotante inapropiado.\n");
catch e
    % La función atajó el error correctamente
    fprintf("[EXITO] Prueba 5: Error detectado correctamente -> '%s'\n", strtrim(e.message));
end

fprintf("FIN DE LAS PRUEBAS\n");

%Limpieza del path
rmpath(path_src);
