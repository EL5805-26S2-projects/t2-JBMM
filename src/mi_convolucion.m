function y = mi_convolucion(x, h, modo, borde)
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
%  Propósito: Se le solicitó a la IA la explicación de cómo funciona la convolución teóricamente, posterior a esto se le solicitó hacer una revisión del código realizado manualmente para mejorar las prácticas de programación y legebilidad del código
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

  % Validación de Parámetros de Texto ---
  if ~(strcmpi(modo, 'full') || strcmpi(modo, 'same') || strcmpi(modo, 'valid'))
    error("El modo especificado debe ser 'full', 'same' o 'valid'.");
  endif

  if ~(strcmpi(borde, 'zero') || strcmpi(borde, 'replicate') || strcmpi(borde, 'reflect') || strcmpi(borde, 'circular'))
    error("El tipo de borde debe ser 'zero', 'replicate', 'reflect' o 'circular'.");
  endif

  % Cálculo de la convolución completa con borde zero
  L_full = L + M - 1;
  y_full = zeros(1, L_full);

  % Ciclo externo recorre cada instante de la salida completa
  for n = 1:L_full
    % Ciclo interno recorre los elementos de la señal de entrada x
    for k = 1:L
      % Ecuación matemática para indexar el filtro h: n - k + 1
      idx_h = n - k + 1;

      % if de seguridad zero solo opera si el índice cae dentro de h
      if (idx_h >= 1 && idx_h <= M)
        y_full(n) = y_full(n) + x(k) * h(idx_h);
      endif
    endfor
  endfor

  % Por el momento solo resuelve el modo full
  % Si piden otro modo retornará la completa temporalmente
  y = y_full;


end
