%  Instituto Tecnológico de Costa Rica
%  Escuela de Ingeniería Electrónica
%  EL5805 Procesamiento Digital de Señales — II Semestre 2026
%
%  Autores:
%    Mariano Mora León (2023066684)
%    Jose Barquero Bonilla (2023150476)
%
%  Herramienta de IA generativa: Gemini 1.5 Pro
%  Con guía de: Mariano Mora León
%  Propósito: Generación del script de visualización gráfica de aliasing,
%             superposición de trazos continuos/discretos y exportación a PDF.
%
%  Si el archivo fue generado significativamente por IA (>50%), incluya
%  este encabezado tal como lo indica el programa del curso (sección 5).
%  Si el aporte fue menor, bastará indicarlo en IA_MANIFEST.txt.
%
% VISUALIZA_ALIAS  Figura comparativa de muestreo con y sin aliasing
%
% Parametrizar modificando las variables al inicio de este archivo o
% pasándolas como argumentos desde la terminal:
% octave --no-gui src/visualiza_alias.m FA FB r D
% Ver FR-12 del enunciado.

% =========================================================================
% LECTURA DE PARÁMETROS DE ENTRADA (TERMINAL O VALORES POR DEFECTO)
% =========================================================================
args = argv();

if length(args) >= 4
    FA = str2double(args{1});
    FB = str2double(args{2});
    r  = str2double(args{3});
    D  = str2double(args{4});
else
    % Valores por defecto asignados al inicio del archivo
    FA = 44100;  % frecuencia de muestreo alta en Hz
    FB = 22050;  % frecuencia de muestreo baja en Hz
    r  = 2;      % factor: F / alias(F a FB) = r
    D  = 0.0005; % duración en segundos
end

if ~exist('../fig', 'dir'), mkdir('../fig'); end

% --- Su implementación aquí ---

% Asegurar la inclusión del directorio de código fuente
src_dir = fileparts(mfilename('fullpath'));
if exist(src_dir, 'dir')
    addpath(src_dir);
end

% 1. Calcular F = frecuencia_con_alias(FA, FB, r)
F = frecuencia_con_alias(FA, FB, r);

if isnan(F)
    fprintf('Error: No se pudo encontrar una frecuencia F válida para los parámetros especificados.\n');
    return;
end

% Frecuencia percibida (alias en FB)
Fp = F / r;

% 2. Generación de Vectores de Tiempo y Señales
N_cont = 2000;
t_cont = linspace(0, D, N_cont);
x_cont = cos(2 * pi * F * t_cont);
x_alias_cont = cos(2 * pi * Fp * t_cont);

% Muestras discretas a FA
t_FA = 0:(1/FA):D;
x_FA = cos(2 * pi * F * t_FA);

% Muestras discretas a FB
t_FB = 0:(1/FB):D;
x_FB = cos(2 * pi * F * t_FB);

% 3. Generar y guardar fig/alias_encontrado.pdf en formato Landscape amplio
hFig = figure('Name', 'Visualización del Alias Encontrado', 'NumberTitle', 'off', ...
              'PaperUnits', 'inches', ...
              'PaperOrientation', 'landscape', ...
              'PaperSize', [11 8.5], ...
              'PaperPositionMode', 'manual', ...
              'PaperPosition', [0.5 0.5 10 7.5]);

hold on; grid on;

% Trazo 1: Señal continua original
plot(t_cont * 1e3, x_cont, 'b-', 'LineWidth', 1.0, ...
    'DisplayName', sprintf('Señal original cos(2\\pi\\cdot%.0f t)', F));

% Trazo 4: Señal alias percibida
plot(t_cont * 1e3, x_alias_cont, 'r--', 'LineWidth', 1.5, ...
    'DisplayName', sprintf('Alias percibido cos(2\\pi\\cdot%.0f t)', Fp));

% Trazo 2: Muestras a FA con stem
h_stemA = stem(t_FA * 1e3, x_FA, 'b', 'LineWidth', 1.0, ...
    'DisplayName', sprintf('Muestras a F_A = %d Hz', FA));
set(h_stemA, 'MarkerFaceColor', 'b', 'MarkerSize', 5);

% Trazo 3: Muestras a FB con stem
h_stemB = stem(t_FB * 1e3, x_FB, 'r', 'LineWidth', 1.5, ...
    'DisplayName', sprintf('Muestras a F_B = %d Hz', FB));
set(h_stemB, 'Marker', 's', 'MarkerFaceColor', 'r', 'MarkerSize', 6);

% Formato general de la figura
xlabel('Tiempo (ms)', 'FontSize', 11, 'FontWeight', 'bold');
ylabel('Amplitud', 'FontSize', 11, 'FontWeight', 'bold');
title(sprintf('Visualización de Aliasing Muestral (F = %.1f Hz, F_p = %.1f Hz)', F, Fp), ...
    'FontSize', 12, 'FontWeight', 'bold');

% Leyenda dentro del margen superior derecho para maximizar área de trazado
legend('Location', 'northeast', 'FontSize', 9.5);
ylim([-1.3, 1.45]);
xlim([0, D * 1e3]);

% Exportación limpia sin advertencias de corte
output_pdf = fullfile(src_dir, '..', 'fig', 'alias_encontrado.pdf');
print(hFig, output_pdf, '-dpdf', '-r300');
fprintf('Figura generada exitosamente para FA=%d, FB=%d, r=%.2f, D=%.4fs en: %s\n', ...
        FA, FB, r, D, output_pdf);