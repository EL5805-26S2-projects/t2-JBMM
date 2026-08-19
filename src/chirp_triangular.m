function [t, y] = chirp_triangular(Fmin, Fmax, T, D, Fs)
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
% CHIRP_TRIANGULAR  Chirp con frecuencia instantánea triangular entre Fmin y Fmax
%
% Uso:
%   [t, y] = chirp_triangular(Fmin, Fmax, T, D, Fs)
%   [t, y] = chirp_triangular()   % usa valores por defecto
%
% Entradas (valores por defecto):
%   Fmin - frecuencia mínima en Hz          (defecto: 200)
%   Fmax - frecuencia máxima en Hz          (defecto: 5000)
%   T    - periodo de la onda triangular en s (defecto: 1)
%   D    - duración total en s              (defecto: 3)
%   Fs   - frecuencia de muestreo en Hz     (defecto: 11025)
%
% Salidas:
%   t  - vector de tiempos en segundos
%   y  - señal cuya Fi(t) oscila triangularmente entre Fmin y Fmax
%
% La Fi(t) sube linealmente de Fmin a Fmax en T/2 s y baja en los
% siguientes T/2 s, repitiéndose durante D segundos.
% La fase debe ser continua en todo instante (sin chasquidos).
% No invocar chirp() de la Signal Processing Toolbox.
% Ver FR-13, NFR-5, NFR-6 y CON-4 del enunciado.

if nargin < 5, Fs   = 11025; end
if nargin < 4, D    = 3;     end
if nargin < 3, T    = 1;     end
if nargin < 2, Fmax = 5000;  end
if nargin < 1, Fmin = 200;   end

% --- Su implementación aquí ---
% Sugerencia: construya Fi(t) como un vector triangular y luego integre
% la fase con cumsum para garantizar continuidad:
%   phi(t) = 2*pi * cumsum(Fi) / Fs
%   y = cos(phi)

end
