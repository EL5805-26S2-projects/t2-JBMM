function h = filtro_gaussiano(M)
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
%  Propósito: Se le solicitó a la IA revisar el código realizado para mejorar las buenas prácticas de programación y corregir problemas de sintáxis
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

  % Cálculo de sigma
  sigma = (M+1)/6;

  % Crear vector de índices
  m = 1:M;

  % Cálculo de h sin usar bucle for
  % Se usa el punto (.) con exponencial (^) para que octave sepa que es para cada elemento de m
  h = exp( -((m - (M + 1)/2).^2) / (2 * sigma^2) );

  % Normalización
  h = h/sum(h);

end
