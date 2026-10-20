-- Dos correcciones de la revisión del sistema (20-10-2026)
--
-- 1) Los momentos que escribe un maestro ya no se mezclan con el catálogo.
--    `guardarSecuenciaPersonal` guarda los cuatro momentos de la secuencia en
--    `cat_momentos_formativos`, la misma tabla del catálogo oficial, y nada
--    decía de quién eran. Los niveles sin secuencias (Inicial, BTH, CEA) y
--    Educación Especial leen esa tabla por nivel y área o por contenido, así
--    que el texto de un maestro —incluso de una secuencia PERSONAL— podía salir
--    en el PDC de otro. Desde ahora cada momento sabe quién lo escribió, la app
--    toma del catálogo sólo los que no tienen autor, y la lectura de los ajenos
--    sigue el mismo permiso que su secuencia.
--
-- 2) Un maestro ya no puede cambiar quién lo refirió. `solo_propio_users`
--    deja editar la fila propia completa; `proteger_rol_plan` congelaba rol,
--    plan y créditos, pero no `referido_por` ni `recompensa_referido_at`, y con
--    eso se podía cobrar el crédito de referido de uno mismo. Las únicas
--    escrituras legítimas son el alta (INSERT, que este trigger no toca) y
--    `premiar_referido`, que ya enciende `app.gasto_credito`.
--
-- Orden de despliegue: el de siempre, primero el frontend. La app nueva lee
-- los momentos con `select('*')` y filtra `created_by` si existe, así que
-- funciona con y sin esta migración; y la de hoy funciona con ella.
-- Idempotente.

-- ── 1. Momentos con autor ───────────────────────────────────────────────────
ALTER TABLE public.cat_momentos_formativos
  ADD COLUMN IF NOT EXISTS created_by uuid DEFAULT auth.uid()
    REFERENCES auth.users(id) ON DELETE SET NULL;

CREATE INDEX IF NOT EXISTS idx_cat_momentos_created_by
  ON public.cat_momentos_formativos (created_by)
  WHERE created_by IS NOT NULL;

-- Los que ya están: su autor es el de la secuencia que los usa.
UPDATE public.cat_momentos_formativos m
   SET created_by = s.created_by
  FROM public.cat_secuencias_didacticas s
 WHERE m.created_by IS NULL
   AND s.created_by IS NOT NULL
   AND s.origen IN ('personal', 'comunidad')
   AND m.id IN (s.practica_id, s.teoria_id, s.produccion_id, s.valoracion_id);

-- Cuatro momentos de un guardado que falló el 18-08 (la secuencia nunca se
-- creó): escritos por un maestro, sin autor recuperable y sin uso. Se borran
-- sólo si siguen sin secuencia.
DELETE FROM public.cat_momentos_formativos m
 WHERE m.id IN ('43f99a3e-8e12-4f7b-98eb-385ca7824050',
                'f7ccf913-6705-4116-89ec-93eb945d54f3',
                'caed1723-b0ba-41d9-8247-a5f73847f23e',
                'a0431ad9-ade9-4795-bf6b-040d9c466903')
   AND NOT EXISTS (
     SELECT 1 FROM public.cat_secuencias_didacticas s
      WHERE m.id IN (s.practica_id, s.teoria_id, s.produccion_id, s.valoracion_id));

-- Sólo se crean momentos propios.
DROP POLICY IF EXISTS momentos_insert_auth ON public.cat_momentos_formativos;
DROP POLICY IF EXISTS momentos_insert_propios ON public.cat_momentos_formativos;
CREATE POLICY momentos_insert_propios ON public.cat_momentos_formativos
  FOR INSERT TO authenticated
  WITH CHECK (created_by = (SELECT auth.uid()));

-- Lectura: el catálogo oficial, lo propio, y lo ajeno sólo si su secuencia de
-- comunidad está a la vista (como en `secuencias_lectura`). Admin, todo.
DROP POLICY IF EXISTS catalogo_lectura_auth ON public.cat_momentos_formativos;
DROP POLICY IF EXISTS momentos_lectura ON public.cat_momentos_formativos;
CREATE POLICY momentos_lectura ON public.cat_momentos_formativos
  FOR SELECT TO authenticated
  USING (
    created_by IS NULL
    OR created_by = (SELECT auth.uid())
    OR (SELECT public.is_admin())
    OR EXISTS (
      SELECT 1 FROM public.cat_secuencias_didacticas s
       WHERE s.origen = 'comunidad'
         AND s.estado_comunidad IN ('en_evaluacion', 'recomendada')
         AND cat_momentos_formativos.id IN (s.practica_id, s.teoria_id, s.produccion_id, s.valoracion_id))
  );

-- ── 2. El referido no se edita desde la app ─────────────────────────────────
CREATE OR REPLACE FUNCTION public.proteger_rol_plan()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
BEGIN
  IF NOT public.is_admin() THEN
    NEW.rol        := OLD.rol;
    NEW.plan       := OLD.plan;
    NEW.plan_vence := OLD.plan_vence;
    -- `app.gasto_credito` la encienden sólo funciones del servidor (el gate
    -- al descontar y premiar_referido); nunca llega desde la app.
    IF COALESCE(current_setting('app.gasto_credito', true), '') <> '1' THEN
      NEW.creditos               := OLD.creditos;
      NEW.referido_por           := OLD.referido_por;
      NEW.recompensa_referido_at := OLD.recompensa_referido_at;
    END IF;
  END IF;
  RETURN NEW;
END;
$function$;
