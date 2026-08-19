function [n, y_disc, t_cont, y_cont] = calcula_armonicos(N, k)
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
% CALCULA_ARMONICOS  Calcula las señales discreta y continua del k-ésimo armónico
%
% Uso:
%   [n, y_disc, t_cont, y_cont] = calcula_armonicos(N, k)
%
% Entradas:
%   N - periodo de referencia (entero positivo)
%   k - índice armónico (entero >= 0)
%
% Salidas:
%   n      - vector de índices enteros en [-floor(N/2), floor(3*N/2)]
%   y_disc - muestras de y_k[n] = sen(2*pi*k*n/N), misma longitud que n
%   t_cont - vector de tiempos sobre el mismo rango numérico,
%            con al menos 20 puntos por unidad de n
%   y_cont - muestras de y_k(t) = sen(2*pi*k*t/N), misma longitud que t_cont
%
% Esta función NO debe generar figuras ni escribir archivos.
% Ver FR-5 del enunciado.

% --- Su implementación aquí ---

end
