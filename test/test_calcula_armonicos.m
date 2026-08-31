%  Instituto Tecnológico de Costa Rica
%  Escuela de Ingeniería Electrónica
%  EL5805 Procesamiento Digital de Señales — II Semestre 2026
%
%  Autores:
%    Jose Bernardo Barquero Bonilla (2023150476)
%    Mariano Mora Leon (2023066684)
%
%  Herramienta de IA generativa: Gemini 3.5
%  Con guía de: Jose Bernardo Barquero Bonilla
%  Propósito: Suite de pruebas unitarias para la función calcula_armonicos.m

clear; clc;

% Añadir la carpeta 'src' al path de Octave
ruta_actual = fileparts(mfilename('fullpath'));
ruta_src = fullfile(ruta_actual, '..', 'src');
addpath(ruta_src);

fprintf("INICIANDO PRUEBAS UNITARIAS: calcula_armonicos\n");

%% PRUEBAS DE MENSAJES DE ERROR
fprintf("Verificación de Errores en Parámetros\n");

% Prueba 1: Validar error para N inválido (Debe ser entero positivo >= 1)
try
    [~, ~, ~, ~] = calcula_armonicos(0, 2); % N = 0 es inválido
    fprintf("[ERROR] Permitió N = 0 sin lanzar un error controlado.\n");
catch e
    fprintf("[EXITO] Error en N atrapado con éxito: '%s'\n", strtrim(e.message));
end

% Prueba 2: Validar error para k inválido (Debe ser entero no negativo >= 0)
try
    [~, ~, ~, ~] = calcula_armonicos(8, -1); % k = -1 es inválido
    fprintf("[ERROR] Permitió k negativo sin lanzar un error controlado.\n");
catch e
    fprintf("[EXITO] Error en k atrapado con éxito: '%s'\n", strtrim(e.message));
end


%% CASOS DE PRUEBA NUMÉRICOS (Cálculo de Señales)
fprintf("\nPruebas de Cálculo de Señales\n");

%% Prueba 3: Caso de Prueba Pequeño (N = 4, k = 1)
try
    N_peq = 4;
    k_peq = 1;
    [n, y_disc, t_cont, y_cont] = calcula_armonicos(N_peq, k_peq);

    % Verificaciones matemáticas de rango [-floor(4/2), floor(12/2)] -> [-2, 6]
    assert(n(1) == -2);
    assert(n(end) == 6);
    assert(length(n) == 9);
    assert(length(y_disc) == 9);

    % Verificación de densidad continua: 8 unidades * 25 puntos/unidad + 1 = 201 puntos
    assert(length(t_cont) == 201);
    assert(length(y_cont) == 201);

    % Comprobación de un valor específico: seno en t=0 o n=0 debe ser 0
    assert(abs(y_disc(3)) < 1e-12); % n=0 es la tercera posición del vector

    fprintf("[EXITO] Caso Pequeño (N=4, k=1): Dimensiones y rangos correctos.\n");
catch e
    fprintf("[FALLO] Caso Pequeño falló de forma inesperada: %s\n", e.message);
end


%% Prueba 4: Caso de Prueba Grande (N = 64, k = 5)
try
    N_gde = 64;
    k_gde = 5;
    [n, y_disc, t_cont, y_cont] = calcula_armonicos(N_gde, k_gde);

    % Rango esperado: [-floor(64/2), floor(3*64/2)] -> [-32, 96]
    % Cantidad de muestras discretas: 96 - (-32) + 1 = 129 muestras
    tamano_n_esperado = 129;
    assert(length(n) == tamano_n_esperado);
    assert(length(y_disc) == tamano_n_esperado);

    % Cantidad de puntos continuos: (128 unidades * 25 puntos/unidad) + 1 = 3201 puntos
    tamano_t_esperado = (128 * 25) + 1;
    assert(length(t_cont) == tamano_t_esperado);
    assert(length(y_cont) == tamano_t_esperado);

    % Verificar que el paso sea estrictamente de 1/25 = 0.04
    paso_calculado = t_cont(2) - t_cont(1);
    assert(abs(paso_calculado - 0.04) < 1e-15);

    fprintf("[EXITO] Caso Grande (N=64, k=5): %d muestras discretas y %d puntos continuos calculados con éxito.\n", ...
            tamano_n_esperado, tamano_t_esperado);
catch e
    fprintf("[FALLO] Caso Grande falló de forma inesperada: %s\n", e.message);
end


% Limpieza del path al finalizar
rmpath(ruta_src);

