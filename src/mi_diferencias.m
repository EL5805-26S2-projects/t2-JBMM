function y = mi_diferencias(b, a, x)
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

end
