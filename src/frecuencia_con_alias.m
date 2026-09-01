%  Instituto Tecnológico de Costa Rica
%  Escuela de Ingeniería Electrónica
%  EL5805 Procesamiento Digital de Señales — II Semestre 2026
%
%  Autores:
%    Mariano Mora León (2023066684)
%    Jose Barquero Bonilla (2023150476)
%
%  Archivo: src/frecuencia_con_alias.m
%  Propósito: Búsqueda de la menor frecuencia hertziana F que cumpla con
%             el requerimiento [FR-11], la restricción [CON-2] y la tolerancia [NFR-3].
%
%  Principios SOLID aplicados:
%  - Single Responsibility Principle (SRP): Modularización en funciones con un
%    único propósito (validar estándar, verificar candidatos en Hz, calcular alias).
%  - Open/Closed Principle (OCP): Algoritmo de resolución analítico desacoplado de la
%    lógica de validaciones de dominio.

function F = frecuencia_con_alias(FA, FB, r)
% FRECUENCIA_CON_ALIAS Encuentra la menor frecuencia F tal que:
%   1. F < FA / 2  (Sin aliasing al muestrear a FA)
%   2. F > FB / 2  (Con aliasing al muestrear a FB)
%   3. |alias_B(F) - (F / r)| <= 10^-6 Hz  (Tolerancia numérica según NFR-3)
%
% Restricción [CON-2]: FA y FB deben pertenecer a las frecuencias estándar:
%   {11025, 22050, 32000, 44100, 48000} Hz, con FA > FB > 0 y r > 1.

    % Tolerancia numérica estricta definida por [NFR-3]
    TOL_HZ = 1e-6; % Tolerancia en Hertz (Hz)

    % --- Paso 1: Validar Restricción CON-2 y Precondiciones de Entrada ---
    if ~validar_entradas_con2(FA, FB, r)
        F = NaN;
        return;
    end

    % --- Paso 2: Búsqueda Sistemática de la Menor Frecuencia Candidata ---
    % Para F > FB/2, la relación F / alias = r implica: alias = F / r
    %
    % Analizando la simetría del aliasing por índice k >= 1:
    % Pendiente Positiva: F = k * FB + alias  => F_pos = (k * FB) / (1 - 1/r)
    % Pendiente Negativa: F = k * FB - alias  => F_neg = (k * FB) / (1 + 1/r)

    candidatos = [];

    % Determinamos un límite para el índice de doblado k basado en FA / 2
    max_k = ceil((FA / 2) / FB) + 2;

    for k = 1:max_k
        % Candidato caso negativo (doblado descendente)
        F_neg = (k * FB) / (1 + (1 / r));
        if es_candidato_valido(F_neg, FA, FB, r, TOL_HZ)
            candidatos(end + 1) = F_neg;
        end

        % Candidato caso positivo (doblado ascendente)
        F_pos = (k * FB) / (1 - (1 / r));
        if es_candidato_valido(F_pos, FA, FB, r, TOL_HZ)
            candidatos(end + 1) = F_pos;
        end
    end

    % --- Paso 3: Selección de la Menor Frecuencia F ---
    if isempty(candidatos)
        F = NaN;
    else
        F = min(candidatos);
    end
end

% =========================================================================
% Funciones Auxiliares (Modularización SRP)
% =========================================================================

function es_valido = validar_entradas_con2(FA, FB, r)
    % Cumplimiento de Restricción [CON-2]: Frecuencias de Muestreo Estándar
    Fs_estandar = [11025, 22050, 32000, 44100, 48000];
    
    es_FA_std = any(abs(Fs_estandar - FA) < 1e-3);
    es_FB_std = any(abs(Fs_estandar - FB) < 1e-3);
    
    if ~es_FA_std || ~es_FB_std
        es_valido = false;
        return;
    end

    % Precondiciones del requerimiento [FR-11]: FA > FB > 0 y r > 1
    if FA <= FB || FB <= 0 || r <= 1
        es_valido = false;
        return;
    end

    es_valido = true;
end

function es_valido = es_candidato_valido(F, FA, FB, r, tol_hz)
    % Condición 1: F < FA / 2
    cond1 = (F < (FA / 2) - tol_hz);
    
    % Condición 2: F > FB / 2
    cond2 = (F > (FB / 2) + tol_hz);
    
    if ~(cond1 && cond2)
        es_valido = false;
        return;
    end

    % Condición 3 [FR-11] & [NFR-3]:
    % Evaluación de error de alias en Hertz (Hz) con respecto a 10^-6 Hz o inferior
    alias_calc = calcular_alias(F, FB);
    alias_esperado = F / r;
    
    error_alias_hz = abs(alias_calc - alias_esperado);
    cond3 = (error_alias_hz <= tol_hz);

    es_valido = cond1 && cond2 && cond3;
end

function alias = calcular_alias(F, Fs)
    % Cálculo exacto de la frecuencia percibida (alias) en el rango [0, Fs/2]
    alias = abs(mod(F + Fs/2, Fs) - Fs/2);
end