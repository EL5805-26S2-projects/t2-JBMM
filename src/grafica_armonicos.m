function grafica_armonicos(N, k, n, y_disc, t_cont, y_cont, ruta_pdf)
%  Instituto Tecnológico de Costa Rica
%  Escuela de Ingeniería Electrónica
%  EL5805 Procesamiento Digital de Señales — II Semestre 2026
%
%  Autores:
%   Jose Bernardo Barquero Bonilla (2023150476)
%   Mariano Mora Leon (2023066684)
%
%  Herramienta de IA generativa: Gemini 3.5
%  Con guía de: Jose Bernardo Barquero Bonilla
%  Propósito: Se le solicitó a la IA en la ayuda de generación del código de las gráficas, para posteriormente probarlo y ajustar errores que hayan de formato según lo solicitado
%
%  Si el archivo fue generado significativamente por IA (>50%), incluya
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

  % Validaciones de consistencia dimensional
  if ~(length(n) == length(y_disc))
    error("Dimensiones incompatibles en el dominio discreto (n e y_disc).");
  endif
  if ~(length(t_cont) == length(y_cont))
    error("Dimensiones incompatibles en el dominio continuo (t_cont e y_cont).");
  endif

  % Retención de gráficos para superponer sobre el mismo eje
  hold on;

  % Graficar primero la señal continua en el fondo usando línea delgada (color azul estándar)
  plot(t_cont, y_cont, 'b-', 'LineWidth', 1.0);

  % Superponer las muestras discretas en el frente usando stem con línea gruesa (color rojo)
  % 'filled' rellena las cabezas de los bastones para una mejor estética visual
  stem(n, y_disc, 'r', 'filled', 'LineWidth', 2.0);

  % El título de la subgráfica debe indicar de forma estricta el valor de k
  title(sprintf("Armonico k = %d", k), 'FontSize', 11);

  xlabel("Tiempo / Indices (n, t)", 'FontSize', 9);
  ylabel("Amplitud", 'FontSize', 9);

  % ACuadrícula de fondo para facilitar el análisis visual de las muestras
  grid on;

  % Liberar la retención de gráficos de estos ejes
  hold off;

endfunction

end
