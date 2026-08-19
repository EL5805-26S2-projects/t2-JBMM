function f = frecuencia_con_alias(FA, FB, r)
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
% FRECUENCIA_CON_ALIAS  Menor frecuencia con alias en relación r entre FA y FB
%
% Uso:
%   f = frecuencia_con_alias(FA, FB, r)
%
% Entradas:
%   FA - frecuencia de muestreo alta en Hz  (FA > FB > 0)
%   FB - frecuencia de muestreo baja en Hz
%   r  - factor real > 1; se busca f tal que f / alias(f, FB) = r
%
% Salidas:
%   f  - menor frecuencia que satisface simultáneamente:
%          1) f < FA/2
%          2) f > FB/2
%          3) frecuencia_percibida(f, FB) ≈ f/r  (tolerancia 1e-6 Hz)
%        Si no existe tal f, retorna NaN.
%
% Ver FR-11 y NFR-3 del enunciado.

% --- Su implementación aquí ---

end
