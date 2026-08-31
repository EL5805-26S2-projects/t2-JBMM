function visualiza_armonicos(N)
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
%  Propósito: e le solicitó a la IA en la ayuda de generación del código de las gráficas, para posteriormente probarlo y ajustar errores que hayan de formato según lo solicitado
%
%  Si el archivo fue generado significativamente por IA (>50%%), incluya
%  este encabezado tal como lo indica el programa del curso (sección 5).
%  Si el aporte fue menor, bastará indicarlo en IA_MANIFEST.txt.
%
% VISUALIZA_ARMONICOS  Genera y guarda la rejilla de N subgráficas de armónicos
%
% Uso:
%   visualiza_armonicos(N)
%
% Entradas:
%   N - periodo de referencia; se grafican k = 0, 1, ..., N-1
%
% La función orquesta calcula_armonicos y grafica_armonicos en un bucle
% y guarda la figura como fig/armonicos_N<N>.pdf
% Por ejemplo, visualiza_armonicos(12) produce fig/armonicos_N12.pdf
%
% Esta función NO debe contener lógica de cálculo de señales ni de
% graficación más allá del bucle de orquestación y la llamada a saveas.
% Ver FR-7 del enunciado.


  if ~exist('../fig', 'dir')
    mkdir('../fig');
  end

% --- Su implementación aquí ---
% Sugerencia de estructura:
%
% figure;
% for k = 0:N-1
%   subplot(filas, columnas, k+1);
%   [n, y_disc, t_cont, y_cont] = calcula_armonicos(N, k);
%   grafica_armonicos(N, k, n, y_disc, t_cont, y_cont, '');
% end
% ruta = sprintf('../fig/armonicos_N%d.pdf', N);
% saveas(gcf, ruta);

    % Validaciones de entrada
  if ~(mod(N, 1) == 0 && N >= 1)
    error("visualiza_armonicos: El período de referencia N debe ser un número entero positivo mayor o igual a 1.");
  endif

  % Gestión de carpetas y rutas dinámicas
  path_actual = fileparts(mfilename('fullpath'));
  directorio_fig = fullfile(path_actual, '..', 'fig');

  % Diseño geométrico de la rejilla de subgráficas
  % Calcular la distribución óptima para que la rejilla sea simétrica y legible
  columnas = ceil(sqrt(N));
  filas = ceil(N / columnas);

  % Orquestación y Bucle de Graficación
  % Abrir una nueva figura oculta en segundo plano
  fig_handle = figure('visible', 'off');

  for k = 0:(N - 1)
    % Posicionar el cursor en el cuadrante correspondiente
    subplot(filas, columnas, k + 1);

    % Cálculo matemático puro
    [n, y_disc, t_cont, y_cont] = calcula_armonicos(N, k);

    % Inyección de dibujo en el cuadrante activo
    % Pasar una cadena vacía en 'ruta_pdf' según la restricción
    grafica_armonicos(N, k, n, y_disc, t_cont, y_cont, '');
  endfor

  % Exportación del PDF
  % Construir el nombre exacto del archivo requerido
  nombre_archivo = sprintf('armonicos_N%d.pdf', N);
  ruta_final_pdf = fullfile(directorio_fig, nombre_archivo);

  % Guardar el lienzo completo utilizando la función obligatoria 'saveas'
  saveas(fig_handle, ruta_final_pdf);

  % Cerrar la figura de la memoria
  close(fig_handle);

end
