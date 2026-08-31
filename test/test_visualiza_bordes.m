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
%  Propósito: Se le solicitó a la IA la generación de las gráficas donde se verificó manualmente que se cumple lo solicitado por el requerimiento
%
%  Si el archivo fue generado significativamente por IA (>50%%), incluya
%  este encabezado tal como lo indica el programa del curso (sección 5).
%  Si el aporte fue menor, bastará indicarlo en IA_MANIFEST.txt.



% NOTA IMPORTANTE
% ESTE SCRIPT FUE 100% HECHO CON IA PARA LA VERIFICACIÓN DEL POSIBLE ERROR QUE HAYA
% EN LA IMPLEMENTACIÓN MANUAL HECHA COMPARADA USANDO FUNCIONES NATIVAS DE OCTAVE
% ESTE SCRIPT SE DEJARÁ EN EL REPO PARA VISUALIZAR LA COMPARACIÓN, SIN EMBARGO
% EL CRÉDITO DE CREACIÓN ES 100% DE LA IA GEMINI 3.5



clear; clc;

M = 31;
L_recorte = 2000;

% =========================================================================
% REGLA DE ENRUTAMIENTO: Añadir tu carpeta 'src' para cargar tus funciones
% =========================================================================
ruta_actual = fileparts(mfilename('fullpath'));
ruta_src = fullfile(ruta_actual, '..', 'src');
addpath(ruta_src);

fprintf("=========================================================\n");
fprintf("   CONTROL DE CALIDAD: MI_CONVOLUCION VS REFERENCIA NATIVA\n");
fprintf("=========================================================\n\n");

% =========================================================================
% 1. GENERACIÓN DEL FILTRO GAUSSIANO NATIVO
% =========================================================================
sigma = (M + 1) / 6;
m = 1:M;
h_cruda = exp(-((m - (M + 1)/2).^2) / (2 * sigma^2));
h = h_cruda / sum(h_cruda);

% =========================================================================
% 2. SÍNTESIS DE LA SEÑAL DE PRUEBA (CHIRP SIMULADO)
% =========================================================================
Fs = 11025;
t_completo = (0:4000) / Fs;
f_inst = linspace(100, 500, length(t_completo));
x_completo = sin(2 * pi * f_inst .* t_completo);

x = x_completo(1:L_recorte);
eje_n = 1:L_recorte;

% Configuración del desfase vertical (1.5 * max(|x|))
amplitud_max = max(abs(x));
desplazamiento = 1.5 * amplitud_max;
x_desplazada = x + desplazamiento;

N_pad = M - 1;
errores_detectados = 0;

lista_bordes = {'zero', 'replicate', 'reflect', 'circular'};

% Creamos la ventana de visualización interactiva
figure('Name', 'Validación Cruzada de Bordes');

for k = 1:4
  borde = lista_bordes{k};
  subplot(2, 2, k);
  hold on;

  % --- A. Extensión de Borde Manual (Referencia Nativa) ---
  switch borde
    case 'zero'
      x_ext = [zeros(1, N_pad), x, zeros(1, N_pad)];
    case 'replicate'
      x_ext = [ones(1, N_pad)*x(1), x, ones(1, N_pad)*x(end)];
    case 'reflect'
      izq_ref = x(N_pad+1:-1:2);
      der_ref = x(end-1:-1:end-N_pad);
      x_ext = [izq_ref, x, der_ref];
    case 'circular'
      izq_circ = x(end-N_pad+1:end);
      der_circ = x(1:N_pad);
      x_ext = [izq_circ, x, der_circ];
  endswitch

  % Convolución lineal nativa y su recorte a tamaño 'same'
  y_full_ext = conv(x_ext, h);
  inicio_same = N_pad + floor(M/2) + 1;
  y_nat_same = y_full_ext(inicio_same : inicio_same + L_recorte - 1);

  % --- B. Tu Implementación Hecha a Mano ---
  % Invocamos de forma directa el código de tu carpeta src/
  y_tu_same = mi_convolucion(x, h, 'same', borde);

  % --- C. Cálculo Numérico de Error Absoluto Máximo (Norma Infinito) ---
  error_borde = max(abs(y_tu_same - y_nat_same));

  % Imprimimos los reportes individuales en la terminal en texto plano
  fprintf("Analizando condición de frontera: '%s'\n", borde);
  fprintf("   > Máxima diferencia absoluta calculada: %e\n", error_borde);

  % Tolerancia aceptable para punto flotante
  if error_borde <= 1e-12
    fprintf("   [ÉXITO] Tu función es matemáticamente exacta.\n\n");
  else
    fprintf("   [FALLÓ] Hay una desviación numérica en los índices.\n\n");
    errores_detectados++;
  endif

  % --- D. Despliegue Gráfico de Ambas en el Mismo Cuadrante ---
  plot(eje_n, y_nat_same, 'b-', 'LineWidth', 2.0);    % Línea gruesa azul (Nativa)
  plot(eje_n, y_tu_same, 'g--', 'LineWidth', 1.0);     % Línea delgada discontinua verde (Tuya)
  plot(eje_n, x_desplazada, 'r:', 'LineWidth', 0.75);  % Señal original (Roja)

  title(sprintf("Borde: '%s' (Err: %.1e)", borde, error_borde));
  xlabel("Muestras");
  ylabel("Amplitud");
  grid on;
  xlim([1, L_recorte]);

  hold off;
endfor

fprintf("=========================================================\n");
if errores_detectados == 0
  fprintf("   RESULTADO: ¡TODOS LOS BORDES SON COHERENTES Y EXACTOS!\n");
else
  fprintf("   RESULTADO: Se detectaron desalineaciones en %d bordes.\n", errores_detectados);
endif
fprintf("=========================================================\n");

% Limpieza preventiva de rutas
rmpath(ruta_src);

