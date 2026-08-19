function visualiza_armonicos(N)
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

end
