function grafica_armonicos(N, k, n, y_disc, t_cont, y_cont, ruta_pdf)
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
% GRAFICA_ARMONICOS  Grafica una subgráfica del k-ésimo armónico en una figura abierta
%
% Uso:
%   grafica_armonicos(N, k, n, y_disc, t_cont, y_cont, ruta_pdf)
%
% Entradas:
%   N       - periodo de referencia (para el título)
%   k       - índice armónico (para el título)
%   n       - vector de índices discretos
%   y_disc  - muestras de la señal discreta
%   t_cont  - vector de tiempos para la señal continua
%   y_cont  - muestras de la señal continua
%   ruta_pdf - (no usado directamente aquí; el guardado lo hace visualiza_armonicos)
%
% La función dibuja en el subplot activo:
%   - y_disc vs n con stem de línea gruesa
%   - y_cont vs t_cont con plot de línea delgada superpuesta
%   - título indicando el valor de k
%   - ejes rotulados
%
% Esta función NO debe calcular señales ni guardar archivos.
% Ver FR-6 del enunciado.

% --- Su implementación aquí ---

end
