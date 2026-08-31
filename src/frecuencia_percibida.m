function Fp = frecuencia_percibida(F, Fs)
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
%  Propósito: generar la función frecuencia_percibida para calcular la frecuencia percibida al muestrear una señal de frecuencia F a una tasa Fs, considerando casos borde y validaciones de entrada.
%
%  Si el archivo fue generado significativamente por IA (>50%%), incluya
%  este encabezado tal como lo indica el programa del curso (sección 5).
%  Si el aporte fue menor, bastará indicarlo en IA_MANIFEST.txt.
%
% FRECUENCIA_PERCIBIDA  Frecuencia percibida al muestrear F a tasa Fs
%
% Uso:
%   Fp = frecuencia_percibida(F, Fs)
%
% Entradas:
%   F  - frecuencia real del tono en Hz (real positivo)
%   Fs - frecuencia de muestreo en Hz (real positivo)
%
% Salidas:
%   Fp - frecuencia percibida en el rango [0, Fs/2] en Hz
%
% Ver FR-8 y NFR-3 del enunciado.
% Los casos borde (F=0, F=Fs/2, F=Fs, múltiplos exactos) deben
% documentarse en decisiones_ej2.yaml.

% --- Su implementación aquí ---

% FRECUENCIA_PERCIBIDA Calcula la frecuencia percibida en [0, Fs/2]
    %
    % Requisitos contemplados:
    %   [NFR-4] Manejo robusto de casos borde con tolerancia epsilon para imprecisiones
    %           de punto flotante.

    tol = 1e-6; %Error de tolerancia para comparaciones de punto flotante
    
    % 1. Validación de F
    if F < 0
        error('frecuencia_percibida:FNegativa', 'F debe ser un real no negativo.');
    end

    % 2. Manejo de valores extremadamente pequeños cercanos a cero [NFR-4] (ver decisiones_ej2.yaml)
    if F < tol
        Fp = 0;
        return;
    end

    % 3. Mapeo al intervalo [0, Fs) usando mod
    F_mod = mod(F, Fs);

    % Ajuste por precisión flotante cuando F es múltiplo exacto de Fs
    if abs(F_mod - Fs) < tol || abs(F_mod) < tol
        F_mod = 0;
    end

    % 4. Plegado (folding) al rango [0, Fs/2]
    Nyquist = Fs / 2;
    
    if abs(F_mod - Nyquist) < tol
        % Caso borde: múltiplo de Fs/2 (Nyquist)
        Fp = Nyquist;
    elseif F_mod > Nyquist
        Fp = Fs - F_mod;
    else
        Fp = F_mod;
    end

end
