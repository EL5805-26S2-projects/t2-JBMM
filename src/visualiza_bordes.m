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
% VISUALIZA_BORDES  Compara visualmente y auditivamente los cuatro modos de borde
%
% Parametrizar modificando M al inicio de este archivo.
% Ver FR-18 del enunciado.

M = 31;  % longitud del filtro gaussiano

if ~exist('../audio', 'dir'), mkdir('../audio'); end
if ~exist('../fig',   'dir'), mkdir('../fig');   end

% --- Su implementación aquí ---
%
% 1. Obtener el filtro: h = filtro_gaussiano(M)
%
% 2. Obtener la señal de prueba: tomar las primeras 2000 muestras
%    de chirp_triangular con sus valores por defecto
%      [~, x_full] = chirp_triangular();
%      x = x_full(1:2000);
%
% 3. Generar fig/bordes.pdf con 4 subgráficas (una por borde):
%    Para cada borde en {'zero','replicate','reflect','circular'}:
%      - y = mi_convolucion(x, h, 'same', borde)
%      - Graficar y con línea continua
%      - Graficar x desplazada verticalmente en 1.5*max(abs(x)) con línea delgada
%      - Título con el nombre del borde, ejes rotulados en muestras
%
% 4. Generar los cuatro WAVs en audio/:
%      bordes_zero.wav, bordes_replicate.wav, bordes_reflect.wav, bordes_circular.wav
%    Escalar cada señal al rango [-1,1] antes de guardar.
