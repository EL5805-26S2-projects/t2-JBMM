function [t_cont, x_orig, n_disc, x_muestras, x_alias] = calcula_alias(F_continua, FA, FB)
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
% CALCULA_ALIAS  Vectores para la visualización del aliasing temporal
%
% Uso:
%   [t_cont, x_orig, n_disc, x_muestras, x_alias] = calcula_alias(F_continua, FA, FB)
%
% Entradas:
%   F_continua - frecuencia real del tono en Hz
%   FA         - frecuencia de muestreo alta en Hz (FA > FB)
%   FB         - frecuencia de muestreo baja en Hz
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

end
