function [Nk, oscilaciones] = analiza_armonico(k, N)
%  Instituto Tecnológico de Costa Rica
%  Escuela de Ingeniería Electrónica
%  EL5805 Procesamiento Digital de Señales — II Semestre 2026
%
%  Autores:
%    Jose Bernardo Barquero Bonilla (2023150476)
%    Mariano Mora Leon (2023066684)
%
%  Herramienta de IA generativa: Gemini Notebook versión Gemini 3.5
%  Con guía de: Jose Bernardo Barquero Bonilla
%  Propósito: Se utilizó esta IA para el entendimiento de algunos fundamentos teóricos necesarios para la solución del requerimiento. Además de verificación de la sintáxis del código octave y leves mejoras en el código para legibilidad del mismo.
%
%  Si el archivo fue generado significativamente por IA (>50%%), incluya
%  este encabezado tal como lo indica el programa del curso (sección 5).
%  Si el aporte fue menor, bastará indicarlo en IA_MANIFEST.txt.
%
% ANALIZA_ARMONICO  Periodo fundamental y oscilaciones de y_k[n] = sen(2*pi*k*n/N)
%
% Uso:
%   [Nk, oscilaciones] = analiza_armonico(k, N)
%
% Entradas:
%   k  - índice armónico (entero >= 0)
%   N  - periodo de referencia (entero >= 1)
%
% Salidas:
%   Nk          - periodo fundamental de y_k[n] en muestras
%   oscilaciones - número de ciclos completos dentro de un periodo fundamental
%
% Ver FR-1 y NFR-1 del enunciado.

% --- Su implementación aquí ---

  %Validaciones de las entradas
  if ~(mod(k, 1) == 0 && k >= 0)
    error("El valor de k debe ser un número entero mayor o igual a 0.");
  endif

  if ~(mod(N, 1) == 0 && N >= 1)
    error("El valor de N debe ser un número entero mayor o igual a 1.");
  endif

  %Caso cuando k=0 (componente DC porque no tiene oscilaciones y se repite cada muestra)
  if k == 0
    Nk = 1;
    oscilaciones = 0;
    return;
  endif

  %Uso del máximo común divisor para la obtención de Nk y oscilaciones para obtener el menor entero positivo para ambos, esto para evitar redundancia
  mcd_val = gcd(k, N);
  Nk = N / mcd_val;
  oscilaciones = k / mcd_val;

end
