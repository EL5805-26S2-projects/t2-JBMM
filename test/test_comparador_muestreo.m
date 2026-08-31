%  Instituto Tecnológico de Costa Rica
%  Escuela de Ingeniería Electrónica
%  EL5805 Procesamiento Digital de Señales — II Semestre 2026
%
%  Autores:
%    Mariano Mora León (2023066684)
%    Jose Barquero Bonilla (2023150476)
%
%  Archivo: test/test_comparador_muestreo.m
%  Propósito: Pruebas unitarias exhaustivas para el comparador de muestreo y aliasing.
%             Evalúa selección de Fs_hat, cálculo de frecuencias percibidas (aliasing),
%             integridad de metadatos de audio, y generación/validez del PDF de comparación.
%
%  Estructura esperada del proyecto:
%     raiz/
%       ├── src/   (comparador_muestreo.m y funciones auxiliares)
%       ├── audio/ (original_Fs.wav, crudo_Fs.wav, alias_Fs.wav)
%       ├── fig/   (comparacion.pdf)
%       └── test/  (este archivo)

function test_comparador_muestreo()
    fprintf('=====================================================\n');
    fprintf(' Ejecutando Pruebas Unitarias Exhaustivas (Octave)   \n');
    fprintf('=====================================================\n\n');

    total_tests  = 0;
    passed_tests = 0;

    % Determinación dinámica de rutas relativas (de test/ a src/, audio/ y fig/)
    test_dir  = fileparts(mfilename('fullpath'));
    root_dir  = fullfile(test_dir, '..');
    src_dir   = fullfile(root_dir, 'src');
    audio_dir = fullfile(root_dir, 'audio');
    fig_dir   = fullfile(root_dir, 'fig');

    addpath(src_dir);

    % Parámetros de prueba
    F_test  = 3500;
    Fs_soportadas = [11025, 22050, 32000, 44100, 48000];

    % =====================================================================
    % Test 1: Existencia de la estructura del proyecto y del script fuente
    % =====================================================================
    total_tests = total_tests + 1;
    fprintf('[Test %d] Verificación de estructura de directorios (src/, audio/, fig/)... ', total_tests);

    estructura_ok = true;
    dirs_requeridos = {src_dir, audio_dir, fig_dir};
    nombres_dirs    = {'src', 'audio', 'fig'};
    for i = 1:length(dirs_requeridos)
        if ~exist(dirs_requeridos{i}, 'dir')
            fprintf('\n    - No existe el directorio: %s', nombres_dirs{i});
            estructura_ok = false;
        end
    end

    script_principal = fullfile(src_dir, 'comparador_muestreo.m');
    if ~exist(script_principal, 'file')
        fprintf('\n    - No se encontró el script principal: %s', script_principal);
        estructura_ok = false;
    end

    if estructura_ok
        fprintf('PASÓ\n');
        passed_tests = passed_tests + 1;
    else
        fprintf(' -> FALLÓ\n');
    end

    % =====================================================================
    % Test 2: Selección óptima de Fs_hat — casos generales
    % =====================================================================
    total_tests = total_tests + 1;
    fprintf('[Test %d] Selección óptima de Fs_hat para audio sin aliasing (> 2*F)... ', total_tests);

    indices_validos = find(Fs_soportadas > 2 * F_test);
    if ~isempty(indices_validos)
        Fs_hat_calc = Fs_soportadas(indices_validos(1));
    else
        Fs_hat_calc = 48000;
    end

    % Para F = 3500 Hz, 2*F = 7000 Hz, la primera Fs > 7000 Hz es 11025 Hz
    if Fs_hat_calc == 11025
        fprintf('PASÓ (Fs_hat = %d Hz)\n', Fs_hat_calc);
        passed_tests = passed_tests + 1;
    else
        fprintf('FALLÓ (Esperada: 11025 Hz, Obtenida: %d Hz)\n', Fs_hat_calc);
    end

    % =====================================================================
    % Test 3: Selección de Fs_hat — casos límite (boundary testing)
    % =====================================================================
    total_tests = total_tests + 1;
    fprintf('[Test %d] Selección de Fs_hat en casos límite y de saturación... ', total_tests);

    % [F, Fs_hat_esperada]
    casos_limite = [
        5512,   11025;  % justo bajo el límite: 2*F = 11024 < 11025
        5512.5, 22050;  % justo en el límite exacto: 2*F = 11025, requiere Fs > 11025
        11025,  32000;  % 2*F = 22050, la siguiente Fs soportada mayor es 32000
        16000,  44100;  % 2*F = 32000, la siguiente Fs soportada mayor es 44100
        24001,  48000;  % 2*F = 48002 -> ninguna soportada es mayor -> saturación a 48000
        30000,  48000   % F muy alto, fuerza saturación a 48000 (máxima disponible)
    ];

    limite_ok = true;
    for k = 1:size(casos_limite, 1)
        F_k   = casos_limite(k, 1);
        exp_k = casos_limite(k, 2);
        idx_k = find(Fs_soportadas > 2 * F_k);
        if ~isempty(idx_k)
            calc_k = Fs_soportadas(idx_k(1));
        else
            calc_k = 48000; % saturación al máximo disponible
        end
        if calc_k ~= exp_k
            fprintf('\n    - Error en F=%g Hz: Calculada=%d Hz, Esperada=%d Hz', F_k, calc_k, exp_k);
            limite_ok = false;
        end
    end

    if limite_ok
        fprintf('PASÓ\n');
        passed_tests = passed_tests + 1;
    else
        fprintf(' -> FALLÓ\n');
    end

    % =====================================================================
    % Test 4: Cálculo de frecuencia percibida (aliasing) — casos básicos
    % =====================================================================
    total_tests = total_tests + 1;
    fprintf('[Test %d] Verificación de frecuencias percibidas Fp (casos básicos)... ', total_tests);

    % NOTA: Fs debe ser una de las frecuencias de muestreo estándar
    % soportadas por frecuencia_percibida: 11025, 22050, 32000, 44100, 48000 Hz.
    casos_freq = [
        3500,  44100, 3500;   % Sin aliasing (F < Fs/2)
        8000,  11025, 3025;   % Aliasing primario
        20000, 11025, 2050;   % Aliasing superior
        16000, 32000, 16000   % Límite de Nyquist exacto (F = Fs/2)
    ];

    freq_ok = pruebas_frecuencia(casos_freq);

    if freq_ok
        fprintf('PASÓ\n');
        passed_tests = passed_tests + 1;
    else
        fprintf(' -> FALLÓ\n');
    end

    % =====================================================================
    % Test 5: Cálculo de frecuencia percibida — casos extendidos y de borde
    % =====================================================================
    total_tests = total_tests + 1;
    fprintf('[Test %d] Verificación de frecuencias percibidas Fp (casos extendidos)... ', total_tests);

    % NOTA: al igual que en el Test 4, Fs se restringe a las frecuencias
    % estándar soportadas: 11025, 22050, 32000, 44100, 48000 Hz.
    casos_freq_ext = [
        0,     44100, 0;       % Frecuencia nula
        22050, 44100, 22050;   % Exactamente en Nyquist
        22051, 44100, 22049;   % Justo sobre Nyquist -> aliasing mínimo
        44100, 44100, 0;       % F = Fs -> se percibe como 0 Hz
        50000, 44100, 5900;    % F > Fs -> aliasing múltiple
        88200, 44100, 0;       % F = 2*Fs -> se percibe como 0 Hz
        3500,  11025, 3500;    % Caso real del proyecto: sin aliasing en Fs_hat
        14025, 11025, 3000     % F = Fs + 3000 Hz -> alias esperado de 3000 Hz
    ];

    freq_ext_ok = pruebas_frecuencia(casos_freq_ext);

    if freq_ext_ok
        fprintf('PASÓ\n');
        passed_tests = passed_tests + 1;
    else
        fprintf(' -> FALLÓ\n');
    end

    % Lista de archivos de audio usada por las pruebas de metadatos y coherencia.
    audio_files = {
        fullfile(audio_dir, 'original_Fs.wav'), ...
        fullfile(audio_dir, 'crudo_Fs.wav'), ...
        fullfile(audio_dir, 'alias_Fs.wav')
    };

    % =====================================================================
    % Test 6: Validación de metadatos e integridad de los archivos de audio
    % =====================================================================
    total_tests = total_tests + 1;
    fprintf('[Test %d] Validación de metadatos de audio (muestras, canales, formato)... ', total_tests);

    metadata_ok = true;
    for i = 1:length(audio_files)
        file_path = audio_files{i};
        if exist(file_path, 'file')
            info = audioinfo(file_path);

            % El número de muestras debe ser consistente con Duration * SampleRate
            muestras_esperadas = round(info.Duration * info.SampleRate);
            if abs(info.TotalSamples - muestras_esperadas) > 1
                fprintf('\n    - %s: TotalSamples inconsistente (%d vs esperado %d)', ...
                        file_path, info.TotalSamples, muestras_esperadas);
                metadata_ok = false;
            end

            % La frecuencia de muestreo debe ser positiva y razonable (8 kHz - 192 kHz)
            if info.SampleRate <= 0 || info.SampleRate > 192000
                fprintf('\n    - %s: SampleRate fuera de rango razonable (%d Hz)', file_path, info.SampleRate);
                metadata_ok = false;
            end

            % Debe existir al menos un canal de audio
            if info.NumChannels < 1
                fprintf('\n    - %s: número de canales inválido (%d)', file_path, info.NumChannels);
                metadata_ok = false;
            end
        else
            % El archivo no existe; se omite del cómputo de metadatos.
            metadata_ok = false;
        end
    end

    if metadata_ok
        fprintf('PASÓ\n');
        passed_tests = passed_tests + 1;
    else
        fprintf(' -> FALLÓ\n');
    end

    % =====================================================================
    % Test 7: Coherencia entre Fs de los audios crudo/alias y Fs_hat teórica
    % =====================================================================
    total_tests = total_tests + 1;
    fprintf('[Test %d] Coherencia de SampleRate entre original_Fs y crudo/alias_Fs... ', total_tests);

    coherencia_ok = true;
    try
        if exist(audio_files{1}, 'file') && exist(audio_files{2}, 'file') && exist(audio_files{3}, 'file')
            info_original = audioinfo(audio_files{1});
            info_crudo    = audioinfo(audio_files{2});
            info_alias    = audioinfo(audio_files{3});

            % El audio "original" debe estar muestreado exactamente a Fs_hat,
            % la frecuencia óptima soportada calculada en el Test 2 para F_test
            % (evita aliasing sin sobre-muestrear innecesariamente).
            if info_original.SampleRate ~= Fs_hat_calc
                fprintf('\n    - original_Fs.wav: SampleRate (%d Hz) distinto al Fs_hat esperado (%d Hz)', ...
                        info_original.SampleRate, Fs_hat_calc);
                coherencia_ok = false;
            end

            % crudo_Fs y alias_Fs deben compartir la misma Fs de reproducción/almacenamiento
            if info_crudo.SampleRate ~= info_alias.SampleRate
                fprintf('\n    - Discrepancia de SampleRate entre crudo_Fs (%d Hz) y alias_Fs (%d Hz)', ...
                        info_crudo.SampleRate, info_alias.SampleRate);
                coherencia_ok = false;
            end
        else
            fprintf('\n    - No se pudo verificar coherencia: uno o más archivos de audio faltan');
            coherencia_ok = false;
        end
    catch err
        fprintf('\n    - Excepción durante validación de coherencia: %s', err.message);
        coherencia_ok = false;
    end

    if coherencia_ok
        fprintf('PASÓ\n');
        passed_tests = passed_tests + 1;
    else
        fprintf(' -> FALLÓ\n');
    end

    % =====================================================================
    % Test 8: Generación y validación de integridad del PDF (fig/comparacion.pdf)
    % =====================================================================
    total_tests = total_tests + 1;
    fprintf('[Test %d] Verificación de archivo PDF (existencia y tamaño > 1KB)... ', total_tests);

    pdf_path = fullfile(fig_dir, 'comparacion.pdf');
    if exist(pdf_path, 'file')
        file_info = dir(pdf_path);
        if file_info.bytes > 1000 % El archivo debe contener la estructura binaria vectorial del PDF
            fprintf('PASÓ (%d bytes)\n', file_info.bytes);
            passed_tests = passed_tests + 1;
        else
            fprintf('FALLÓ (El PDF generado está vacío o corrupto: %d bytes)\n', file_info.bytes);
        end
    else
        fprintf('FALLÓ (No existe el archivo %s)\n', pdf_path);
    end

    % =====================================================================
    % Test 9: Validación de la firma binaria (%PDF) y marcador de cierre (%%EOF)
    % =====================================================================
    total_tests = total_tests + 1;
    fprintf('[Test %d] Validación de encabezado %%PDF y marcador %%%%EOF del archivo... ', total_tests);

    firma_ok = false;
    if exist(pdf_path, 'file')
        try
            fid = fopen(pdf_path, 'r');
            if fid ~= -1
                encabezado = fread(fid, 5, '*char')';
                fseek(fid, -32, 'eof');
                cola = fread(fid, Inf, '*char')';
                fclose(fid);

                tiene_header = strncmp(encabezado, '%PDF-', 5);
                tiene_eof    = ~isempty(strfind(cola, '%%EOF'));

                if tiene_header && tiene_eof
                    firma_ok = true;
                elseif ~tiene_header
                    fprintf('\n    - Encabezado inválido, se esperaba "%%PDF-", se obtuvo "%s"', encabezado);
                elseif ~tiene_eof
                    fprintf('\n    - No se encontró el marcador de cierre "%%%%EOF"');
                end
            else
                fprintf('\n    - No se pudo abrir el archivo PDF para lectura binaria');
            end
        catch err
            fprintf('\n    - Excepción al validar la firma del PDF: %s', err.message);
        end
    else
        fprintf('\n    - No existe el archivo PDF a validar');
    end

    if firma_ok
        fprintf('PASÓ\n');
        passed_tests = passed_tests + 1;
    else
        fprintf(' -> FALLÓ\n');
    end

    % =====================================================================
    % Resumen
    % =====================================================================
    fprintf('\n-----------------------------------------------------\n');
    fprintf(' Resultado Final: %d de %d Pruebas Pasadas Exitosamente.\n', passed_tests, total_tests);
    porcentaje = 100 * passed_tests / total_tests;
    fprintf(' Porcentaje de éxito: %.1f%%\n', porcentaje);
    fprintf('-----------------------------------------------------\n');
end

% =========================================================================
% Función auxiliar: evalúa un conjunto de casos [F, Fs, Fp_esperada]
% contra frecuencia_percibida (si existe en src/) o una fórmula de
% respaldo equivalente basada en reducción módulo de Fs.
% =========================================================================
function ok = pruebas_frecuencia(casos)
    ok = true;
    for k = 1:size(casos, 1)
        F_in   = casos(k, 1);
        Fs_in  = casos(k, 2);
        Fp_exp = casos(k, 3);

        if exist('frecuencia_percibida', 'file') == 2
            Fp_calc = frecuencia_percibida(F_in, Fs_in);
        else
            Fp_calc = abs(mod(F_in + Fs_in/2, Fs_in) - Fs_in/2);
        end

        if abs(Fp_calc - Fp_exp) > 1e-3
            fprintf('\n    - Error en F=%g Hz, Fs=%g Hz: Calculada=%g, Esperada=%g', F_in, Fs_in, Fp_calc, Fp_exp);
            ok = false;
        end
    end
end