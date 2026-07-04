-- ════════════════════════════════════════════════════════════════════
-- Analytics de embudo (primera parte, sin servicios externos ni cookies)
-- ════════════════════════════════════════════════════════════════════
-- POR QUÉ: hoy no sabemos dónde abandona la gente (¿landing? ¿registro?
-- ¿paso 2? ¿descarga?). Con la campaña de videos entrando, necesitamos ver
-- el embudo. Guardamos EVENTOS mínimos en nuestra propia DB: sin cookies,
-- sin trackers de terceros, compatible con la Política de Privacidad.
--
-- QUÉ HACE:
--   1) Tabla eventos_uso (evento + detalles + user opcional).
--   2) RLS: cualquiera inserta (incluso anónimos en la landing) con texto
--      acotado; sólo el admin lee.
--   3) RPC admin_eventos_resumen(): conteos por evento (7 y 30 días) para
--      la pestaña Métricas del panel.
-- Idempotente.
-- ════════════════════════════════════════════════════════════════════

CREATE TABLE IF NOT EXISTS public.eventos_uso (
  id         bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  evento     text NOT NULL CHECK (char_length(evento) BETWEEN 1 AND 40),
  detalles   jsonb NOT NULL DEFAULT '{}'::jsonb,
  user_id    uuid REFERENCES public.users(id) ON DELETE SET NULL,
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_eventos_uso_evento
  ON public.eventos_uso (evento, created_at DESC);

ALTER TABLE public.eventos_uso ENABLE ROW LEVEL SECURITY;

-- Insertar puede cualquiera (la landing se visita sin sesión). El tamaño del
-- payload queda acotado por el CHECK del evento y el límite de detalles.
DROP POLICY IF EXISTS eventos_inserta_todos ON public.eventos_uso;
CREATE POLICY eventos_inserta_todos ON public.eventos_uso
  FOR INSERT TO anon, authenticated
  WITH CHECK (pg_column_size(detalles) <= 1024);

-- Leer, sólo el admin.
DROP POLICY IF EXISTS eventos_lee_admin ON public.eventos_uso;
CREATE POLICY eventos_lee_admin ON public.eventos_uso
  FOR SELECT TO authenticated USING (public.is_admin());

-- ── Resumen para el panel ───────────────────────────────────────────
CREATE OR REPLACE FUNCTION public.admin_eventos_resumen()
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE resultado jsonb;
BEGIN
  IF NOT public.is_admin() THEN
    RAISE EXCEPTION 'No autorizado';
  END IF;
  SELECT jsonb_build_object(
    'ultimos_7d',
      (SELECT COALESCE(jsonb_object_agg(evento, n), '{}'::jsonb)
         FROM (SELECT evento, count(*) n FROM eventos_uso
                WHERE created_at >= now() - interval '7 days'
                GROUP BY evento) t),
    'ultimos_30d',
      (SELECT COALESCE(jsonb_object_agg(evento, n), '{}'::jsonb)
         FROM (SELECT evento, count(*) n FROM eventos_uso
                WHERE created_at >= now() - interval '30 days'
                GROUP BY evento) t)
  ) INTO resultado;
  RETURN resultado;
END;
$$;
GRANT EXECUTE ON FUNCTION public.admin_eventos_resumen() TO authenticated;
