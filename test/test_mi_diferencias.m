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
%  Propósito: Se utilizó al herramienta IA para la generación del código de pruebas, para posteriormente de forma manual revisar los resultados obtenidos y verificar que sí están correctos

clear; clc;

% Enrutamiento dinámico hacia la carpeta src
ruta_actual = fileparts(mfilename('fullpath'));
ruta_src = fullfile(ruta_actual, '..', 'src');
addpath(ruta_src);

fprintf("INICIANDO PRUEBAS UNITARIAS: mi_diferencias\n");

%PRUEBA 1: Validación del Mensaje de Error (a_1 == 0)
try
    fprintf("Ejecutando Prueba 1: Validación de a(1) != 0...\n");
    % Forzar un coeficiente a(1) igual a cero, lo cual es matemáticamente inválido
    y = mi_diferencias([1, 1], [0, 0.5, 0.2], [1, 2, 3]);
    fprintf("[FALLÓ] Permitió a(1) = 0 sin lanzar un error controlado.\n\n");
catch e
    fprintf("[EXITO] Mensaje de error capturado correctamente: '%s'\n\n", strtrim(e.message));
end


%PRUEBA 2: Caso de Prueba Pequeño (Filtro IIR de 2do Orden)
try
    fprintf("Ejecutando Prueba 2: Caso Pequeño (Dimensión y estabilidad)...\n");

    b_peq = [0.0976, 0.1953, 0.0976];
    a_peq = [1.0000, -0.9428, 0.3333];
    x_peq = [1, 2, 3, 2, 1];

    y_calc = mi_diferencias(b_peq, a_peq, x_peq);

    % Verificar restricción: la salida debe medir lo mismo que la entrada
    assert(length(y_calc) == length(x_peq));

    % Verificar contra la función filter nativa de Octave
        % NOTA JOSE BARQUERO: en el pdf no se solicita hacer esto, pero por sanidad se hace la comparación para ver si la implementación es casi exacta con la función de octave
    y_ref = filter(b_peq, a_peq, x_peq);
    assert(norm(y_calc - y_ref, Inf) < 1e-12);

    fprintf("[EXITO] Prueba 2 pasada: Salida acoplada al tamaño de x y numéricamente correcta.\n\n");
catch e
    fprintf("[ERROR] Falló la Prueba 2 (Caso pequeño): %s\n\n", e.message);
end

%PRUEBA 3: Caso Grande y Correctitud Numérica Exigida
try
    fprintf("Ejecutando Prueba 3: Correctitud Numérica Estricta frente a filter()...\n");

    % Generar señal de entrada extensa con decimales aleatorios
    randn('seed', 123);
    x_gde = randn(1, 500); % Entrada masiva de 500 muestras

    b_gde = [0.0048, 0.0193, 0.0289, 0.0193, 0.0048];
    a_gde = [1.0000, -2.3695, 2.3140, -1.0547, 0.1874];

    % Cálculos de simulación
    y_calc = mi_diferencias(b_gde, a_gde, x_gde);
    y_ref  = filter(b_gde, a_gde, x_gde);

    % Aplicación rigurosa de la tolerancia
    % ||y - yref||_inf <= 10^-10 * ||x||_1
    % NOTA JOSE BARQUERO: en el pdf no se solicita hacer esto, pero por sanidad se hace la comparación para ver si la implementación es casi exacta con la función de octave
    error_maximo = norm(y_calc - y_ref, Inf);
    tolerancia_limite = 1e-10 * norm(x_gde, 1);

    fprintf("   > Error máximo absoluto medido: %e\n", error_maximo);
    fprintf("   > Tolerancia máxima permitida: %e\n", tolerancia_limite);

    % Asegurar cumplimiento
    assert(error_maximo <= tolerancia_limite);
    fprintf("[EXITO] Prueba 3 pasada: El algoritmo cumple con la tolerancia de precisión exigida.\n\n");
catch e
    fprintf("[ERROR] Falló la Prueba 3 (Correctitud numérica): %s\n\n", e.message);
end


% Limpieza del path
rmpath(ruta_src);

