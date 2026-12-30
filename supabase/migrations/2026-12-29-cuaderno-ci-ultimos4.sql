-- DATOS POR COLEGIO, PASO 1: el C.I. completo sale de los respaldos del Cuaderno (29-12-2026).
--
-- Informe: https://claude.ai/artifact/84oZZjmV2UfHwotKF4hEwz (riesgo 2).
-- NO APLICADA. Necesita el «sí» del dueño que nombre esta migración, y va
-- DESPUÉS de publicar el frontend (CLAUDE.md: primero la app, luego la base):
-- desde esa versión la app ya sube «***1234» (src/lib/ciRespaldo.js); esto
-- recorta lo que quedó guardado antes, también de maestros que ya no entran.
--
-- Misma regla que ocultarCi() en JS: sólo los dígitos, los últimos 4, con
-- «***» delante; vacío queda vacío y lo ya recortado no se toca. Sólo dentro
-- de las listas «students» (unidad activa y unidades.otras).
--
-- actualizado_en NO cambia (se apaga el trigger que lo pone en now()): si
-- cambiara, todos los equipos creerían que la cuenta tiene algo más nuevo y
-- bajarían el cuaderno otra vez.

CREATE OR REPLACE FUNCTION public.ocultar_ci_respaldo(p jsonb)
RETURNS jsonb LANGUAGE plpgsql IMMUTABLE SET search_path = public AS $$
DECLARE
  k text; v jsonb; salida jsonb; s jsonb; lista jsonb; d text; ci text;
BEGIN
  IF jsonb_typeof(p) = 'array' THEN
    SELECT COALESCE(jsonb_agg(public.ocultar_ci_respaldo(e) ORDER BY i), '[]'::jsonb)
      INTO salida FROM jsonb_array_elements(p) WITH ORDINALITY AS t(e, i);
    RETURN salida;
  END IF;
  IF jsonb_typeof(p) IS DISTINCT FROM 'object' THEN RETURN p; END IF;
  salida := '{}'::jsonb;
  FOR k, v IN SELECT * FROM jsonb_each(p) LOOP
    IF k = 'students' AND jsonb_typeof(v) = 'array' THEN
      lista := '[]'::jsonb;
      FOR s IN SELECT e FROM jsonb_array_elements(v) WITH ORDINALITY AS t(e, i) ORDER BY i LOOP
        IF jsonb_typeof(s) = 'object' AND jsonb_typeof(s->'ci') = 'string' THEN
          ci := s->>'ci';
          IF ci <> '' AND left(ci, 3) <> '***' THEN
            d := regexp_replace(ci, '\D', '', 'g');
            s := jsonb_set(s, '{ci}', to_jsonb(CASE WHEN d = '' THEN '' ELSE '***' || right(d, 4) END));
          END IF;
        END IF;
        lista := lista || jsonb_build_array(s);
      END LOOP;
      salida := salida || jsonb_build_object(k, lista);
    ELSE
      salida := salida || jsonb_build_object(k, public.ocultar_ci_respaldo(v));
    END IF;
  END LOOP;
  RETURN salida;
END $$;
REVOKE ALL ON FUNCTION public.ocultar_ci_respaldo(jsonb) FROM public, anon, authenticated;

BEGIN;
ALTER TABLE public.cuaderno_respaldos DISABLE TRIGGER trg_limitar_cuaderno_respaldo;
UPDATE public.cuaderno_respaldos
   SET payload = public.ocultar_ci_respaldo(payload)
 WHERE payload::text ~ '"ci": ?"[^*"][^"]*"';
ALTER TABLE public.cuaderno_respaldos ENABLE TRIGGER trg_limitar_cuaderno_respaldo;
COMMIT;

-- Comprobación (debe dar 0): respaldos que aún llevan un C.I. sin recortar.
-- SELECT count(*) FROM public.cuaderno_respaldos
--  WHERE payload::text ~ '"ci": ?"[^*"][^"]*"';
