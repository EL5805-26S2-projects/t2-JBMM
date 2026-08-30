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
%  Propósito: Se le solicitó ayuda a la IA en la creación de las pruebas y se verificaron de forma manual haciendo por aparte los casos propuestos para cada escenario
%
%  Si el archivo fue generado significativamente por IA (>50%%), incluya
%  este encabezado tal como lo indica el programa del curso (sección 5).
%  Si el aporte fue menor, bastará indicarlo en IA_MANIFEST.txt.
%
% Test para el archivo mi_convolucion

clear; clc;

ruta_actual = fileparts(mfilename('fullpath'));
ruta_src = fullfile(ruta_actual, '..', 'src');
addpath(ruta_src);

fprintf("INICIANDO PRUEBAS\n");


%% Verificación de validaciones
try
    y = mi_convolucion([1 2], [1], 'a', 'zero');
    fprintf("[ERROR] Permitió un modo de salida inválido.\n"); errores_detectados++;
catch e
    fprintf("[EXITO] Validación de modo capturada perfectamente.\n");
end

try
    y = mi_convolucion([1 2], [1], 'full', 'a');
    fprintf("[ERROR] Permitió un tipo de borde inválido.\n"); errores_detectados++;
catch e
    fprintf("[EXITO] Validación de borde capturada perfectamente.\n");
end

x_test =[1,2,3];
h_test =[1,1];

% Verificación Numérica del Núcleo de Convolución (para todos los casos de bordes y modos posibles)

fprintf("\nPRUEBA MODO 'full'\n");

% Prueba para borde 'zero' con modo 'full'
try
    y_esp_zero =[1,3,5,3];
    y_calc = mi_convolucion(x_test, h_test, 'full', 'zero');

    % Verificaciones estructurales y de contenido
    assert(length(y_calc) == length(y_esp_zero));
    assert(all(y_calc == y_esp_zero));

    fprintf("[EXITO] Borde 'zero' verificado con éxito.\n");
catch e
    fprintf("[ERROR] Error en borde 'zero': %s\n", e.message);
end

% Prueba para borde 'replicate' con modo 'full'
try
    y_esp_rep =[2, 3, 5, 6];
    y_calc = mi_convolucion(x_test, h_test, 'full', 'replicate');

    assert(length(y_calc) == length(y_esp_rep));
    assert(all(y_calc == y_esp_rep));
    fprintf("[EXITO] Borde 'replicate' verificado con éxito.\n");
catch e
    fprintf("[ERROR] Error en borde 'replicate': %s\n", e.message);
end

% Prueba para borde 'reflect' con modo 'full'
try
    y_esp_ref =[3, 3, 5, 5];
    y_calc = mi_convolucion(x_test, h_test, 'full', 'reflect');

    assert(length(y_calc) == length(y_esp_ref));
    assert(all(y_calc == y_esp_ref));
    fprintf("[EXITO] Borde 'reflect' verificado con éxito.\n");
catch e
    fprintf("[ERROR] Error en borde 'reflect': %s\n", e.message);
end

% Prueba para borde 'circular' con modo 'full'
try
    y_esp_circ =[4, 3, 5, 4];
    y_calc = mi_convolucion(x_test, h_test, 'full', 'circular');

    assert(length(y_calc) == length(y_esp_circ));
    assert(all(y_calc == y_esp_circ));
    fprintf("[EXITO] Borde 'circular' verificado con éxito.\n");
catch e
    fprintf("[ERROR] Error en borde 'circular': %s\n", e.message);
end

fprintf("\nPRUEBA MODO 'same'\n");

% Prueba para borde 'zero' con modo 'same'
try
    y_esp_zero =[3,5,3];
    y_calc = mi_convolucion(x_test, h_test, 'same', 'zero');

    % Verificaciones estructurales y de contenido
    assert(length(y_calc) == length(y_esp_zero));
    assert(all(y_calc == y_esp_zero));

    fprintf("[EXITO] Borde 'zero' verificado con éxito.\n");
