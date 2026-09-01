%  Instituto Tecnológico de Costa Rica
%  Escuela de Ingeniería Electrónica
%  EL5805 Procesamiento Digital de Señales — II Semestre 2026
%
%  Autores:
%    Mariano Mora León (2023066684)
%    Jose Barquero Bonilla (2023150476)
%
% test/test_calcula_alias.m
clear; clc;

% Cargar ruta del directorio src
script_dir = fileparts(mfilename('fullpath'));
addpath(fullfile(script_dir, '../src'));

fprintf('=========================================================\n');
fprintf('  Testbench: test_calcula_alias (FR-9)\n');
fprintf('=========================================================\n\n');

Fs_estandar = 11025; % Fs estandar [CON-2]
D_prueba = 0.005;    % 5 ms de duracion

tests = {
    % {F, Fs, D, Descripcion}
    {1000, Fs_estandar, D_prueba, 'Tono en banda base (F < Fs/2)'},
    {7000, Fs_estandar, D_prueba, 'Tono con aliasing significativo (F > Fs/2)'},
    {Fs_estandar, Fs_estandar, D_prueba, 'Tono igual a Fs (Múltiplo exacto)'},
    {11025 / 2, Fs_estandar, D_prueba, 'Tono en Nyquist (Fs/2)'},
    {25000, Fs_estandar, D_prueba, 'Tono de alta frecuencia (F >> Fs)'}
};

exitos = 0;
fallos = 0;
tol = 1e-6;

for i = 1:length(tests)
    t_case = tests{i};
    F_in   = t_case{1};
    Fs_in  = t_case{2};
    D_in   = t_case{3};
    desc   = t_case{4};

    try
        [t_cont, x_orig, n_disc, x_muestras, x_alias] = calcula_alias(F_in, Fs_in, D_in);

        % Validacion 1: Verificacion de dimensiones y tipos
        assert(isvector(t_cont), 't_cont debe ser un vector.');
        assert(length(t_cont) == length(x_orig), 't_cont y x_orig deben tener la misma longitud.');
        assert(length(t_cont) == length(x_alias), 't_cont y x_alias deben tener la misma longitud.');
        assert(length(n_disc) == length(x_muestras), 'n_disc y x_muestras deben tener la misma longitud.');

        % Validacion 2: Duracion cubierta
        assert(abs(t_cont(end) - D_in) < (t_cont(2) - t_cont(1)), 't_cont debe cubrir el intervalo D.');

        % Validacion 3: Criterio de alta resolucion (al menos 20 puntos por muestra de Fs)
        dt = t_cont(2) - t_cont(1);
        puntos_por_muestra = (1 / Fs_in) / dt;
        assert(puntos_por_muestra >= 20 - tol, 't_cont debe tener al menos 20 puntos por muestra de Fs.');

        % Validacion 4: Puntos discretos coinciden con evaluacion continua en t = n*Ts
        Ts = 1 / Fs_in;
        x_muestras_esperado = cos(2 * pi * F_in * (n_disc * Ts));
        diff_xn = max(abs(x_muestras - x_muestras_esperado));
        assert(diff_xn < tol, 'x_muestras debe ser exactamente x(n*Ts).');

        % Validacion 5: En los instantes de muestreo discretos, x_orig y x_alias coinciden
        % (Definicion fundamental de Alias)
        t_discreto = n_disc * Ts;
        x_orig_discreto = cos(2 * pi * F_in * t_discreto);
        Fp = frecuencia_percibida(F_in, Fs_in);
        x_alias_discreto = cos(2 * pi * Fp * t_discreto);
        diff_alias = max(abs(x_orig_discreto - x_alias_discreto));
        assert(diff_alias < tol, 'x_orig y x_alias deben coincidir en los instantes de muestreo.');

        fprintf('[PASS] Test %d: %s\n', i, desc);
        fprintf('       puntos_cont=%d | muestras_n=%d | resolution_factor=%.2f pts/sample\n\n', ...
                length(t_cont), length(n_disc), puntos_por_muestra);
        exitos = exitos + 1;

    catch ME
        fprintf('[FAIL] Test %d: %s\n', i, desc);
        fprintf('       Detalle error: %s\n\n', ME.message);
        fallos = fallos + 1;
    end
end

% --- Validacion de Excepciones y Reglas de Negocio ---
fprintf('--- Pruebas de Manejo de Excepciones ---\n');

% Test Duracion Invalida
try
    calcula_alias(1000, Fs_estandar, -0.01);
    fprintf('[FAIL] Test Error 1: No rechazo duracion D negativa.\n\n');
    fallos = fallos + 1;
catch
    fprintf('[PASS] Test Error 1: Rechazo correctamente duracion D negativa.\n\n');
    exitos = exitos + 1;
end

% Test Fs arbitraria (se acepta cualquier frecuencia de muestreo positiva)
try
    calcula_alias(1000, 8000, 0.01);
    fprintf('[PASS] Test Error 2: Acepta correctamente Fs arbitraria (8000 Hz).\n\n');
    exitos = exitos + 1;
catch
    fprintf('[FAIL] Test Error 2: Rechazo inesperadamente Fs arbitraria (8000 Hz).\n\n');
    fallos = fallos + 1;
end

fprintf('=========================================================\n');
fprintf('  Resumen de Pruebas: %d Pasadas | %d Fallidas\n', exitos, fallos);
fprintf('=========================================================\n');