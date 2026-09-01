function y = mi_diferencias(b, a, x)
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
%  Propósito: Se utilizó la IA para tener un mayor entendimiento teórico de la ecuación de diferencias, además de que se utilizó para la revisión del código que se realizó de forma manual para mejorar las prácticas de programación y errores de sintáxis
%
%  Si el archivo fue generado significativamente por IA (>50%%), incluya
%  este encabezado tal como lo indica el programa del curso (sección 5).
%  Si el aporte fue menor, bastará indicarlo en IA_MANIFEST.txt.
%
% MI_DIFERENCIAS  Aplica una ecuación de diferencias a la señal x
%
% Uso:
%   y = mi_diferencias(b, a, x)
%
% Implementa:
%   sum_{k=0}^{N} a(k+1) * y[n-k] = sum_{k=0}^{M} b(k+1) * x[n-k]
%
% con condiciones iniciales de reposo: y[n]=0 y x[n]=0 para n<0.
%
% Entradas:
%   b - vector de coeficientes del numerador   (longitud M+1)
%   a - vector de coeficientes del denominador (longitud N+1); a(1) != 0
%   x - señal de entrada (vector de longitud L)
%
% Salidas:
%   y - señal de salida, misma longitud que x
%
% No invocar filter, filtfilt ni fftfilt internamente.
% Ver FR-19 del enunciado.

  if ~(a(1)!=0)
    error("Para resolver la ecuación de diferencias, el coeficiente a_1 debe ser diferente de cero");
  end

  % Normalizar por a(1)
  a = a(:)' / a(1);
  b = b(:)' / a(1);

  L  = length(x);
  Nb = length(b);
  Na = length(a);

  y = zeros(1, L);

  % --- Su implementación aquí ---
  % Sugerencia: un bucle sobre n=1:L que calcula y(n) a partir de
  % b(k)*x(n-k+1) y a(k)*y(n-k+1), con verificación de índices >= 1.

  % Ciclo para el cálculo de y(n)
  for n=1:L

    %Inicialización de las sumatorias
    sum_b = 0;
    sum_a = 0;

    %Ciclo que depende de muestras anteriores de la señal de entrada
    %Se usa min para evitar índices negativos en la señal x
    for k=1:min(n,Nb)
      sum_b = sum_b + b(k)*x(n-k+1);
    end

    %Se usa min para evitar índices negativos en la señal x
    %Empieza en k=2 porque ya se usó a_0 en la normalización de los coeficientes
    for k=2:min(n,Na)
      sum_a = sum_a + a(k)*y(n-k+1);
    end

    % Ecuación de diferencias
    y(n) = -sum_a + sum_b;

  end

end
