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
% COMPARADOR_MUESTREO  Genera audios y figura comparativa de aliasing
%
% Parametrizar modificando las tres variables al inicio de este archivo.
% Ver FR-10 del enunciado.

F_continua = 3500;  % frecuencia del tono en Hz
FA         = 44100; % frecuencia de muestreo alta en Hz
FB         = 8000;  % frecuencia de muestreo baja en Hz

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
