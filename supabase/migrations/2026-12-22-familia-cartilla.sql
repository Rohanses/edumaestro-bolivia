-- «Mi cartilla» en la cuenta (dueño, 22-12-2026: «haz crecer la base de CHISPA
-- evitando costos», tomó la sugerencia de guardar las medallas en la cuenta).
--
-- Hasta hoy, qué juegos de la cartilla jugó cada hijo (y con eso, sus medallas
-- por tema) quedaba sólo en el celular (localStorage familia-cartilla:<hijo>):
-- al cambiar de equipo se perdían. Esta tabla guarda esa misma lista.
--
-- Decisiones:
--   • UNA fila por hijo, con la lista de claves de juego ('mat-3-n-f0:vecinos',
--     'ciencia:cn-3-agua'…). Unas 20 letras por juego: cientos de juegos son
--     unos pocos KB por niño, nada para los 500 MB del plan gratis.
--   • Nunca se borra: el celular y la cuenta se SUMAN (progreso.js).
--   • Sólo hijos de familia_hijos; nada nuevo del menor.
--
-- Idempotente. Orden de despliegue: primero el frontend (sin la tabla todo
-- sigue en el celular, como antes) y después esta migración.

CREATE TABLE IF NOT EXISTS public.familia_cartilla (
  hijo_id      uuid PRIMARY KEY REFERENCES public.familia_hijos(id) ON DELETE CASCADE,
  padre_id     uuid NOT NULL DEFAULT auth.uid() REFERENCES public.users(id) ON DELETE CASCADE,
  jugados      jsonb NOT NULL DEFAULT '[]'::jsonb CHECK (
                 jsonb_typeof(jugados) = 'array'
                 AND jsonb_array_length(jugados) <= 3000
                 AND pg_column_size(jugados) <= 150000
               ),
  creado       timestamptz NOT NULL DEFAULT now(),
  actualizado  timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS familia_cartilla_padre_idx ON public.familia_cartilla (padre_id);

ALTER TABLE public.familia_cartilla ENABLE ROW LEVEL SECURITY;

-- Cada padre ve y escribe sólo la cartilla de sus propios hijos.
DROP POLICY IF EXISTS familia_cartilla_padre ON public.familia_cartilla;
CREATE POLICY familia_cartilla_padre ON public.familia_cartilla
  FOR ALL TO authenticated
  USING (padre_id = auth.uid())
  WITH CHECK (
    padre_id = auth.uid()
    AND EXISTS (SELECT 1 FROM public.familia_hijos h WHERE h.id = hijo_id AND h.padre_id = auth.uid())
  );

GRANT SELECT, INSERT, UPDATE ON public.familia_cartilla TO authenticated;
