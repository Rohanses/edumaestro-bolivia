# Estrategia Nacional en Secundaria: de dónde salen los datos

Fuente: «Estrategia Nacional de Fortalecimiento de Logro de Aprendizajes. Orientaciones
Metodológicas según Áreas de Saberes y Conocimientos» (DGES, Minedu 2026), 139 páginas.
El PDF está en `_material-fuente/secuencias-2026/SECUNDARIA_ORIENTACIONES_POR_AREAS.pdf`
(carpeta del proyecto, no en el repositorio).

## Lo escrito a mano

- `src/lib/estrategiaSecundariaDatos.js`: capacidades (punto 3), criterios (5.1), niveles
  (5.2), orientaciones generales (punto 4) y cómo se reconoce cada área. Copiado del documento.
- `resumenes.json`: para cada una de las 114 actividades del Anexo 1, `r` (lo que se hace,
  en una o dos frases) y `e` (la evidencia). Resumido a mano, sin IA. Es lo que va en la
  tabla del PDC; la actividad completa va como imagen de la página.

## Lo generado

```sh
pdftotext -layout SECUNDARIA_ORIENTACIONES_POR_AREAS.pdf acts.txt
node scripts/estrategia-secundaria/extraer.mjs acts.txt SECUNDARIA_ORIENTACIONES_POR_AREAS.pdf > acts.json
node scripts/estrategia-secundaria/generar.mjs acts.json   # escribe src/lib/estrategiaSecundariaActividades.js
```

`extraer.mjs` saca área, capacidad, título y páginas del PDF de cada actividad. Trampas:
«Educación Física» contiene «física» (va antes que Física); las de lógico-matemático de
Física no tienen título (`SIN_TITULO`); a veces «Evidencia» no lleva dos puntos.

Las páginas como imagen (`public/estrategia-secundaria/p-NNN.jpg`, sólo las que usa alguna
actividad, ~14 MB): 

```sh
pdftoppm -f N -l N -r 96 -jpeg -jpegopt quality=62 -singlefile PDF salida
```

No están en el precache de la PWA (los `.jpg` no entran en `globPatterns`): se bajan sólo
cuando el maestro genera un Word con la Estrategia. La página N del PDF es la N−2 impresa.
