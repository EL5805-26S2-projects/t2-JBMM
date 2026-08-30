%  Instituto Tecnológico de Costa Rica
%  Escuela de Ingeniería Electrónica
%  EL5805 Procesamiento Digital de Señales — II Semestre 2026
%
%  Autores:
%    Mariano Mora Leon 
%    Jose Barquero Bonilla
%
%  Herramienta de IA generativa: Gemini 3.6 Flash 
%  Con guía de: Marino Mora Leon 
%  Propósito: Generar una funcion que calcule la frecuencia percibida al muestrear una señal de frecuencia F a una tasa Fs.
%
%  Si el archivo fue generado significativamente por IA (>50%%), incluya
%  este encabezado tal como lo indica el programa del curso (sección 5).
%  Si el aporte fue menor, bastará indicarlo en IA_MANIFEST.txt.

%TDD para frecuencia_percibida.m

% test/test_frecuencia_percibida.m
clear; clc;

% Cargar ruta de la función
script_dir = fileparts(mfilename('fullpath'));
addpath(fullfile(script_dir, '../src'));

fprintf('=========================================================\n');
fprintf('  Testbench: test_frecuencia_percibida (NFR-4 / CON-2)\n');
fprintf('=========================================================\n\n');

Fs_base = 11025; % Frecuencia estándar requerida
Nyquist = Fs_base / 2; % 5512.5 Hz

% Matriz de casos de prueba: {F, Fs, Esperado, Descripción}
tests = {
    % --- Casos estándar ---
    {1000, Fs_base, 1000, 'Tono en banda base (< Fs/2)'},
    {7000, Fs_base, Fs_base - 7000, 'Tono con aliasing (> Fs/2)'},

    % --- Casos borde [NFR-4]: Valores cercanos a cero ---
    {0, Fs_base, 0, 'Cero exacto (0 Hz)'},
    {1e-12, Fs_base, 0, 'Valor extremadamente pequeño positivo (~0 Hz)'},

    % --- Casos borde [NFR-4]: Múltiplos exactos de Fs/2 (Nyquist) ---
    {Nyquist, Fs_base, Nyquist, '1x Fs/2 (Nyquist exacto)'},
    {3 * Nyquist, Fs_base, Nyquist, '3x Fs/2 (3 * Nyquist)'},
    {5 * Nyquist, Fs_base, Nyquist, '5x Fs/2 (5 * Nyquist)'},

    % --- Casos borde [NFR-4]: Múltiplos exactos de Fs ---
    {Fs_base, Fs_base, 0, '1x Fs (Frecuencia igual a Fs)'},
    {2 * Fs_base, Fs_base, 0, '2x Fs (Múltiplo 2 de Fs)'},
    {5 * Fs_base, Fs_base, 0, '5x Fs (Múltiplo 5 de Fs)'},

    % --- Casos con offset respecto a múltiplos de Fs ---
    {Fs_base + 100, Fs_base, 100, 'Fs + 100 Hz'},
    {2 * Fs_base - 100, Fs_base, 100, '2*Fs - 100 Hz'},
    
    % --- Casos con otras Fs estándar permitidas [CON-2] ---
    {1000, 22050, 1000, 'Fs = 22050 Hz (Válida)'},
    {1000, 44100, 1000, 'Fs = 44100 Hz (Válida)'},
    {1000, 48000, 1000, 'Fs = 48000 Hz (Válida)'}
};

exitos = 0;
fallos = 0;
tol = 1e-5;

for i = 1:length(tests)
    t = tests{i};
    F_in     = t{1};
    Fs_in    = t{2};
    esperado = t{3};
    desc     = t{4};
    
    try
        obtenido = frecuencia_percibida(F_in, Fs_in);
        diferencia = abs(obtenido - esperado);
        
        if diferencia < tol
            fprintf('[PASS] Test %2d: %s\n', i, desc);
            fprintf('       (F=%g Hz, Fs=%g Hz) -> Obtenido: %g Hz | Esperado: %g Hz\n\n', ...
                    F_in, Fs_in, obtenido, esperado);
            exitos = exitos + 1;
        else
            fprintf('[FAIL] Test %2d: %s\n', i, desc);
            fprintf('       (F=%g Hz, Fs=%g Hz) -> Obtenido: %g Hz | Esperado: %g Hz\n\n', ...
                    F_in, Fs_in, obtenido, esperado);
            fallos = fallos + 1;
        end
    catch ME
        fprintf('[ERROR] Test %2d: %s\n', i, desc);
        fprintf('        Error inesperado: %s\n\n', ME.message);
        fallos = fallos + 1;
    end
end

% --- Validación de Excepciones ---
fprintf('--- Pruebas de Validación---\n');

% Fs no estándar (debe fallar según CON-2)
try
    frecuencia_percibida(100, 8000);
    fprintf('[FAIL] Test Error 1: No rechazó Fs no estándar (8000 Hz).\n\n');
    fallos = fallos + 1;
catch
    fprintf('[PASS] Test Error 1: Rechazó correctamente Fs no estándar (8000 Hz).\n\n');
    exitos = exitos + 1;
end

% F negativa
try
    frecuencia_percibida(-50, Fs_base);
    fprintf('[FAIL] Test Error 2: No rechazó F negativa.\n\n');
    fallos = fallos + 1;
catch
    fprintf('[PASS] Test Error 2: Rechazó correctamente F negativa.\n\n');
    exitos = exitos + 1;
end

fprintf('=========================================================\n');
fprintf('  Resumen de Pruebas: %d Pasadas | %d Fallidas\n', exitos, fallos);
fprintf('=========================================================\n');