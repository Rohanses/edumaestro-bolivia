-- La Estrategia Nacional guardada en la cuenta del maestro (dueño, 19-10-2026)
--
-- Las marcas de la Ruta de refuerzo (diagnóstico, cierre, estaciones) y lo que
-- el maestro escribe de la experiencia, una fila por maestro y curso. Así no se
-- pierden al cambiar de celular y el reporte de diciembre (1 al 4) sale con
-- datos aunque el maestro no haya encendido el respaldo del Cuaderno.
--
-- Decisiones:
--   • Sin nombres ni RUDE: cada estudiante va por el resumen SHA-256 de su
--     clave (el mismo del QR). Ver src/lib/estrategiaRespaldo.js.
--   • `meta`: nivel, grado, paralelo, área y cuántos estudiantes; es lo que
--     un consolidado del director podría leer más adelante (todavía no).
--   • Tope de tamaño para que nadie use la tabla como depósito.
--
-- Idempotente. Orden de despliegue: primero el frontend (mientras la tabla no
-- exista, la app sigue guardando sólo en el equipo), luego esta migración.

CREATE TABLE IF NOT EXISTS public.estrategia_respaldos (
  docente_id      uuid NOT NULL DEFAULT auth.uid() REFERENCES public.users(id) ON DELETE CASCADE,
  curso_id        text NOT NULL CHECK (char_length(curso_id) BETWEEN 1 AND 120),
  datos           jsonb NOT NULL CHECK (jsonb_typeof(datos) = 'object' AND octet_length(datos::text) <= 300000),
  meta            jsonb NOT NULL DEFAULT '{}'::jsonb CHECK (jsonb_typeof(meta) = 'object' AND octet_length(meta::text) <= 2000),
  actualizado_en  timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (docente_id, curso_id)
);

ALTER TABLE public.estrategia_respaldos ENABLE ROW LEVEL SECURITY;

-- Cada maestro ve y escribe sólo lo suyo.
DROP POLICY IF EXISTS estrategia_respaldos_docente ON public.estrategia_respaldos;
CREATE POLICY estrategia_respaldos_docente ON public.estrategia_respaldos
  FOR ALL TO authenticated
  USING (docente_id = auth.uid())
  WITH CHECK (docente_id = auth.uid());

GRANT SELECT, INSERT, UPDATE, DELETE ON public.estrategia_respaldos TO authenticated;
