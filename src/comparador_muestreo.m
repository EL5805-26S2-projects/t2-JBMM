%  Instituto Tecnológico de Costa Rica
%  Escuela de Ingeniería Electrónica
%  EL5805 Procesamiento Digital de Señales — II Semestre 2026
%
%  Autores:
%    Mariano Mora León
%    Jose Barquero Bonilla
%
%  Herramienta de IA generativa: Gemini Flash 3.6
%  Con guía de: Mariano Mora León
%  Propósito: se le pide la generaciion de un script de proposito dual para generar audio y la figura comparativa del aliasing. 
%
%  Si el archivo fue generado significativamente por IA (>50%%), incluya
%  este encabezado tal como lo indica el programa del curso (sección 5).
%  Si el aporte fue menor, bastará indicarlo en IA_MANIFEST.txt.
%
% COMPARADOR_MUESTREO  Genera audios y figura comparativa de aliasing
%
% Parametrizar modificando las tres variables al inicio de este archivo.
% Ver FR-10 del enunciado.

%Variables originales del profe: F_continua, FA y FB se reemplazan por F, Fs y D para permitir la parametrizacion del script.

F = 3500;  % frecuencia del tono en Hz
Fs = 44100; % frecuencia de muestreo en Hz
D = 2;      % duración de la señal en segundos

if ~exist('../audio', 'dir'), mkdir('../audio'); end
if ~exist('../fig',   'dir'), mkdir('../fig');   end

% --- Su implementación aquí ---
%
% 1. Generar y guardar audio/original_FA.wav  (tono a F_continua, muestreado a FA, 2 s)
% 2. Generar y guardar audio/aliaseado_FB.wav (tono a F_continua, muestreado a FB, 2 s)
% 3. Invocar calcula_alias para obtener los vectores
% 4. Graficar t_cont/x_orig, n_disc/FB + x_muestras (stem), t_cont/x_alias
%    con leyenda y ejes rotulados
% 5. Guardar como fig/comparacion.pdf

% src/comparador_muestreo.m
% Script comparador de muestreo (FR-10)

% --- Parametros de Entrada (Variables al inicio del archivo) ---
if ~exist('F', 'var'),  F  = 7000;  end  % Frecuencia del tono (Hz)
if ~exist('Fs', 'var'), Fs = 11025; end  % Frecuencia de muestreo (Hz)
if ~exist('D', 'var'),  D  = 0.005;  end  % Duracion de la senal (segundos)

% --- Asegurar rutas relativas ---
script_dir = fileparts(mfilename('fullpath'));
src_dir   = script_dir;
audio_dir = fullfile(script_dir, '../audio');
fig_dir   = fullfile(script_dir, '../fig');

if ~exist(audio_dir, 'dir'), mkdir(audio_dir); end
if ~exist(fig_dir, 'dir'),   mkdir(fig_dir);   end

addpath(src_dir);

% --- Invocacion de calcula_alias (No se calcula senal fuera de esta llamada) ---
[t_cont, x_orig, x_alias, n, x_n] = calcula_alias(F, Fs, D);

% --- 1. Generacion de Archivos WAV en audio/ ---

% Seleccion de Fs_hat > 2*F dentro de las frecuencias soportadas
Fs_soportadas = [11025, 22050, 32000, 44100, 48000];
indices_validos = find(Fs_soportadas > 2 * F);

if ~isempty(indices_validos)
    Fs_hat = Fs_soportadas(indices_validos(1));
else
    Fs_hat = 48000; % Fs maxima soportada si F es elevada
end

% Generacion de audio original a Fs_hat (sin aliasing)
[~, x_orig_hat, ~, ~, ~] = calcula_alias(F, Fs_hat, D);
audiowrite(fullfile(audio_dir, 'original_Fs.wav'), x_orig_hat, Fs_hat);

% Generacion de audio crudo muestreado a Fs directa
audiowrite(fullfile(audio_dir, 'crudo_Fs.wav'), x_n, Fs);

% Generacion de audio con la frecuencia percibida a Fs
Fp = frecuencia_percibida(F, Fs);
[~, x_alias_audio, ~, ~, ~] = calcula_alias(Fp, Fs, D);
audiowrite(fullfile(audio_dir, 'alias_Fs.wav'), x_alias_audio, Fs);

% --- 2. Generacion y Guardado de Grafico comparacion.pdf en fig/ ---

% Configurar figura en modo invisible para ejecucion silenciosa/ci
fig = figure('visible', 'off');

% Trazo 1: x_orig frente a t_cont (linea delgada continua)
plot(t_cont, x_orig, 'b-', 'LineWidth', 1.0);
hold on;

% Trazo 2: x_alias frente a t_cont (linea delgada punteada/discontinua)
plot(t_cont, x_alias, 'r--', 'LineWidth', 1.2);

% Trazo 3: x_muestras frente a n/Fs (stem)
t_discreto = n / Fs;
stem(t_discreto, x_n, 'k', 'filled', 'LineWidth', 1.0, 'MarkerSize', 4);

hold off;

% Formato del grafico
xlabel('Tiempo [s]');
ylabel('Amplitud');
title(sprintf('Comparacion de Aliasing (F = %g Hz, Fs = %g Hz)', F, Fs));
legend('x\_orig (Tono real)', 'x\_alias (Frecuencia percibida)', 'x\_muestras (n/Fs)', ...
       'Location', 'northeastoutside');
grid on;

% Guardar figura en PDF
pdf_path = fullfile(fig_dir, 'comparacion.pdf');
print(fig, pdf_path, '-dpdf', '-r300');
close(fig);

