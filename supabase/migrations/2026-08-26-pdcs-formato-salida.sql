-- `pdcs.formato_salida` — qué formato eligió el maestro, para que el documento
-- que baja del historial sea el mismo que vio en la vista previa.
--
-- POR QUÉ: la fila guardaba las semanas y los criterios, comunes a todos los
-- formatos, pero no cuál se eligió. Al re-descargar, el generador no encontraba
-- `formato` y caía en el de siempre: en Inicial la maestra elegía el globalizado
-- —la tabla oficial de 5 columnas—, lo revisaba en la vista previa, y del
-- historial le bajaba la de 6. Entregaba a su dirección algo que nunca vio.
--
-- Guarda `{ id, objetivoHolistico }` y, cuando el formato es el globalizado,
-- también lo que sólo él calcula: `semanasGlobalizado`, `camposGlobalizado`,
-- `objetivoPeriodo` y `campos`. NULL = el formato de siempre, que es al que se
-- cae solo: por eso las filas viejas no necesitan relleno.
--
-- Columna propia y NO una clave dentro de `pdc_areas` —donde Especial, Modular
-- y Multigrado sí anidan su payload— porque `pdc_areas` tiene que seguir siendo
-- un ARRAY en estos niveles: `clonarPDC` y `evaluacion.js` lo recorren como tal,
-- y `materias_de_pdc()` cuenta sus elementos para cobrar los créditos.
--
-- ADITIVA: la columna es nullable y la app en producción la ignora, así que
-- esta migración se aplica ANTES de desplegar el frontend, no después. La regla
-- inversa de la guía es para las migraciones que RESTRINGEN lo que la app ya
-- prometió; aquí, al revés, el frontend nuevo no puede guardar sin la columna.
--
-- Idempotente: IF NOT EXISTS.
ALTER TABLE public.pdcs
  ADD COLUMN IF NOT EXISTS formato_salida jsonb;

COMMENT ON COLUMN public.pdcs.formato_salida IS
  'Formato de salida elegido y lo que sólo ese formato calcula. NULL = «Con períodos», el de siempre.';
