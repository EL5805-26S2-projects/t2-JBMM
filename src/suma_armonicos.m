function [t, y] = suma_armonicos(F0, indices, amplitudes, Fs, D)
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
% SUMA_ARMONICOS  Genera una suma de armónicos de F0 en tiempo continuo muestreado
%
% Uso:
%   [t, y] = suma_armonicos(F0, indices, amplitudes, Fs, D)
%
% Entradas:
%   F0         - frecuencia fundamental en Hz
%   indices    - vector de enteros positivos (múltiplos de F0 a incluir)
%   amplitudes - vector de amplitudes, misma longitud que indices
%   Fs         - frecuencia de muestreo en Hz
%   D          - duración en segundos
%
% Salidas:
%   t  - vector de tiempos en segundos (1 x round(D*Fs))
%   y  - vector de muestras de y(t) = sum_i A_i * sen(2*pi*i*F0*t)
%
% Ver FR-2 del enunciado.

% --- Su implementación aquí ---

% Verificaciones de todos los parámetros y condiciones que se deben cumplir
  if ~(Fs>0)
    error("El valor de Fs debe ser un valor positivo");
  end
  if ~(D>0)
    error("El valor de D debe ser un valor positivo");
  end
  if ~(F0>=0)
    error("El valor de F0 debe ser un valor mayor o igual a cero");
  end
  if ~(length(indices)==length(amplitudes))
    error("El vector de índices debe tener el mismo tamaño que el vector de amplitudes");
  end
  if ~(max(indices)*F0<Fs/2)
    error("Se debe cumplir el criterio de Nyquist para evitar aliasing");
  end

  % Cálculos intermedios necesarios
  num_muestras = round(D*Fs);
  num_armonicos = length(indices);
  % Obtención del vector del tiempo usando la conversión de Hz a segundos
  t = (0:num_muestras-1)/Fs;
  % Inicialización del vector de salida en cero
  y = zeros(1,num_muestras);

  % Ciclo for para el cálculo solicitado de y
  for p=1:num_armonicos
    i = indices(p);
    A_i = amplitudes(p);
    % Cálculo de la sumatoria para la salida y
    y = y+A_i*sin(2*pi*i*F0*t);

  end

end
