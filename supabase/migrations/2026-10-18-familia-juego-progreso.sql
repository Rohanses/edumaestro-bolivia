-- Espacio familia · juegos de los aprendizajes fundamentales (pedido del usuario, 18-10-2026)
--
-- Cada hijo que el padre agregó juega en el celular de la familia y sube por
-- la escalera 🌱 → 🌿 → ⭐ → ✅ «Superado en casa» en cada aprendizaje
-- fundamental del Anexo 1 de la Estrategia Nacional de Fortalecimiento. Esta
-- tabla guarda dónde va, para que no se pierda al cambiar de celular.
--
-- Decisiones:
--   • Una fila por hijo y aprendizaje. Sólo hijos de familia_hijos: los que
--     vienen con código del maestro siguen su Ruta de refuerzo.
--   • `dias`: fechas en que lo logró en ⭐ (hacen falta dos distintas).
--   • `historial`: las últimas rondas (fecha, nivel, solo / con ayuda / no),
--     que es lo que el papá ve en el informe. El frontend lo corta a 30.
--   • Nada del menor que no esté ya en familia_hijos.
--
-- Idempotente. Orden de despliegue: primero el frontend (guarda en el
-- celular mientras esto no exista y lo sube después), luego esta migración.

CREATE TABLE IF NOT EXISTS public.familia_juego_progreso (
  hijo_id      uuid NOT NULL REFERENCES public.familia_hijos(id) ON DELETE CASCADE,
  aprendizaje  text NOT NULL CHECK (aprendizaje ~ '^(mat|cyl)-[1-6]-[a-z]{1,3}-f[0-9]$'),
  padre_id     uuid NOT NULL DEFAULT auth.uid() REFERENCES public.users(id) ON DELETE CASCADE,
  nivel        text NOT NULL DEFAULT 'N' CHECK (nivel IN ('N', 'P', 'L', 'OK')),
  dias         jsonb NOT NULL DEFAULT '[]'::jsonb CHECK (jsonb_typeof(dias) = 'array' AND jsonb_array_length(dias) <= 10),
  historial    jsonb NOT NULL DEFAULT '[]'::jsonb CHECK (jsonb_typeof(historial) = 'array' AND jsonb_array_length(historial) <= 40),
  repaso_en    date,
  creado       timestamptz NOT NULL DEFAULT now(),
  actualizado  timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (hijo_id, aprendizaje)
);
CREATE INDEX IF NOT EXISTS familia_juego_progreso_padre_idx ON public.familia_juego_progreso (padre_id);

ALTER TABLE public.familia_juego_progreso ENABLE ROW LEVEL SECURITY;

-- Cada padre ve y escribe sólo el avance de sus propios hijos.
DROP POLICY IF EXISTS familia_juego_progreso_padre ON public.familia_juego_progreso;
CREATE POLICY familia_juego_progreso_padre ON public.familia_juego_progreso
  FOR ALL TO authenticated
  USING (padre_id = auth.uid())
  WITH CHECK (
    padre_id = auth.uid()
    AND EXISTS (SELECT 1 FROM public.familia_hijos h WHERE h.id = hijo_id AND h.padre_id = auth.uid())
  );

GRANT SELECT, INSERT, UPDATE, DELETE ON public.familia_juego_progreso TO authenticated;
