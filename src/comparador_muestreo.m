%  Instituto Tecnológico de Costa Rica
%  Escuela de Ingeniería Electrónica
%  EL5805 Procesamiento Digital de Señales — II Semestre 2026
%
%  Autores:
%    Mariano Mora León (2023066684)
%    Jose Barquero Bonilla (2023150476)
%
%  Herramienta de IA generativa: Gemini Flash 3.6 - Codigo Base (halucino la duracion de los archivos de audio)
%  Correción de IA generativa con Copilot para resolver el problema de duración de los archivos de audio. 
%  Con guía de: Mariano Mora León
%  Propósito: Generación de audios y figura comparativa del aliasing.

% --- 0. Limpieza de variables para evitar contaminación de ejecuciones previas ---
clearvars -except F Fs D;

% --- Parametrización al inicio del archivo (FR-10) ---
if ~exist('F', 'var')  || isempty(F),  F  = 3500;  end  % Frecuencia del tono en Hz
if ~exist('Fs', 'var') || isempty(Fs), Fs = 44100; end  % Frecuencia de muestreo en Hz
if ~exist('D', 'var')  || isempty(D),  D  = 2;     end  % Duración de la señal en segundos

% --- Directorios y Rutas ---
script_dir = fileparts(mfilename('fullpath'));
src_dir   = script_dir;
audio_dir = fullfile(script_dir, '../audio');
fig_dir   = fullfile(script_dir, '../fig');

if ~exist(audio_dir, 'dir'), mkdir(audio_dir); end
if ~exist(fig_dir, 'dir'),   mkdir(fig_dir);   end

addpath(src_dir);

% --- 1. Generación de Archivos WAV en audio/ (Duración exacta D) ---

% Selección de Fs_hat > 2*F dentro de las frecuencias soportadas
Fs_soportadas = [11025, 22050, 32000, 44100, 48000];
indices_validos = find(Fs_soportadas > 2 * F);

if ~isempty(indices_validos)
    Fs_hat = Fs_soportadas(indices_validos(1));
else
    Fs_hat = 48000; % Fs máxima soportada si F es elevada
end

% Generación de audio original a Fs_hat (sin aliasing): se escribe la señal
% muestreada a la tasa de audio, no la versión continua de alta resolución
% usada solo para graficar.
[~, ~, ~, ~, x_orig_audio] = calcula_alias(F, Fs_hat, D);
audiowrite(fullfile(audio_dir, 'original_Fs.wav'), x_orig_audio, Fs_hat);

% Generación de audio crudo muestreado a Fs directamente
[~, ~, ~, ~, x_n_audio] = calcula_alias(F, Fs, D);
audiowrite(fullfile(audio_dir, 'crudo_Fs.wav'), x_n_audio, Fs);

% Generación de audio con la frecuencia percibida a Fs
Fp = frecuencia_percibida(F, Fs);
[~, ~, ~, ~, x_alias_audio] = calcula_alias(Fp, Fs, D);
audiowrite(fullfile(audio_dir, 'alias_Fs.wav'), x_alias_audio, Fs);

% --- 2. Generación del Gráfico comparacion.pdf en fig/ ---

% Ventana de tiempo corta (~4 periodos) para alta legibilidad de ondas
num_periodos_visibles = 4;
if F > 0
    D_grafico = min(D, num_periodos_visibles / F);
else
    D_grafico = min(D, 0.005);
end

% Invocación de calcula_alias exclusivamente para los vectores de la gráfica
[t_cont, x_orig, n_disc, x_muestras, x_alias] = calcula_alias(F, Fs, D_grafico);

% Escalamos a milisegundos (ms) para formatear limpiamente el eje horizontal
t_cont_ms = t_cont * 1000;
t_discreto_ms = (n_disc / Fs) * 1000;

try
    graphics_toolkit('gnuplot');
catch
    % Se conserva el toolkit por defecto si gnuplot no está disponible.
end

fig = figure('visible', 'off');

% Trazo 1: x_orig frente a t_cont_ms (línea continua)
plot(t_cont_ms, x_orig, 'b-', 'LineWidth', 1.2);
hold on;

% Trazo 2: x_alias frente a t_cont_ms (línea discontinua)
plot(t_cont_ms, x_alias, 'r--', 'LineWidth', 1.2);

% Trazo 3: x_muestras frente a n/Fs en ms (stem)
stem(t_discreto_ms, x_muestras, 'k', 'filled', 'LineWidth', 1.0, 'MarkerSize', 4);

hold off;

% Formato del gráfico
xlabel('Tiempo [ms]');
ylabel('Amplitud');
title(sprintf('Comparación de Aliasing (F = %g Hz, Fs = %g Hz)', F, Fs));
legend('x\_orig (Tono real)', 'x\_alias (Frecuencia percibida)', 'x\_muestras (n/Fs)', ...
       'Location', 'northeastoutside');
grid on;
xlim([0, D_grafico * 1000]);
ylim([-1.2, 1.2]);

% Guardar figura en PDF
pdf_path = fullfile(fig_dir, 'comparacion.pdf');
print(fig, pdf_path, '-dpdf', '-r300');
close(fig);