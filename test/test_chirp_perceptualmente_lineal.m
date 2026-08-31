%  Instituto Tecnológico de Costa Rica
%  Escuela de Ingeniería Electrónica
%  EL5805 Procesamiento Digital de Señales — II Semestre 2026
%
%  Autores:
%    Mariano Mora León (2023066684)
%    Jose Barquero Bonilla (2023150476)
%
% TEST_CHIRP_PERCEPTUALMENT_LINEAL
% Pruebas unitarias exhaustivas para chirp_perceptualmente_lineal.m
%
% Ejecutar desde la raíz del proyecto o desde la carpeta test:
%   cd test; test_chirp_perceptualment_lineal

clear; clc;

here = fileparts(mfilename('fullpath'));
addpath(fullfile(here, '..', 'src'));

projectDir = fullfile(here, '..');
audioDir = fullfile(projectDir, 'audio');
outFile = fullfile(audioDir, 'chirp_lin.wav');

fallos = 0;

function check_pass(desc, condition)
    if condition
        fprintf('  [OK] %s\n', desc);
    else
        fprintf('  [FAIL] %s\n', desc);
        global fallos;
        fallos = fallos + 1;
    end
end

fprintf('\n=== Prueba unitaria: chirp_perceptualmente_lineal ===\n');

% Caso 1: invocación con valores por defecto
try
    [t_def, y_def] = chirp_perceptualmente_lineal();
    check_pass('Valores por defecto: salida vectorial', isvector(t_def) && isvector(y_def));
    check_pass('Valores por defecto: misma longitud', length(t_def) == length(y_def));
    check_pass('Valores por defecto: longitud esperada 3*Fs', length(y_def) == round(3 * 11025));
    check_pass('Valores por defecto: amplitud en [-1,1]', max(abs(y_def)) <= 1 + 1e-6);
    check_pass('Valores por defecto: tiempo inicial cero', abs(t_def(1)) < 1e-12);
    check_pass('Valores por defecto: duración correcta', abs(t_def(end) - (3 - 1/11025)) < 1e-6);
catch err
    fprintf('  [ERROR] Valores por defecto: %s\n', err.message);
    fallos = fallos + 1;
end

% Caso 2: parámetros personalizados
try
    Fs = 16000;
    Fmin = 200;
    Fmax = 4000;
    D = 1.5;
    [t, y] = chirp_perceptualmente_lineal(Fmin, Fmax, D, Fs);

    check_pass('Parámetros personalizados: longitud correcta', length(y) == round(D * Fs));
    check_pass('Parámetros personalizados: tiempo final correcto', abs(t(end) - (D - 1/Fs)) < 1e-6);
    check_pass('Parámetros personalizados: amplitud acotada', max(abs(y)) <= 1 + 1e-6);
    check_pass('Parámetros personalizados: t creciente', all(diff(t) > 0));
catch err
    fprintf('  [ERROR] Parámetros personalizados: %s\n', err.message);
    fallos = fallos + 1;
end

% Caso 3: continuidad del chirp, sin discontinuidades abruptas
try
    [t, y] = chirp_perceptualmente_lineal(100, 8000, 2, 22050);
    dy = diff(y);
    check_pass('Continuidad: variación suave', max(abs(dy)) < 2);
    check_pass('Continuidad: no hay NaN ni Inf', all(isfinite(y)) && all(isfinite(t)));
catch err
    fprintf('  [ERROR] Continuidad: %s\n', err.message);
    fallos = fallos + 1;
end

% Caso 4: archivo WAV generado en audio/
try
    if ~exist(audioDir, 'dir')
        mkdir(audioDir);
    end

    chirp_perceptualmente_lineal(200, 5000, 3, 11025);
    check_pass('Archivo WAV generado en audio/', exist(outFile, 'file') == 2);
catch err
    fprintf('  [ERROR] Generación de archivo: %s\n', err.message);
    fallos = fallos + 1;
end

% Caso 5: frecuencia instantánea aumenta en sentido global (monotonía)
% Se verifica con cruces por cero, que refleja el aumento de densidad de
% oscilaciones a medida que el chirp se mueve hacia frecuencias mayores.
try
    [t, y] = chirp_perceptualmente_lineal(300, 3000, 1, 22050);
    zc = find((y(1:end-1) >= 0 & y(2:end) < 0) | (y(1:end-1) < 0 & y(2:end) >= 0));
    half = floor(length(y) / 2);
    zc_first = zc(zc <= half);
    zc_second = zc(zc > half);
    check_pass('Monotonía aproximada: más cruces por cero en la segunda mitad', length(zc_second) >= length(zc_first));
catch err
    fprintf('  [ERROR] Monotonía: %s\n', err.message);
    fallos = fallos + 1;
end

% Caso 6: manejo de entradas por defecto con Fmin=Fmax
try
    [t, y] = chirp_perceptualmente_lineal(1000, 1000, 0.5, 8000);
    check_pass('Fmin == Fmax: salida finita y no vacía', ~isempty(y) && all(isfinite(y)));
    check_pass('Fmin == Fmax: amplitud acotada', max(abs(y)) <= 1 + 1e-6);
catch err
    fprintf('  [ERROR] Fmin == Fmax: %s\n', err.message);
    fallos = fallos + 1;
end

fprintf('\n========================================================\n');
fprintf('  Resumen de pruebas: %d fallos\n', fallos);
fprintf('========================================================\n');

if fallos > 0
    error('test_chirp_perceptualment_lineal:FallosDetectados', 'Se detectaron pruebas fallidas.');
end
