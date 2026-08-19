function [t, y] = suma_armonicos(F0, indices, amplitudes, Fs, D)
%  Instituto Tecnológico de Costa Rica
%  Escuela de Ingeniería Electrónica
%  EL5805 Procesamiento Digital de Señales — II Semestre 2026
%
%  Autores:
%    Nombre 1 (carné)
%    Nombre 2 (carné)
%
%  Herramienta de IA generativa: <nombre y versión, p.ej. Claude Sonnet 4.6>
%  Con guía de: <nombre del estudiante que dirigió el uso>
%  Propósito: <qué se le pidió y qué se modificó manualmente>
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

end
