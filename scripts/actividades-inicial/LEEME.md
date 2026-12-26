# Actividades propias para los contenidos de Inicial

Inicial no tiene secuencias didácticas: el PDC arma cada semana con los momentos
y los criterios del **campo** (`cat_momentos_formativos` y
`cat_criterios_evaluacion` con `nivel = 'Inicial'`). Esos momentos se elegían por
parecido con el título del contenido, y los criterios eran siempre los primeros
2·3·3 del campo, sin grado y cada uno de un tema concreto.

Aquí se escriben, para cada uno de los **585 contenidos** de Inicial del catálogo
(291 enunciados oficiales de RM 1040/2022 y 294 páginas de los Textos de
Aprendizaje 2025), 4 momentos y 3 criterios atados por `contenido_id`:

| Columna TSV | Va a                                         |
|-------------|----------------------------------------------|
| 1           | id local (`I0001`…, ver `temas.json`)        |
| 2–5         | Práctica · Teoría · Producción · Valoración   |
| 6–8         | SER (actitudinal) · SABER (conceptual) · HACER (procedimental) |

Sin DECIDIR: en Educación Regular no lleva criterio (RM 0001/2026, Art. 29 II).

## Cómo se usa

```sh
python3 scripts/actividades-inicial/generar.py
```

Valida cada fila (8 campos, id conocido, sin repetidos, ningún campo de menos de
15 caracteres, los 585 presentes) y escribe
`supabase/migrations/2026-12-25-actividades-contenidos-inicial.sql`: un bloque
`DO` por contenido que busca el contenido por nivel, área, grado, trimestre y
título, y agrega sus momentos o sus criterios **sólo si todavía no tiene**. Por
eso es idempotente y no pisa lo que alguien ya haya cargado a mano.

## Orden de despliegue

Primero el frontend (el cambio de `secuenciasSinteticasSinCatalogo` en
`src/lib/catalogoQueries.js`), después la migración. Con la app anterior, los
criterios atados a un contenido entrarían al reparto «primeros 2·3·3» del campo
y saldrían en el PDC de otros temas.

## Revertir

```sql
DELETE FROM public.cat_momentos_formativos  WHERE nivel = 'Inicial' AND notas = 'Ampliación 2026-12: actividades propias del contenido de Inicial';
DELETE FROM public.cat_criterios_evaluacion WHERE nivel = 'Inicial' AND notas = 'Ampliación 2026-12: actividades propias del contenido de Inicial';
```

## Probado

Postgres 16 local con `catalogo-schema.sql` + los 585 contenidos: la primera
corrida crea 2.336 momentos (584 × 4: uno ya tenía un momento propio y se saltó)
y 1.755 criterios (585 × 3); la segunda no agrega nada.
