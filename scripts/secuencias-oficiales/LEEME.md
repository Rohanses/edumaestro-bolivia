# Secuencias para enunciados oficiales sin secuencia

Los enunciados oficiales cargados el 18-08-2026 (`2026-08-18-contenidos-oficiales-*.sql`) entraron
sin secuencia. Si además no tienen «tema hermano» (`src/lib/temaHermano.js`), el PDC llena sus
semanas con actividades neutras (`momentoNeutro`). Este directorio les escribe una secuencia real.

- `temas.json`: los 1081 temas sin secuencia ni hermano (Secundaria S0001–S0953, Primaria
  P0001–P0128), medidos fuera de línea desde el SQL del repositorio con `parse.py`.
- `datos/*.tsv`: una línea por tema, `ID|enfoque|título|Práctica|Teoría|Producción|Valoración|SER|SABER|HACER`.
  Enfoque: `lud`, `inv`, `cre`, `cul`, `pro`, `int`. La etiqueta «(Práctica)» etc. la pone el generador.
- `generar.py`: valida (10 campos, id conocido, sin repetidos, cada campo ≥ 15 caracteres) y escribe
  `supabase/migrations/2026-12-25-secuencias-temas-oficiales.sql`. NO editar el SQL a mano.

**Lengua Originaria no se llena** (regla del dueño): ni el área de Secundaria ni los 12 temas
«Lengua Originaria (LO)» de Comunicación y Lenguajes de Primaria. Por eso salen 1069 de 1081.

La migración es idempotente: busca el contenido por nivel, área, grado, trimestre y título, y sólo
inserta si existe y todavía no tiene secuencia. Probada en un Postgres 16 local con las tablas de
`catalogo-schema.sql` + `schema-secuencias.sql` + columna `origen`: 1069 secuencias, 4276 momentos y
3207 criterios; la segunda corrida no agrega nada. Revertir: borrar de las tres tablas
`WHERE notas = 'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia'`.

Para aplicarla, `scripts/contenidos-oficiales/cargar.py` (no el MCP: son ~3 MB). El script reconoce
los bloques `DO $do$` y los manda en 43 lotes de ~80 KB sin partir ninguno; probado contra el
Postgres local con el mismo resultado.
