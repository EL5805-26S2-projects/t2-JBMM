function [t, y] = chirp_perceptualmente_lineal(Fmin, Fmax, D, Fs)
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
% CHIRP_PERCEPTUALMENTE_LINEAL  Chirp con cambio de altura uniforme según el oído
%
% Uso:
%   [t, y] = chirp_perceptualmente_lineal(Fmin, Fmax, D, Fs)
%   [t, y] = chirp_perceptualmente_lineal()   % usa valores por defecto
%
% Entradas (valores por defecto):
%   Fmin - frecuencia inicial en Hz         (defecto: 200)
%   Fmax - frecuencia final en Hz           (defecto: 5000)
%   D    - duración en s                    (defecto: 3)
%   Fs   - frecuencia de muestreo en Hz     (defecto: 11025)
%
% Salidas:
%   t  - vector de tiempos en segundos
%   y  - señal cuya frecuencia instantánea recorre [Fmin, Fmax] de modo
%        que el cambio de altura percibida sea uniforme en el tiempo
%
% La escala psicoacústica utilizada debe documentarse en decisiones_ej3.yaml
% junto con la referencia bibliográfica.
% No invocar chirp() de la Signal Processing Toolbox.
% Ver FR-14, NFR-5, NFR-6 y CON-4 del enunciado.

if nargin < 4, Fs   = 11025; end
if nargin < 3, D    = 3;     end
if nargin < 2, Fmax = 5000;  end
if nargin < 1, Fmin = 200;   end

% --- Su implementación aquí ---
% Investigue una escala psicoacústica (mel, bark, ERB, log-octava, etc.)
% y diseñe Fi(t) tal que la escala elegida aplicada a Fi(t) sea lineal en t.
% Luego integre la fase con cumsum.

end
