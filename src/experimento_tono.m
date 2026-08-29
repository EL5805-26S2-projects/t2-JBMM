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
%  Propósito: SE utilizó esta IA para la revisión de la sintáxis del código, además de buenas prácticas de programación. También se utilizó para validar el buen manejo del clipping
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
Fs = 11025; % frecuencia de muestreo en Hz
D  = 2;     % duración en segundos

% Asegurarse de que el directorio de audio existe
if ~exist('../audio', 'dir')
  mkdir('../audio');
end

path_actual = fileparts(mfilename('fullpath'));
directorio_audio = fullfile(path_actual, '..', 'audio');

% --- Su implementación aquí ---
% Generar cada señal usando suma_armonicos y guardarla con audiowrite.
% Recuerde escalar la señal al rango [-1, 1] antes de guardar para
% evitar recorte (clipping).

% s1: componente en F0 solamente

[t,y]=suma_armonicos(F0,[1],[1],Fs,D);

valor_pico = max(abs(y));

if valor_pico>0
  y_normalizado = y/valor_pico;
else
  y_normalizado=y;
end

path_final = fullfile(directorio_audio, 's1.wav');

audiowrite(path_final, y_normalizado.', Fs, 'BitsPerSample', 16);

% s2: suma de F0, 2*F0, 3*F0

[t,y]=suma_armonicos(F0,[1, 2, 3],[0.6, 0.3, 0.2],Fs,D);

valor_pico = max(abs(y));

if valor_pico>0
  y_normalizado = y/valor_pico;
else
  y_normalizado=y;
end

path_final = fullfile(directorio_audio, 's2.wav');

audiowrite(path_final, y_normalizado.', Fs, 'BitsPerSample', 16);

% s3: suma de 2*F0, 3*F0, 4*F0  (sin F0)

[t,y]=suma_armonicos(F0,[2, 3, 4],[1, 1, 1],Fs,D);

valor_pico = max(abs(y));

if valor_pico>0
  y_normalizado = y/valor_pico;
else
  y_normalizado=y;
end

path_final = fullfile(directorio_audio, 's3.wav');

audiowrite(path_final, y_normalizado.', Fs, 'BitsPerSample', 16);

% s4: componente en 2*F0 solamente

[t,y]=suma_armonicos(F0,[2],[1],Fs,D);

valor_pico = max(abs(y));

if valor_pico>0
  y_normalizado = y/valor_pico;
else
  y_normalizado=y;
end

path_final = fullfile(directorio_audio, 's4.wav');

audiowrite(path_final, y_normalizado.', Fs, 'BitsPerSample', 16);

% s5: suma de 2*F0, 3*F0, 4*F0 más ruido blanco de amplitud 0.05

[t,y]=suma_armonicos(F0,[2, 3, 4],[1, 1, 1],Fs,D);

%Generación de ruido blanco
ruido=0.05*randn(1,length(t));

y=y+ruido;

valor_pico = max(abs(y));

if valor_pico>0
  y_normalizado = y/valor_pico;
else
  y_normalizado=y;
end

path_final = fullfile(directorio_audio, 's5.wav');

audiowrite(path_final, y_normalizado.', Fs, 'BitsPerSample', 16);
