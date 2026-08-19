function h = filtro_gaussiano(M)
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
% FILTRO_GAUSSIANO  Filtro paso-bajo gaussiano normalizado de longitud M
%
% Uso:
%   h = filtro_gaussiano(M)
%   h = filtro_gaussiano()    % usa M=31 por defecto
%
% Entradas:
%   M - longitud del filtro (entero impar; si es par se incrementa en 1)
%
% Salidas:
%   h - vector fila de longitud M con coeficientes:
%         sigma = (M+1)/6
%         h[m]  = exp(-((m - (M+1)/2)^2) / (2*sigma^2)),  m = 1,...,M
%       normalizado para que sum(h) = 1
%
% Ver FR-17 del enunciado.

if nargin < 1
  M = 31;
end

% Verificar que M es impar
if mod(M, 2) == 0
  M = M + 1;
  warning('filtro_gaussiano: M debe ser impar; se usará M=%d', M);
end

% --- Su implementación aquí ---

end
