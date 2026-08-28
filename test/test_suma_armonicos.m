%  Instituto Tecnológico de Costa Rica
%  Escuela de Ingeniería Electrónica
%  EL5805 Procesamiento Digital de Señales — II Semestre 2026
%
%  Autores:
%    Jose Bernardo Barquero Bonilla (2023150476)
%    Mariano Mora Leon (2023066684)
%
%  Herramienta de IA generativa: Gemini Notebook Gemini 3.5
%  Con guía de: Jose Bernardo Barquero Bonilla
%  Propósito: Se utilizó esta IA para la revisión de la sintaxis del código realizado y también de mejoras del código usando buenas prácticas
%
%  Si el archivo fue generado significativamente por IA (>50%%), incluya
%  este encabezado tal como lo indica el programa del curso (sección 5).
%  Si el aporte fue menor, bastará indicarlo en IA_MANIFEST.txt.
%
% Test para la función suma_armonicos
%
% SUMA_ARMONICOS  Genera una suma de armónicos de F0 en tiempo continuo muestreado
%

clear;

% Añadir la carpeta 'src' al path de Octave
ruta_actual = fileparts(mfilename('fullpath'));
ruta_src = fullfile(ruta_actual, '..', 'src');
addpath(ruta_src);

fprintf("Iniciando pruebas unitarias: suma_armonicos\n");

%%  BLOQUE 1: PRUEBAS DE CONDICIONES DE ERROR
fprintf("BLOQUE 1: Verificación de Restricciones y Errores\n");

% Error 1: Fs negativa o cero
try
    [~, ~] = suma_armonicos(100, [1], [1], 0, 1);
    fprintf("[FALLO] Permitió Fs = 0 sin lanzar error.\n");
catch e
    fprintf("[EXITO] Error Fs atrapado: '%s'\n", strtrim(e.message));
end

% Error 2: Duración D negativa o cero
try
    [~, ~] = suma_armonicos(100, [1], [1], 1000, -0.5);
    fprintf("[FALLO] Permitió Duración negativa sin lanzar error.\n");
catch e
    fprintf("[EXITO] Error Duración atrapado: '%s'\n", strtrim(e.message));
end

% Error 3: F0 negativa
try
    [~, ~] = suma_armonicos(-10, [1], [1], 1000, 1);
    fprintf("[FALLO] Permitió F0 negativa sin lanzar error.\n");
catch e
    fprintf("[EXITO] Error F0 atrapado: '%s'\n", strtrim(e.message));
end

% Error 4: Tamaños incompatibles entre índices y amplitudes
try
    [~, ~] = suma_armonicos(50, [1,2], [1], 1000, 1);
    fprintf("[FALLO] Permitió vectores de diferente longitud sin lanzar error.\n");
catch e
    fprintf("[EXITO] Error Longitud de vectores atrapado: '%s'\n", strtrim(e.message));
end

% Error 5: Violación del Criterio de Nyquist (Aliasing)
try
    % Fmax = 6 * 100 = 600 Hz. El límite es Fs/2 = 500 Hz
    % Debería fallar.
    [~, ~] = suma_armonicos(100, [6], [1], 1000, 1);
    fprintf("[FALLO] Permitió aliasing (Nyquist) sin lanzar error.\n");
catch e
    fprintf("[EXITO] Error Nyquist (Aliasing) atrapado: '%s'\n", strtrim(e.message));
end


%%  BLOQUE 2: CASOS EXTENSOS (Validación matemática y estructural)
fprintf("\nBLOQUE 2: Pruebas con Vectores Extensos\n");

%% Caso Extenso A: Muchos armónicos, duración estándar
try
    F0 = 5;                        % 5 Hz
    indices = 1:2:19;              % [1, 3, 5, ..., 19] (10 armónicos)
    amplitudes = 4 ./ (pi * indices); % Amplitudes decrecientes
    Fs = 1000;                     % 1000 Hz
    D = 2.5;                       % 2.5 segundos de duración

    [t, y] = suma_armonicos(F0, indices, amplitudes, Fs, D);

    % Verificaciones estructurales
    tamano_esperado = round(D * Fs); % 2500 muestras
    assert(length(t) == tamano_esperado);
    assert(length(y) == tamano_esperado);

    % Verificación de precisión: a t=0, la suma de senos debe ser matemáticamente 0
    assert(abs(y(1)) < 1e-12);

    fprintf("[EXITO] Caso Extenso A, (%d muestras)\n", tamano_esperado);
catch e
    fprintf("[FALLO] Caso Extenso A falló de forma inesperada: %s\n", e.message);
end


%% Caso Extenso B: Muestras masivas
% Simulación de 5 segundos
try
    F0 = 440;                      % 440 Hz
    indices = [1, 2, 3];               % Fundamental y dos armónicos
    amplitudes = [1.0, 0.5, 0.2];
    Fs = 44100;                    % Frecuencia de muestreo
    D = 5.0;                       % 5 segundos

    [t, y] = suma_armonicos(F0, indices, amplitudes, Fs, D);

    tamano_esperado = round(D * Fs); % 220,500 muestras en total
    assert(length(t) == tamano_esperado);
    assert(length(y) == tamano_esperado);

    % Verificar que el paso de tiempo sea exactamente el período de muestreo (Ts)
    Ts_calculado = t(2) - t(1);
    assert(abs(Ts_calculado - (1/Fs)) < 1e-15);

    fprintf("[EXITO] Caso Extenso B: Señal masiva (%d muestras procesadas)\n", tamano_esperado);
catch e
    fprintf("[FALLO] Caso Extenso B falló de forma inesperada: %s\n", e.message);
end

rmpath(ruta_src);
