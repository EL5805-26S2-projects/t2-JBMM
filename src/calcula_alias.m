function [t_cont, x_orig, n_disc, x_muestras, x_alias] = calcula_alias(F, Fs, D)
%  Instituto Tecnológico de Costa Rica
%  Escuela de Ingeniería Electrónica
%  EL5805 Procesamiento Digital de Señales — II Semestre 2026
%
%  Autores:
%    Mariano Mora León (2023066684)
%    Jose Barquero Bonilla (2023150476)
%
%  Herramienta de IA generativa: Gemini Flash 3.6 
%  Con guía de: Mariano Mora León
%  Propósito: se pide generar una función que genere muestras que coincidan con la señal original y otras que muestren el aliasing temporal. 
%
%  Si el archivo fue generado significativamente por IA (>50%%), incluya
%  este encabezado tal como lo indica el programa del curso (sección 5).
%  Si el aporte fue menor, bastará indicarlo en IA_MANIFEST.txt.
%
% CALCULA_ALIAS  Vectores para la visualización del aliasing temporal
%
% Uso:
%   [t_cont, x_orig, n_disc, x_muestras, x_alias] = calcula_alias(F, Fs, D)
%
% Entradas:
%   F - frecuencia real del tono en Hz
%   Fs - frecuencia de muestreo en Hz
%   D - duración del intervalo de tiempo en segundos
%
% Salidas:
%   t_cont    - vector de tiempos continuos sobre al menos 4/FB segundos,
%               con al menos 20 puntos por periodo de la señal original
%   x_orig    - cos(2*pi*F_continua*t_cont)
%   n_disc    - índices enteros n = 0, 1, ..., floor(T_vis * FB)
%               donde T_vis es la duración del intervalo cubierto por t_cont,
%               de modo que los instantes t = n/FB caigan dentro del intervalo
%   x_muestras - x_orig evaluada en los instantes t = n_disc/FB
%   x_alias   - cos(2*pi*Fp*t_cont), donde Fp = frecuencia_percibida(F_continua, FB)
%
% Esta función NO debe generar figuras ni escribir archivos.
% Ver FR-9 del enunciado.

% --- Su implementación aquí ---


    % 1. Validacion de Entradas (Single Responsibility Principle)
    validar_entradas(F, Fs, D);

    % 2. Obtencion de la frecuencia percibida Fp invocando el modulo previo
    Fp = frecuencia_percibida(F, Fs);

    % 3. Calculo adaptativo del paso de tiempo para t_cont
    %    Muestreo continuo con al menos 20 puntos por muestra de Fs o por periodo de F
    fs_cont = calcular_fs_continua(F, Fs);
    dt = 1 / fs_cont;

    % 4. Generacion del vector de tiempo continuo
    %    Se garantiza cubrir exactamente el intervalo de duracion D
    t_cont = 0:dt:D;

    % 5. Generacion de senales en el dominio del tiempo continuo (emulado)
    x_orig = cos(2 * pi * F * t_cont);
    x_alias = cos(2 * pi * Fp * t_cont);

    % 6. Generacion de muestras discretas a frecuencia Fs
    Ts = 1 / Fs;
    num_muestras = floor(D / Ts) + 1;
    n_disc = 0:(num_muestras - 1);
    t_discreto = n_disc * Ts;
    
    % Filtrar muestras dentro del rango [0, D] por precision flotante
    indices_validos = t_discreto <= (D + 1e-12);
    n_disc = n_disc(indices_validos);
    t_discreto = t_discreto(indices_validos);
    
    x_muestras = cos(2 * pi * F * t_discreto);
end

% --- Funciones Auxiliares (SRP: Responsabilidad Unica) ---

function validar_entradas(F, Fs, D)
    % Valida que las entradas cumplan con las restricciones del dominio
    if F < 0
        error('calcula_alias:FNegativa', 'La frecuencia F debe ser mayor o igual a cero.');
    end
    if D <= 0
        error('calcula_alias:DuracionInvalida', 'La duracion D debe ser un real positivo mayor a cero.');
    end
    % La validacion de Fs estandar la delega implicitamente a frecuencia_percibida, 
    % pero validamos positividad basica
    if Fs <= 0
        error('calcula_alias:FsInvalida', 'La frecuencia de muestreo Fs debe ser positiva.');
    end
end

function fs_cont = calcular_fs_continua(F, Fs)
    % Garantiza al menos 20 puntos por periodo de la frecuencia mas alta
    % o por intervalo de muestra (20 * Fs) para suavidad visual
    puntos_por_muestra_fs = 20 * Fs;
    puntos_por_periodo_f  = 20 * F;
    
    fs_cont = max(puntos_por_muestra_fs, puntos_por_periodo_f);
end
