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
%  Propósito: Se utilizó la herramienta para la generación del código de pruebas y se verificó manualmente que tanto el código como resultados, estuviera correcto

clear; clc;

% Añadir la carpeta 'src' al path de Octave
ruta_actual = fileparts(mfilename('fullpath'));
ruta_src = fullfile(ruta_actual, '..', 'src');
addpath(ruta_src);

fprintf("INICIANDO PRUEBAS UNITARIAS: filtro_gaussiano\n");

errores_detectados = 0;
tolerancia_punto_flotante = 1e-14;

% PRUEBA 1: Verificación de Parámetro por Defecto (M = 31)
try
    fprintf("Ejecutando Prueba 1: Invocación sin argumentos (Tamaño por defecto)...\n");

    % Se llama a la función sin pasarle ningún parámetro
    h_def = filtro_gaussiano();

    % Verificar longitud esperada de 31 elementos
    assert(length(h_def) == 31);

    % Verificar que la respuesta en CC sea unitaria (suma de coeficientes == 1)
    suma_coeficientes = sum(h_def);
    assert(abs(suma_coeficientes - 1.0) < tolerancia_punto_flotante);

    % Verificar simetría perfecta de la campana de Gauss
    % El reflejo del vector debe ser idéntico al vector original
    assert(all(abs(h_def - fliplr(h_def)) < tolerancia_punto_flotante));

    fprintf("[EXITO] Prueba 1 pasada: Longitud de 31 muestras, ganancia unitaria y simetría perfectas.\n\n");
catch e
    fprintf("[ERROR] Falló la Prueba 1 (Por defecto): %s\n\n", e.message);
end


% PRUEBA 2: Caso de Tamaño Pequeño (M = 5)
try
    M_peq = 5;
    fprintf("Ejecutando Prueba 2: Tamaño Pequeño (M = %d muestras)...\n", M_peq);

    h_peq = filtro_gaussiano(M_peq);

    % Verificar longitud
    assert(length(h_peq) == M_peq);

    % Verificar ganancia unitaria en CC
    assert(abs(sum(h_peq) - 1.0) < tolerancia_punto_flotante);

    % Verificar que el coeficiente central sea el valor máximo absoluto
    % Para M = 5, el centro es la posición (5+1)/2 = 3
    [valor_max, indice_max] = max(h_peq);
    assert(indice_max == 3);

    fprintf("[EXITO] Prueba 2 pasada: Filtro de %d muestras centrado en el tap 3 de ganancia unitaria.\n\n", M_peq);
catch e
    fprintf("[ERROR] Falló la Prueba 2 (Tamaño pequeño): %s\n\n", e.message);
end


% PRUEBA 3: Caso de Tamaño Grande (M = 151)
try
    M_gde = 151;
    fprintf("Ejecutando Prueba 3: Tamaño Grande (M = %d muestras)...\n", M_gde);

    h_gde = filtro_gaussiano(M_gde);

    % Verificar longitud
    assert(length(h_gde) == M_gde);

    % Verificar ganancia unitaria en CC
    assert(abs(sum(h_gde) - 1.0) < tolerancia_punto_flotante);

    % Verificar simetría de espejo de extremo a extremo
    assert(all(abs(h_gde - fliplr(h_gde)) < tolerancia_punto_flotante));

    % Verificar decaimiento asintótico correcto (los extremos deben ser los valores más bajos)
    assert(h_gde(1) < h_gde(2) && h_gde(end) < h_gde(end-1));

    fprintf("[EXITO] Prueba 3 pasada: Estabilidad de punto flotante confirmada para filtros masivos.\n\n");
catch e
    fprintf("[ERROR] Falló la Prueba 3 (Tamaño grande): %s\n\n", e.message);
end


% Limpieza del path al finalizar
rmpath(ruta_src);

