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
%  Propósito: Se le solicitó a la IA la explicación de cómo funciona la convolución teóricamente, posterior a esto se le solicitó hacer una revisión del código realizado manualmente para mejorar las prácticas de programación y legebilidad del código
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


%% Verificación Numérica del Núcleo de Convolución
try
    % Se define las señales pequeñas conocidas
    % x =[1,2,3],  L = 3
    % h =[1,1],     M = 2
    % Resultado esperado analítico de x * h en modo 'full':
    % y(1) = 1*1 = 1
    % y(2) = 1*1 + 2*1 = 3
    % y(3) = 2*1 + 3*1 = 5
    % y(4) = 3*1 = 3
    % Vector esperado: [1, 3, 5, 3] (Longitud: 3 + 2 - 1 = 4)

    x_test =[1,2,3];
    h_test =[1,1];
    y_esperada =[1,3,5,3];

    y_calculada = mi_convolucion(x_test, h_test, 'full', 'zero');

    % Verificaciones estructurales y de contenido
    assert(length(y_calculada) == 4);
    assert(all(y_calculada == y_esperada));

    fprintf("[EXITO] Cálculo numérico exacto en modo 'full' con borde 'zero'.\n");
catch e
    fprintf("[ERROR] Error en el cálculo matemático: %s\n", e.message);
end

rmpath(ruta_src);

