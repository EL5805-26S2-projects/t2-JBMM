function [n, y_disc, t_cont, y_cont] = calcula_armonicos(N, k)
%  Instituto Tecnológico de Costa Rica
%  Escuela de Ingeniería Electrónica
%  EL5805 Procesamiento Digital de Señales — II Semestre 2026
%
%  Autores:
%    Jose Bernardo Barquero Bonilla (2023150476)
%    Mariano Mora Leon (2023066684)
%
%  Herramienta de IA generativa: Gemini Notebook Gemini 3.5
%  Con guía de: Jose Bernardo Barquero Bonilla
%  Propósito: Se le solicitó a la IA revisar el código realizado para que no tenga errores de sintáxis y con buenas prácticas de programación
%
%  Si el archivo fue generado significativamente por IA (>50%%), incluya
%  este encabezado tal como lo indica el programa del curso (sección 5).
%  Si el aporte fue menor, bastará indicarlo en IA_MANIFEST.txt.
%
% CALCULA_ARMONICOS  Calcula las señales discreta y continua del k-ésimo armónico
%
% Uso:
%   [n, y_disc, t_cont, y_cont] = calcula_armonicos(N, k)
%
% Entradas:
%   N - periodo de referencia (entero positivo)
%   k - índice armónico (entero >= 0)
%
% Salidas:
%   n      - vector de índices enteros en [-floor(N/2), floor(3*N/2)]
%   y_disc - muestras de y_k[n] = sen(2*pi*k*n/N), misma longitud que n
%   t_cont - vector de tiempos sobre el mismo rango numérico,
%            con al menos 20 puntos por unidad de n
%   y_cont - muestras de y_k(t) = sen(2*pi*k*t/N), misma longitud que t_cont
%
% Esta función NO debe generar figuras ni escribir archivos.
% Ver FR-5 del enunciado.

% --- Su implementación aquí ---
  if ~(N>=1 && mod(N,1)==0)
    error("El valor de N debe ser entero positivo");
  end

  if ~(k>=0 && mod (k,1)==0)
    error("El valor de k debe ser entero y mayor igual a 0");
  end

  inicio = floor(-N/2);
  fin = floor((3*N)/2);

  % Redondeo hacia abajo
  n = inicio : fin;

  % Cálculo de la señal discreta
  y_disc = sin((2*pi*k*n)/N);

  %Inicio y final del tiempo continuo es el mismo que el de n, solo que se hace en pasos
  % de 0.04 para tener 25 puntos por unidad
  t_cont = inicio : 0.04 : fin;

  y_cont = sin((2*pi*k*t_cont)/N);

end
