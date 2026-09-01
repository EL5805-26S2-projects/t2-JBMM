function [t, y] = chirp_perceptualmente_lineal(Fmin, Fmax, D, Fs)
%  Instituto Tecnológico de Costa Rica
%  Escuela de Ingeniería Electrónica
%  EL5805 Procesamiento Digital de Señales — II Semestre 2026
%
%  Autores:
%    Mariano Mora León (2023066684)
%    Jose Barquero Bonilla (2023150476)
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

% ------------------------------------------------------------------
% Escala psicoacústica: MEL (fórmula de O'Shaughnessy, 1987)
%   mel(f) = 2595 * log10(1 + f/700)
%   f(mel) = 700 * (10^(mel/2595) - 1)      <- inversa
%
% Se elige la escala mel porque:
%   1) tiene una expresión cerrada e invertible en forma sencilla,
%   2) fue derivada empíricamente a partir de experimentos de igualación
%      de altura tonal (Stevens & Volkmann, 1940), por lo que modela
%      directamente el fenómeno descrito en el enunciado (un salto de
%      100 Hz a 200 Hz se percibe mucho mayor que uno de 4000 Hz a
%      4100 Hz), y
%   3) es un estándar ampliamente usado en procesamiento de audio y
%      reconocimiento de voz.
% Referencia bibliográfica (documentar también en decisiones_ej3.yaml):
%   O'Shaughnessy, D. (1987). Speech Communication: Human and Machine.
%   Addison-Wesley. (fórmula mel de uso común, atribuida originalmente a
%   Stevens, S. S., & Volkmann, J. (1940). The relation of pitch to
%   frequency: A revised scale. The American Journal of Psychology,
%   53(3), 329-353.)
% ------------------------------------------------------------------

N = round(D * Fs);          % número de muestras
t = (0:N-1).' / Fs;         % vector de tiempo, columna

mel  = @(f) 2595 * log10(1 + f/700);
imel = @(m) 700 * (10.^(m/2595) - 1);

mel_min = mel(Fmin);
mel_max = mel(Fmax);

% mel(Fi(t)) lineal en t, de mel_min (t=0) a mel_max (t=D)
mel_t = mel_min + (mel_max - mel_min) * (t / D);

% Frecuencia instantánea deseada (Hz), obtenida invirtiendo la escala mel
Fi = imel(mel_t);

% Integración numérica de la fase mediante suma acumulada (cumsum),
% NO mediante phi(t) = 2*pi*f(t)*t, para evitar el término espurio
% descrito en el enunciado (d/dt[f(t)*t] = f(t) + t*f'(t)) que haría
% que la frecuencia instantánea real no coincida con Fi(t).
%
%   phi(t) = 2*pi * integral_0^t Fi(tau) dtau  ~=  2*pi/Fs * cumsum(Fi)
%
% Esta aproximación garantiza fase continua en todo instante (NFR-7):
% no hay saltos ni "chasquidos", porque phi es la suma acumulada de una
% señal Fi(t) también continua.
phi = (2*pi/Fs) * cumsum(Fi);

y = cos(phi);

% ------------------------------------------------------------------
% Generación automática del .wav en la carpeta audio/ del proyecto.
% La función siempre deja el archivo en disco para que exista tanto si
% se invoca capturando salida ([t, y]) como si se llama sin capturar.
% Esto garantiza que "chirp_lin.wav" quede en la carpeta hermana de src/
% sin depender del directorio de trabajo actual.
scriptDir  = fileparts(mfilename('fullpath'));  % .../proyecto/src
projectDir = fileparts(scriptDir);              % .../proyecto
audioDir   = fullfile(projectDir, 'audio');     % .../proyecto/audio

if ~exist(audioDir, 'dir')
    mkdir(audioDir);
end

outPath = fullfile(audioDir, 'chirp_lin.wav');
audiowrite(outPath, y, Fs);

if nargout == 0
    fprintf('Archivo generado: %s\n', outPath);
end

end