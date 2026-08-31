%  Instituto Tecnológico de Costa Rica
%  Escuela de Ingeniería Electrónica
%  EL5805 Procesamiento Digital de Señales — II Semestre 2026
%
%  Autores:
%    Jose Bernardo Barquero Bonilla (2023150476)
%    Mariano Mora Leon (2023066684)
%
%  Herramienta de IA generativa: Gemini 3.5
%  Con guía de: Jose Bernardo Barquero Bonilla
%  Propósito: Se le solicitó a la IA la generación de las gráficas donde se verificó manualmente que se cumple lo solicitado por el requerimiento
%
%  Si el archivo fue generado significativamente por IA (>50%%), incluya
%  este encabezado tal como lo indica el programa del curso (sección 5).
%  Si el aporte fue menor, bastará indicarlo en IA_MANIFEST.txt.
%
% VISUALIZA_BORDES  Compara visualmente y auditivamente los cuatro modos de borde
%
% Parametrizar modificando M al inicio de este archivo.
% Ver FR-18 del enunciado.

M = 31;  % longitud del filtro gaussiano

% Gestión dinámica de rutas portables
path_actual = fileparts(mfilename('fullpath'));
directorio_fig = fullfile(path_actual, '..', 'fig');
directorio_audio = fullfile(path_actual, '..', 'audio');

if ~exist('../audio', 'dir'), mkdir('../audio'); end
if ~exist('../fig',   'dir'), mkdir('../fig');   end

% --- Su implementación aquí ---
%
% 1. Obtener el filtro: h = filtro_gaussiano(M)

h = filtro_gaussiano(M);

% 2. Obtener la señal de prueba: tomar las primeras 2000 muestras
%    de chirp_triangular con sus valores por defecto
%      [~, x_full] = chirp_triangular();
%      x = x_full(1:2000);

[~,x_full] = chirp_triangular();
x = x_full(1:2000);
L = length(x);

% 3. Generar fig/bordes.pdf con 4 subgráficas (una por borde):
%    Para cada borde en {'zero','replicate','reflect','circular'}:
%      - y = mi_convolucion(x, h, 'same', borde)
%      - Graficar y con línea continua
%      - Graficar x desplazada verticalmente en 1.5*max(abs(x)) con línea delgada
%      - Título con el nombre del borde, ejes rotulados en muestras

eje_muestras = 1:L;

% Calcular el desplazamiento de visualización requerido: 1.5 * max(|x|)
amplitud_max = max(abs(x));
desplazamiento_y = 1.5 * amplitud_max;
x_desplazada = x + desplazamiento_y;

% Lista ordenada de los tipos de bordes a iterar en la rejilla
lista_bordes = {'zero', 'replicate', 'reflect', 'circular'};

fig_handle = figure('visible', 'off');

for k = 1:4
  borde_actual = lista_bordes{k};

  % Posicionar en el cuadrante de la rejilla 2x2
  subplot(2, 2, k);
  hold on;

  % Calcular la convolución en modo 'same' con el borde correspondiente
  y_filtrada = mi_convolucion(x, h, 'same', borde_actual);

  % Graficar la señal filtrada: línea continua estándar (Color azul)
  plot(eje_muestras, y_filtrada, 'b-', 'LineWidth', 1.5);

  % Graficar la señal original desplazada: línea delgada con trazo discontinuo (Color rojo)
  plot(eje_muestras, x_desplazada, 'r--', 'LineWidth', 0.75);

  % Decoración y rotulación según requerimientos
  title(sprintf("Condicion de Borde: '%s'", borde_actual), 'FontSize', 10);
  xlabel("Tiempo (muestras)", 'FontSize', 8);
  ylabel("Amplitud", 'FontSize', 8);
  grid on;

  % Colocar una leyenda pequeña solo en el primer cuadrante para guiar la lectura
  if k == 1
    legend('Filtrada (same)', 'Original desplazada', 'Location', 'best');
  endif

  hold off;
endfor

% Guardar la figura como fig/bordes.pdf
ruta_pdf = fullfile(directorio_fig, 'bordes.pdf');
saveas(fig_handle, ruta_pdf);
close(fig_handle);

% 4. Generar los cuatro WAVs en audio/:
%      bordes_zero.wav, bordes_replicate.wav, bordes_reflect.wav, bordes_circular.wav
%    Escalar cada señal al rango [-1,1] antes de guardar.

% Se filtra la señal COMPLETA sin el recorte de 2000 muestras
y_audio_cruda = mi_convolucion(x_full, h, 'same', 'zero');

% Normalización estricta al rango [-1, 1] antes de guardar para evitar clipping
valor_pico = max(abs(y_audio_cruda));
if valor_pico > 0
  y_audio_norm = y_audio_cruda / valor_pico;
else
  y_audio_norm = y_audio_cruda;
endif

% Definición de la frecuencia de muestreo del chirp
Fs_chirp = 11025;

% Guardar archivo WAV en audio/filtered_chirp.wav en PCM de 16 bits Mono
ruta_wav = fullfile(directorio_audio, 'filtered_chirp.wav');
audiowrite(ruta_wav, y_audio_norm.', Fs_chirp, 'BitsPerSample', 16);

