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
% VISUALIZA_ALIAS  Figura comparativa de muestreo con y sin aliasing
%
% Parametrizar modificando las variables al inicio de este archivo.
% Ver FR-12 del enunciado.

FA = 44100;  % frecuencia de muestreo alta en Hz  (F < FA/2 garantiza no-aliasing)
FB = 8000;   % frecuencia de muestreo baja en Hz
r  = 2;      % factor: F / alias(F a FB) = r
D  = 0.01;   % duración en segundos

if ~exist('../fig', 'dir'), mkdir('../fig'); end

% --- Su implementación aquí ---
%
% 1. Calcular F = frecuencia_con_alias(FA, FB, r)
%    Si F es NaN, mostrar mensaje y terminar.
%
% 2. Invocar calcula_alias(F, FA, D) para obtener vectores con FA
%    Invocar calcula_alias(F, FB, D) para obtener vectores con FB
%
% 3. Generar y guardar fig/alias_encontrado.pdf con cuatro trazos
%    superpuestos en la misma figura:
%
%    - Señal continua cos(2*pi*F*t), línea delgada
%      (usar t_cont del resultado con FA, que tiene mayor resolución)
%
%    - Muestras a FA con stem
%      (dado que F < FA/2, estas muestras siguen fielmente la señal)
%
%    - Muestras a FB con stem de trazo o color distinto
%      (estas muestras son ambiguas: coinciden con la señal Y con el alias)
%
%    - Señal alias cos(2*pi*Fp*t), línea delgada de trazo distinto
%      (esta curva pasa exactamente por las muestras a FB)
%
%    Título, ejes rotulados (tiempo en segundos) y leyenda clara.
