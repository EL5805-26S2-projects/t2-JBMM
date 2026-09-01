%  Instituto Tecnológico de Costa Rica
%  Escuela de Ingeniería Electrónica
%  EL5805 Procesamiento Digital de Señales — II Semestre 2026
%
%  Autores:
%    Jose Bernardo Barquero Bonilla (2023150476)
%    Mariano Mora Leon (2023066684)
%
%  Herramienta de IA generativa: <nombre y versión, p.ej. Claude Sonnet 4.6>
%  Con guía de: <nombre del estudiante que dirigió el uso>
%  Propósito: <qué se le pidió y qué se modificó manualmente>
%
%  Si el archivo fue generado significativamente por IA (>50%%), incluya
%  este encabezado tal como lo indica el programa del curso (sección 5).
%  Si el aporte fue menor, bastará indicarlo en IA_MANIFEST.txt.
%
% COMPARAR_NATIVAS  Benchmarking de mi_convolucion y mi_diferencias vs funciones nativas
%
% Compara tiempos de ejecución y diferencias numéricas para longitudes
% de señal 1e3, 1e4 y 1e5 muestras con filtro de longitud 64.
% Guarda los resultados en benchmark.yaml.
% Ver FR-20 del enunciado.

longitudes = [1e3, 1e4, 1e5];
M_filtro   = 64;

if ~exist('../benchmark.yaml', 'file')
  fid = fopen('../benchmark.yaml', 'w');
  fclose(fid);
end

fprintf('%-10s  %-12s  %-12s  %-12s  %-12s  %-12s\n', ...
  'L', 't_miconv(s)', 't_conv(s)', 't_midiff(s)', 't_filter(s)', 'err_max');
fprintf('%s\n', repmat('-', 1, 75));

resultados = struct();

for i = 1:length(longitudes)
  L = longitudes(i);
  x = randn(1, L);
  h = filtro_gaussiano(M_filtro + 1);  % longitud M_filtro+1 (impar)

  % Coeficientes para mi_diferencias (filtro IIR de primer orden)
  b_iir = [1];
  a_iir = [1, -0.5];

  % --- Medir mi_convolucion ---
  tic;
  y_mi = mi_convolucion(x, h, 'full', 'zero');
  t_miconv = toc;

  % --- Medir conv nativa ---
  tic;
  y_nat = conv(x, h);
  t_conv = toc;

  err_conv = max(abs(y_mi - y_nat));

  % --- Medir mi_diferencias ---
  tic;
  y_midiff = mi_diferencias(b_iir, a_iir, x);
  t_midiff = toc;

  % --- Medir filter nativo ---
  tic;
  y_filt = filter(b_iir, a_iir, x);
  t_filter = toc;

  err_filt = max(abs(y_midiff - y_filt));

  fprintf('%-10g  %-12.4f  %-12.4f  %-12.4f  %-12.4f  %-12.2e\n', ...
    L, t_miconv, t_conv, t_midiff, t_filter, max(err_conv, err_filt));

  % Guardar para YAML
  resultados(i).L          = L;
  resultados(i).t_miconv   = t_miconv;
  resultados(i).t_conv     = t_conv;
  resultados(i).t_midiff   = t_midiff;
  resultados(i).t_filter   = t_filter;
  resultados(i).err_max    = max(err_conv, err_filt);
end

% --- Escribir benchmark.yaml ---
fid = fopen('../benchmark.yaml', 'w');
fprintf(fid, '# Generado automáticamente por comparar_nativas.m\n');
fprintf(fid, 'M_filtro: %d\n', M_filtro);
fprintf(fid, 'resultados:\n');
for i = 1:length(resultados)
  r = resultados(i);
  fprintf(fid, '  - L:         %g\n',   r.L);
  fprintf(fid, '    t_miconv:  %.6f\n', r.t_miconv);
  fprintf(fid, '    t_conv:    %.6f\n', r.t_conv);
  fprintf(fid, '    t_midiff:  %.6f\n', r.t_midiff);
  fprintf(fid, '    t_filter:  %.6f\n', r.t_filter);
  fprintf(fid, '    err_max:   %.2e\n', r.err_max);
end
fclose(fid);
fprintf('\nResultados guardados en benchmark.yaml\n');
