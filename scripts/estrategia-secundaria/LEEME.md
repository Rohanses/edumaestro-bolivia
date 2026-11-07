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

## El banco propio (`banco-secundaria.csv`)

El Anexo 1 trae unas dos actividades por capacidad y área, iguales de 1.° a 6.°, y ninguna
para Lengua Extranjera. El banco suma propuestas escritas a mano, tres por capacidad y por
tramo (1.°-3.° y 4.°-6.°): Lengua Extranjera, Cosmovisiones, Ciencias Sociales y
Comunicación y Lenguajes para empezar. En el PDC van después de las del Ministerio y el
rótulo dice «propuesta basada en el documento», nunca «Anexo 1»; no adjuntan páginas.

El CSV se abre en Excel o Sheets (una fila por actividad; las columnas, en
`generar_banco.py`). Una copia para el dueño vive en la carpeta del proyecto
(`estrategia-secundaria/banco-secundaria.csv`); lo que cambie allí se copia aquí y:

```sh
python3 scripts/estrategia-secundaria/generar_banco.py   # valida y escribe src/lib/estrategiaSecundariaBanco.js
```
