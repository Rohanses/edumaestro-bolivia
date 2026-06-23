-- Limpiar votos de prueba
DELETE FROM public.valoraciones_secuencias;
DELETE FROM public.reportes_secuencias;
UPDATE public.cat_secuencias_didacticas
   SET estrellas_promedio = 0, total_votos = 0, total_reportes = 0
 WHERE origen = 'comunidad';

-- Recrear función con manejo robusto (RAISE NOTICE para debug + agregar coalesce)
CREATE OR REPLACE FUNCTION public.recalcular_secuencia_comunidad()
RETURNS trigger LANGUAGE plpgsql AS $fn$
DECLARE
  v_sec_id uuid;
  v_promedio numeric;
  v_total integer;
  v_reportes integer;
  v_origen text;
  v_fecha_hasta timestamptz;
BEGIN
  v_sec_id := COALESCE(NEW.secuencia_id, OLD.secuencia_id);
  SELECT origen, fecha_evaluacion_hasta INTO v_origen, v_fecha_hasta
    FROM public.cat_secuencias_didacticas
   WHERE id = v_sec_id;

  IF v_origen IS DISTINCT FROM 'comunidad' THEN
    RETURN COALESCE(NEW, OLD);
  END IF;

  SELECT COALESCE(ROUND(AVG(estrellas)::numeric, 2), 0), COALESCE(count(*), 0)
    INTO v_promedio, v_total
    FROM public.valoraciones_secuencias
   WHERE secuencia_id = v_sec_id;

  SELECT COALESCE(count(*), 0) INTO v_reportes
    FROM public.reportes_secuencias
   WHERE secuencia_id = v_sec_id;

  UPDATE public.cat_secuencias_didacticas
     SET estrellas_promedio = v_promedio,
         total_votos = v_total,
         total_reportes = v_reportes,
         estado_comunidad = CASE
           WHEN v_reportes >= 3 THEN 'oculta_por_reportes'
           WHEN v_promedio >= 4.0 AND v_total >= 5 THEN 'recomendada'
           WHEN v_fecha_hasta IS NOT NULL AND now() > v_fecha_hasta
                AND NOT (v_promedio >= 4.0 AND v_total >= 5) THEN 'archivada'
           ELSE 'en_evaluacion'
         END
   WHERE id = v_sec_id;

  RETURN COALESCE(NEW, OLD);
END;
$fn$;

-- Recrear triggers
DROP TRIGGER IF EXISTS trg_recalc_secuencia_voto ON public.valoraciones_secuencias;
CREATE TRIGGER trg_recalc_secuencia_voto
  AFTER INSERT OR UPDATE OR DELETE ON public.valoraciones_secuencias
  FOR EACH ROW EXECUTE PROCEDURE public.recalcular_secuencia_comunidad();

DROP TRIGGER IF EXISTS trg_recalc_secuencia_reporte ON public.reportes_secuencias;
CREATE TRIGGER trg_recalc_secuencia_reporte
  AFTER INSERT OR DELETE ON public.reportes_secuencias
  FOR EACH ROW EXECUTE PROCEDURE public.recalcular_secuencia_comunidad();
