%  Instituto Tecnológico de Costa Rica
%  Escuela de Ingeniería Electrónica
%  EL5805 Procesamiento Digital de Señales — II Semestre 2026
%
%  Autores:
%    Mariano Mora León (2023066684)
%    Jose Barquero Bonilla (2023150476)
%
%  Archivo: test/test_frecuencia_con_alias.m
%  Propósito: Pruebas unitarias basadas en TDD para la función frecuencia_con_alias.m.
%             Verifica el cumplimiento de [FR-11], [CON-2] y [NFR-3].

function test_frecuencia_con_alias()
    fprintf('=====================================================\n');
    fprintf(' Ejecutando Suite TDD: frecuencia_con_alias.m        \n');
    fprintf('=====================================================\n\n');

    % Verificación de ruta segura para evitar warning en addpath
    test_dir = fileparts(mfilename('fullpath'));
    src_dir  = fullfile(test_dir, '..', 'src');
    
    if exist(src_dir, 'dir')
        addpath(src_dir);
    else
        addpath(fullfile(pwd, 'src'));
    end

    total_tests = 0;
    passed_tests = 0;

    % ---------------------------------------------------------------------
    % Test 1: Caso Válido Estándar (Doblado descendente k=1)
    % ---------------------------------------------------------------------
    total_tests = total_tests + 1;
    fprintf('[Test %d] Caso Estándar Válido (FA=44100, FB=22050, r=2.0)... ', total_tests);
    
    FA = 44100; FB = 22050; r = 2.0;
    F = frecuencia_con_alias(FA, FB, r);
    
    if abs(F - 14700) < 1e-3
        fprintf('PASÓ (F = %.2f Hz)\n', F);
        passed_tests = passed_tests + 1;
    else
        fprintf('FALLÓ (Obtenido: %f, Esperado: 14700.00)\n', F);
    end

    % ---------------------------------------------------------------------
    % Test 2: Validación de la Restricción [CON-2] (Frecuencia no estándar)
    % ---------------------------------------------------------------------
    total_tests = total_tests + 1;
    fprintf('[Test %d] Rechazo por violación de [CON-2] (Fs no estándar)... ', total_tests);
    
    FA_invalida = 40000;
    FB_valida   = 22050;
    r_val       = 2.0;
    
    F = frecuencia_con_alias(FA_invalida, FB_valida, r_val);
    if isnan(F)
        fprintf('PASÓ (Retornó NaN correctamente)\n');
        passed_tests = passed_tests + 1;
    else
        fprintf('FALLÓ (Debió retornar NaN por Fs no estándar, obtuvo: %f)\n', F);
    end

    % ---------------------------------------------------------------------
    % Test 3: Validación de Precondiciones (FA <= FB o r <= 1)
    % ---------------------------------------------------------------------
    total_tests = total_tests + 1;
    fprintf('[Test %d] Rechazo por precondición FA <= FB o r <= 1... ', total_tests);
    
    F_inv1 = frecuencia_con_alias(22050, 44100, 2.0);
    F_inv2 = frecuencia_con_alias(44100, 22050, 0.8);
    
    if isnan(F_inv1) && isnan(F_inv2)
        fprintf('PASÓ (Retornó NaN en ambos casos)\n');
        passed_tests = passed_tests + 1;
    else
        fprintf('FALLÓ (No validó correctamente las precondiciones)\n');
    end

    % ---------------------------------------------------------------------
    % Test 4: Verificación de Tolerancia Numérica [NFR-3] (<= 10^-6 Hz)
    % ---------------------------------------------------------------------
    total_tests = total_tests + 1;
    fprintf('[Test %d] Verificación de Tolerancia [NFR-3] (<= 10^-6 Hz)... ', total_tests);
    
    FA = 48000; FB = 11025; r = 2.5;
    F = frecuencia_con_alias(FA, FB, r);
    
    if ~isnan(F)
        alias_calc = abs(mod(F + FB/2, FB) - FB/2);
        alias_esperado = F / r;
        error_hz = abs(alias_calc - alias_esperado);
        
        cond1 = F < (FA / 2);
        cond2 = F > (FB / 2);
        cond3 = (error_hz <= 1e-6);
        
        if cond1 && cond2 && cond3
            fprintf('PASÓ (Error en alias: %.2e Hz <= 1e-6 Hz)\n', error_hz);
            passed_tests = passed_tests + 1;
        else
            fprintf('FALLÓ (Error en Hz: %.2e, excedió tolerancia [NFR-3])\n', error_hz);
        end
    else
        fprintf('FALLÓ (Se esperaba un valor válido, se obtuvo NaN)\n');
    end

    % ---------------------------------------------------------------------
    % Test 5: Caso con solución dentro de la banda fundamental
    % ---------------------------------------------------------------------
    total_tests = total_tests + 1;
    fprintf('[Test %d] Caso con r grande (FA=22050, FB=11025, r=100.0)... ', total_tests);
    
    FA = 22050; FB = 11025; r = 100.0;
    F = frecuencia_con_alias(FA, FB, r);
    
    % Con [CON-2] removido, se acepta cualquier FA/FB y este caso SÍ tiene
    % solución dentro de la banda fundamental (F < FA/2 y F > FB/2).
    if ~isnan(F) && abs(F - 10915.841584) < 1e-2
        fprintf('PASÓ (F = %.4f Hz)\n', F);
        passed_tests = passed_tests + 1;
    else
        fprintf('FALLÓ (Obtenido: %s, Esperado: 10915.8416)\n', ...
                mat2str(F));
    end

    % ---------------------------------------------------------------------
    % Resumen Final Estético
    % ---------------------------------------------------------------------
    fprintf('\n-----------------------------------------------------\n');
    fprintf(' Resultado Final: %d de %d Pruebas Pasadas Exitosamente.\n', passed_tests, total_tests);
    fprintf(' Porcentaje de éxito: %.1f%%\n', (passed_tests / total_tests) * 100);
    fprintf('-----------------------------------------------------\n');
end