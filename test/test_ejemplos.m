% TEST_EJEMPLOS  Verificación básica de firmas e interfaz de las funciones
%
% Este archivo es proporcionado por el docente. No modificar.
% Los tests de evaluación usarán casos distintos a los aquí mostrados.
%
% Ejecutar desde cualquier directorio:
%   run('/ruta/al/repo/test/test_ejemplos.m')
% O desde la raíz del repositorio:
%   cd test; test_ejemplos

% Agregar src/ al path de forma robusta, independiente del directorio actual
here = fileparts(mfilename('fullpath'));
addpath(fullfile(here, '..', 'src'));

fallos = 0;

% =========================================================================
fprintf('\n--- Ejercicio 1: Armonicos ---\n');

% T1: analiza_armonico
try
  [Nk, osc] = analiza_armonico(1, 12);
  assert(Nk == 12,  '%s', 'analiza_armonico(1,12): Nk debe ser 12');
  assert(osc == 1,  '%s', 'analiza_armonico(1,12): oscilaciones debe ser 1');
  [Nk2, osc2] = analiza_armonico(3, 12);
  assert(Nk2 == 4,  '%s', 'analiza_armonico(3,12): Nk debe ser 4');
  assert(osc2 == 1, '%s', 'analiza_armonico(3,12): oscilaciones debe ser 1');
  fprintf('  [OK] analiza_armonico\n');
catch err
  fprintf('  [FALLO] analiza_armonico: %s\n', err.message);
  fallos = fallos + 1;
end

% T2: suma_armonicos
try
  [t, y] = suma_armonicos(200, [1, 2], [1, 0.5], 22050, 0.1);
  assert(length(t) == length(y), '%s', ...
    'suma_armonicos: t e y deben tener la misma longitud');
  assert(abs(length(y) - round(0.1*22050)) <= 1, '%s', ...
    'suma_armonicos: longitud incorrecta');
  fprintf('  [OK] suma_armonicos\n');
catch err
  fprintf('  [FALLO] suma_armonicos: %s\n', err.message);
  fallos = fallos + 1;
end

% T3: calcula_armonicos
try
  [n, y_disc, t_cont, y_cont] = calcula_armonicos(12, 3);
  assert(length(n) == length(y_disc), '%s', ...
    'calcula_armonicos: n e y_disc deben tener la misma longitud');
  assert(length(t_cont) >= 20*length(n), '%s', ...
    'calcula_armonicos: t_cont debe tener al menos 20 puntos por unidad de n');
  assert(length(t_cont) == length(y_cont), '%s', ...
    'calcula_armonicos: t_cont e y_cont deben tener la misma longitud');
  assert(n(1) == -floor(12/2), '%s', ...
    'calcula_armonicos: n debe comenzar en -floor(N/2)');
  fprintf('  [OK] calcula_armonicos\n');
catch err
  fprintf('  [FALLO] calcula_armonicos: %s\n', err.message);
  fallos = fallos + 1;
end

% =========================================================================
fprintf('\n--- Ejercicio 2: Aliasing ---\n');

% T4: frecuencia_percibida
try
  Fp1 = frecuencia_percibida(500, 8000);
  assert(abs(Fp1 - 500) < 1e-6, '%s', ...
    'frecuencia_percibida(500,8000) debe ser 500');
  Fp2 = frecuencia_percibida(4500, 8000);
  assert(abs(Fp2 - 3500) < 1e-6, '%s', ...
    'frecuencia_percibida(4500,8000) debe ser 3500');
  fprintf('  [OK] frecuencia_percibida\n');
catch err
  fprintf('  [FALLO] frecuencia_percibida: %s\n', err.message);
  fallos = fallos + 1;
end

% T5: frecuencia_con_alias — verifica solo el caso sin solución
try
  f_nan = frecuencia_con_alias(44100, 8000, 1000);
  assert(isnan(f_nan), '%s', ...
    'frecuencia_con_alias debe retornar NaN cuando no hay solucion');
  fprintf('  [OK] frecuencia_con_alias (caso NaN)\n');
catch err
  fprintf('  [FALLO] frecuencia_con_alias: %s\n', err.message);
  fallos = fallos + 1;
end