catch e
    fprintf("[ERROR] Error en borde 'zero': %s\n", e.message);
end

% Prueba para borde 'replicate' con modo 'same'
try
    y_esp_rep =[3, 5, 6];
    y_calc = mi_convolucion(x_test, h_test, 'same', 'replicate');

    assert(length(y_calc) == length(y_esp_rep));
    assert(all(y_calc == y_esp_rep));
    fprintf("[EXITO] Borde 'replicate' verificado con éxito.\n");
catch e
    fprintf("[ERROR] Error en borde 'replicate': %s\n", e.message);
end

% Prueba para borde 'reflect' con modo 'same'
try
    y_esp_ref =[3, 5, 5];
    y_calc = mi_convolucion(x_test, h_test, 'same', 'reflect');

    assert(length(y_calc) == length(y_esp_ref));
    assert(all(y_calc == y_esp_ref));
    fprintf("[EXITO] Borde 'reflect' verificado con éxito.\n");
catch e
    fprintf("[ERROR] Error en borde 'reflect': %s\n", e.message);
end

% Prueba para borde 'circular' con modo 'same'
try
    y_esp_circ =[3, 5, 4];
    y_calc = mi_convolucion(x_test, h_test, 'same', 'circular');

    assert(length(y_calc) == length(y_esp_circ));
    assert(all(y_calc == y_esp_circ));
    fprintf("[EXITO] Borde 'circular' verificado con éxito.\n");
catch e
    fprintf("[ERROR] Error en borde 'circular': %s\n", e.message);
end

fprintf("\nPRUEBA MODO 'valid'\n");

% Prueba para borde 'zero' con modo 'valid'
try
    y_esp_zero =[3,5];
    y_calc = mi_convolucion(x_test, h_test, 'valid', 'zero');

    % Verificaciones estructurales y de contenido
    assert(length(y_calc) == length(y_esp_zero));
    assert(all(y_calc == y_esp_zero));

    fprintf("[EXITO] Borde 'zero' verificado con éxito.\n");
catch e
    fprintf("[ERROR] Error en borde 'zero': %s\n", e.message);
end

% Prueba para borde 'replicate' con modo 'valid'
try
    y_esp_rep =[3, 5];
    y_calc = mi_convolucion(x_test, h_test, 'valid', 'replicate');

    assert(length(y_calc) == length(y_esp_rep));
    assert(all(y_calc == y_esp_rep));
    fprintf("[EXITO] Borde 'replicate' verificado con éxito.\n");
catch e
    fprintf("[ERROR] Error en borde 'replicate': %s\n", e.message);
end

% Prueba para borde 'reflect' con modo 'same'
try
    y_esp_ref =[3, 5];
    y_calc = mi_convolucion(x_test, h_test, 'valid', 'reflect');

    assert(length(y_calc) == length(y_esp_ref));
    assert(all(y_calc == y_esp_ref));
    fprintf("[EXITO] Borde 'reflect' verificado con éxito.\n");
catch e
    fprintf("[ERROR] Error en borde 'reflect': %s\n", e.message);
end

% Prueba para borde 'circular' con modo 'valid'
try
    y_esp_circ =[3, 5];
    y_calc = mi_convolucion(x_test, h_test, 'valid', 'circular');

    assert(length(y_calc) == length(y_esp_circ));
    assert(all(y_calc == y_esp_circ));
    fprintf("[EXITO] Borde 'circular' verificado con éxito.\n");
catch e
    fprintf("[ERROR] Error en borde 'circular': %s\n", e.message);
end

% Prueba filtro más grande que señal
try
  x_corto = [1,1];
  h_largo = [1,2,3];
  y_calc = mi_convolucion(x_corto, h_largo, 'valid', 'zero');
  assert(isempty(y_calc));
  fprintf("[EXITO] Caso especial M > L retorna vacío \n");
catch e
  fprintf("[ERROR] Error en caso M > L: %s\n", e.message);
end


rmpath(ruta_src);

