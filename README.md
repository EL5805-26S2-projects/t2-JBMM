# Tarea 2 — Muestreo, aliasing y convolución
## EL5805 Procesamiento Digital de Señales · II Semestre 2026
## Instituto Tecnológico de Costa Rica · Escuela de Ingeniería Electrónica

### Integrantes

| Nombre | Carné |
|--------|-------|
|    Jose Bernardo Barquero Bonilla    |    2023150476   |
|    Mariano Mora  Leon  |    2023066684   |

### Plataforma utilizada

Octave versión 10.3

### Instrucciones de ejecución

Para correr los tests básicos de interfaz, desde la raíz del repositorio:

```
cd test
test_ejemplos
```

Los scripts de cada ejercicio se ejecutan de forma independiente
desde `src/`. Los archivos generados quedan en `audio/` y `fig/`.

Todos los comandos siguientes se ejecutan **desde la raíz del
repositorio** y usan octave en modo no-gráfico. Para las funciones
primero se agrega `src/` al path con `addpath('src')`.

### Scripts en `src/` (generan archivos en audio/ y/o fig/)

Algunos scripts no agregan `src/` al path por sí mismos, por lo que se
invocan con `run` (que además sitúa el directorio de trabajo en `src/`,
de modo que las rutas relativas `../audio` y `../fig` apunten bien).

```
# Scripts con manejo propio de rutas (ejecución directa):
octave --no-gui src/visualiza_alias.m             % genera fig/alias_encontrado.pdf
octave --no-gui src/comparador_muestreo.m         % genera audio/*.wav + fig/comparacion.pdf

# Scripts que requieren agregar src/ al path (se ejecutan con run desde la raíz):
octave --no-gui --eval "addpath('src'); run('src/experimento_tono.m')"   % genera audio/s1.wav ... s5.wav
octave --no-gui --eval "addpath('src'); run('src/comparar_nativas.m')"   % genera benchmark.yaml
octave --no-gui --eval "addpath('src'); run('src/visualiza_bordes.m')"   % genera fig/bordes.pdf + audio/filtered_chirp.wav
```

Puedes pasar parámetros por terminal a `visualiza_alias.m`:

```
octave --no-gui src/visualiza_alias.m FA FB r D   % ejemplo: octave --no-gui src/visualiza_alias.m 44100 22050 2 0.0005
```

Puedes pasar parámetros por terminal a `comparador_muestreo.m` (F Fs D):

```
octave --no-gui src/comparador_muestreo.m F Fs D   % ejemplo: octave --no-gui src/comparador_muestreo.m 3500 44100 2
```

### Funciones en `src/` (se invocan con argumentos)

```
octave --no-gui --eval "addpath('src'); analiza_armonico(3, 12)"

octave --no-gui --eval "addpath('src'); [n, y_disc, t_cont, y_cont] = calcula_armonicos(12, 3)"

octave --no-gui --eval "addpath('src'); [t, y] = suma_armonicos(200, [1, 2], [1, 0.5], 22050, 0.1)"

octave --no-gui --eval "addpath('src'); calcula_alias(3500, 44100, 2)"

octave --no-gui --eval "addpath('src'); frecuencia_percibida(4500, 8000)"

octave --no-gui --eval "addpath('src'); frecuencia_con_alias(44100, 22050, 2)"

octave --no-gui --eval "addpath('src'); [t, y] = chirp_triangular()"                % usa valores por defecto
octave --no-gui --eval "addpath('src'); [t, y] = chirp_triangular(200, 5000, 1, 3, 11025)"

octave --no-gui --eval "addpath('src'); [t, y] = chirp_perceptualmente_lineal()"     % usa valores por defecto

octave --no-gui --eval "addpath('src'); h = filtro_gaussiano(31)"

octave --no-gui --eval "addpath('src'); visualiza_armonicos(12)"                     % genera fig/armonicos_N12.pdf
```

### Tests en `test/`

Los tests `test_comparador_muestreo` y `test_frecuencia_con_alias` son
funciones, el resto son scripts. Todos se ejecutan desde la raíz:

```
octave --no-gui test/test_ejemplos.m                    % interfaz (proporcionado por el docente)
octave --no-gui test/test_analiza_armonico.m
octave --no-gui test/test_calcula_armonicos.m
octave --no-gui test/test_suma_armonicos.m
octave --no-gui test/test_filtro_gaussiano.m
octave --no-gui test/test_mi_convolucion.m
octave --no-gui test/test_mi_diferencias.m
octave --no-gui test/test_calcula_alias.m
octave --no-gui test/test_frecuencia_percibida.m
octave --no-gui --eval "run('test/test_frecuencia_con_alias.m')"
octave --no-gui test/test_chirp_perceptualmente_lineal.m
octave --no-gui test/test_visualiza_bordes.m
octave --no-gui --eval "run('test/test_comparador_muestreo.m')"
```
