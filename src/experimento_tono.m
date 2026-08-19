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
% EXPERIMENTO_TONO  Genera las cinco señales del experimento perceptual
%
% Genera y guarda en audio/ los archivos s1.wav a s5.wav según la
% Tabla 1 del enunciado, todas con f0=200 Hz, Fs=22050 Hz, D=2 s.
%
% Ver FR-3, NFR-2 y CON-1 del enunciado.

F0 = 200;   % frecuencia fundamental en Hz
Fs = 22050; % frecuencia de muestreo en Hz
D  = 2;     % duración en segundos

% Asegurarse de que el directorio de audio existe
if ~exist('../audio', 'dir')
  mkdir('../audio');
end

% --- Su implementación aquí ---
% Generar cada señal usando suma_armonicos y guardarla con audiowrite.
% Recuerde escalar la señal al rango [-1, 1] antes de guardar para
% evitar recorte (clipping).

% s1: componente en F0 solamente

% s2: suma de F0, 2*F0, 3*F0

% s3: suma de 2*F0, 3*F0, 4*F0  (sin F0)

% s4: componente en 2*F0 solamente

% s5: suma de 2*F0, 3*F0, 4*F0 más ruido blanco de amplitud 0.05