% T6: calcula_alias
try
  [t_c, x_o, n_d, x_m, x_a] = calcula_alias(3500, 44100, 8000);
  assert(length(t_c) == length(x_o), '%s', ...
    'calcula_alias: t_cont y x_orig deben tener la misma longitud');
  assert(length(n_d) == length(x_m), '%s', ...
    'calcula_alias: n_disc y x_muestras deben tener la misma longitud');
  assert(length(t_c) == length(x_a), '%s', ...
    'calcula_alias: t_cont y x_alias deben tener la misma longitud');
  assert(t_c(end) >= 4/8000 - 1e-6, '%s', ...
    'calcula_alias: el intervalo debe cubrir al menos 4/FB segundos');
  fprintf('  [OK] calcula_alias\n');
catch err
  fprintf('  [FALLO] calcula_alias: %s\n', err.message);
  fallos = fallos + 1;
end

% =========================================================================
fprintf('\n--- Ejercicio 3: Frecuencia instantanea ---\n');

% T7: chirp_triangular con valores por defecto
try
  [t, y] = chirp_triangular();
  assert(abs(length(y) - 3*11025) <= 1, '%s', ...
    'chirp_triangular: longitud incorrecta con defaults');
  assert(max(abs(y)) <= 1 + 1e-6, '%s', ...
    'chirp_triangular: amplitud fuera de rango [-1,1]');
  fprintf('  [OK] chirp_triangular\n');
catch err
  fprintf('  [FALLO] chirp_triangular: %s\n', err.message);
  fallos = fallos + 1;
end

% T8: chirp_perceptualmente_lineal con valores por defecto
try
  [~, y2] = chirp_perceptualmente_lineal();
  assert(abs(length(y2) - 3*11025) <= 1, '%s', ...
    'chirp_perceptualmente_lineal: longitud incorrecta con defaults');
  fprintf('  [OK] chirp_perceptualmente_lineal\n');
catch err
  fprintf('  [FALLO] chirp_perceptualmente_lineal: %s\n', err.message);
  fallos = fallos + 1;
end

% =========================================================================
fprintf('\n--- Ejercicio 4: Convolucion y ecuaciones de diferencias ---\n');

% T9: filtro_gaussiano
try
  h = filtro_gaussiano(31);
  assert(length(h) == 31, '%s', ...
    'filtro_gaussiano(31): longitud debe ser 31');
  assert(abs(sum(h) - 1) < 1e-10, '%s', ...
    'filtro_gaussiano: debe estar normalizado (sum=1)');
  assert(abs(h(1) - h(end)) < 1e-10, '%s', ...
    'filtro_gaussiano: debe ser simetrico');
  fprintf('  [OK] filtro_gaussiano\n');
catch err
  fprintf('  [FALLO] filtro_gaussiano: %s\n', err.message);
  fallos = fallos + 1;
end

% T10: mi_convolucion vs conv nativa
try
  x_test = [1, 2, 3, 4, 5];
  h_test = [1, 1, 1] / 3;
  y_mi  = mi_convolucion(x_test, h_test, 'full', 'zero');
  y_ref = conv(x_test, h_test);
  assert(length(y_mi) == length(y_ref), '%s', ...
    'mi_convolucion full: longitud incorrecta');
  assert(max(abs(y_mi - y_ref)) < 1e-10, '%s', ...
    'mi_convolucion full/zero: no coincide con conv nativa');
  fprintf('  [OK] mi_convolucion (full/zero)\n');
catch err
  fprintf('  [FALLO] mi_convolucion: %s\n', err.message);
  fallos = fallos + 1;
end

% T11: mi_diferencias vs filter nativo
try
  b_t  = [1, 0.5];
  a_t  = [1, -0.3];
  rng(42);           % semilla fija para reproducibilidad en ambas plataformas
  x_t  = randn(1, 50);
  y_mi2  = mi_diferencias(b_t, a_t, x_t);
  y_ref2 = filter(b_t, a_t, x_t);
  assert(length(y_mi2) == length(x_t), '%s', ...
    'mi_diferencias: longitud de salida incorrecta');
  assert(max(abs(y_mi2 - y_ref2)) < 1e-10, '%s', ...
    'mi_diferencias: no coincide con filter nativo');
  fprintf('  [OK] mi_diferencias\n');
catch err
  fprintf('  [FALLO] mi_diferencias: %s\n', err.message);
  fallos = fallos + 1;
end

% =========================================================================
fprintf('\n=========================================\n');
if fallos == 0
  fprintf('Todos los tests pasaron. La interfaz es correcta.\n');
else
  fprintf('%d test(s) fallaron. Revise las firmas y la logica basica.\n', fallos);
end
fprintf('Recuerde: la evaluacion usa casos distintos a estos.\n\n');
