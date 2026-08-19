function y = mi_convolucion(x, h, modo, borde)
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
% MI_CONVOLUCION  Convolución 1D con control de longitud y condición de frontera
%
% Uso:
%   y = mi_convolucion(x, h, modo, borde)
%
% Entradas:
%   x     - señal de entrada (vector de longitud L)
%   h     - filtro (vector de longitud M)
%   modo  - longitud de salida: 'full' | 'same' | 'valid'
%             'full'  -> longitud L+M-1
%             'same'  -> longitud L
%             'valid' -> longitud max(L,M)-min(L,M)+1  (vacío si M>L)
%   borde - tratamiento fuera del soporte de x: 'zero' | 'replicate' | 'reflect' | 'circular'
%             'zero'      -> x[n]=0 fuera de [0,L-1]
%             'replicate' -> x[n]=x[0] para n<0; x[n]=x[L-1] para n>=L
%             'reflect'   -> x[n]=x[-n] para n<0; x[n]=x[2*(L-1)-n] para n>=L
%             'circular'  -> x[n]=x[mod(n,L)]
%
% Salidas:
%   y - resultado de la convolución y[n] = sum_k x_ext[k] * h[n-k]
%
% No invocar conv, conv2, filter, filtfilt ni fftfilt internamente.
% Ver FR-16 del enunciado.

L = length(x);
M = length(h);

% --- Su implementación aquí ---
% Sugerencia de estructura:
%
% 1. Calcule cuántos valores de extensión necesita a cada lado según 'modo'.
% 2. Extienda x según 'borde'.
% 3. Implemente el bucle de convolución explícito.
% 4. Recorte la salida al largo pedido por 'modo'.

end
