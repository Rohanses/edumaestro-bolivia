-- Centro de mejoras: el buzón pasa a ser una conversación
--
-- POR QUÉ. En toda la vida del producto hay UNA sugerencia, con 626 usuarios y
-- 731 PDC. No es que a los maestros no les pase nada: es que el buzón vive
-- ÚNICAMENTE como un enlace del pie de página —en el celular queda debajo de la
-- barra de navegación, donde nadie llega— y no tiene vuelta: `sugerencias` sólo
-- guarda tipo, mensaje, email y un booleano `atendida`. El maestro escribe a un
-- cajón y no recibe nada.
--
-- La prueba de lo que cuesta: el fallo de descarga de CEA llevaba semanas y
-- ningún facilitador tuvo dónde avisar en el momento en que le pasó. Se supo
-- por una demostración.
--
-- QUÉ CAMBIA:
--   · `sugerencias` gana estado, contexto y teléfono. Se conserva el nombre de
--     la tabla a propósito: renombrarla obligaría a desplegar base y frontend
--     en el mismo instante, y el buzón actual dejaría de funcionar en medio.
--     En la interfaz se llama «Centro de ayuda».
--   · `sugerencia_mensajes` guarda el hilo: cada respuesta del admin y cada
--     réplica del maestro.
--   · El maestro puede LEER LO SUYO, que hasta hoy no podía: la política de
--     lectura era sólo para admin.

-- ── 1. El reporte: estado, contexto y por dónde responder ───────────────────
ALTER TABLE public.sugerencias
  ADD COLUMN IF NOT EXISTS estado text NOT NULL DEFAULT 'nuevo'
    CHECK (estado IN ('nuevo', 'en_curso', 'resuelto', 'cerrado')),
  -- Lo que la app sabe y el maestro no tiene por qué escribir: pantalla, nivel,
  -- área, grado, id del PDC, versión desplegada y navegador. Sin esto, cada
  -- «no me funciona» cuesta tres idas y vueltas.
  ADD COLUMN IF NOT EXISTS contexto jsonb,
  -- Para responder por WhatsApp. Hoy NINGUNO de los 626 usuarios tiene
  -- teléfono, así que se pide aquí, en el momento en que quiere respuesta.
  ADD COLUMN IF NOT EXISTS telefono text,
  ADD COLUMN IF NOT EXISTS ultima_respuesta_at timestamptz,
  ADD COLUMN IF NOT EXISTS leido_por_maestro_at timestamptz;

-- `atendida` se queda como estaba y sigue mandando en el panel viejo: los dos
-- conviven hasta que el panel nuevo esté desplegado.
UPDATE public.sugerencias SET estado = 'resuelto' WHERE atendida AND estado = 'nuevo';

CREATE INDEX IF NOT EXISTS idx_sugerencias_estado ON public.sugerencias (estado, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_sugerencias_usuario ON public.sugerencias (user_id, created_at DESC);

-- El maestro ve LOS SUYOS (antes sólo el admin veía algo).
DROP POLICY IF EXISTS sugerencias_lee_propias ON public.sugerencias;
CREATE POLICY sugerencias_lee_propias ON public.sugerencias
  FOR SELECT TO authenticated USING (user_id = auth.uid());

-- ── 2. El hilo ──────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.sugerencia_mensajes (
  id            uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  sugerencia_id bigint NOT NULL REFERENCES public.sugerencias(id) ON DELETE CASCADE,
  autor_id      uuid REFERENCES public.users(id) ON DELETE SET NULL,
  -- Quién habla, decidido por la BASE y no por el cliente: un maestro no puede
  -- escribir un mensaje que parezca del equipo.
  es_admin      boolean NOT NULL DEFAULT false,
  mensaje       text NOT NULL CHECK (btrim(mensaje) <> ''),
  created_at    timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_sug_mensajes_hilo
  ON public.sugerencia_mensajes (sugerencia_id, created_at);

ALTER TABLE public.sugerencia_mensajes ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS mensajes_lee_su_hilo ON public.sugerencia_mensajes;
CREATE POLICY mensajes_lee_su_hilo ON public.sugerencia_mensajes
  FOR SELECT TO authenticated USING (
    public.is_admin() OR EXISTS (
      SELECT 1 FROM public.sugerencias s
       WHERE s.id = sugerencia_id AND s.user_id = auth.uid()
    )
  );

-- El maestro responde en SU hilo; el admin, en cualquiera. `es_admin` no se
-- acepta del cliente: lo fija el trigger de abajo.
DROP POLICY IF EXISTS mensajes_escribe_su_hilo ON public.sugerencia_mensajes;
CREATE POLICY mensajes_escribe_su_hilo ON public.sugerencia_mensajes
  FOR INSERT TO authenticated WITH CHECK (
    public.is_admin() OR EXISTS (
      SELECT 1 FROM public.sugerencias s
       WHERE s.id = sugerencia_id AND s.user_id = auth.uid()
    )
  );

-- ── 3. Quién firma el mensaje lo decide la base ─────────────────────────────
CREATE OR REPLACE FUNCTION public.sellar_mensaje_soporte()
RETURNS trigger LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $function$
BEGIN
  NEW.autor_id := auth.uid();
  NEW.es_admin := public.is_admin();
  RETURN NEW;
END; $function$;

DROP TRIGGER IF EXISTS trg_sellar_mensaje_soporte ON public.sugerencia_mensajes;
CREATE TRIGGER trg_sellar_mensaje_soporte
  BEFORE INSERT ON public.sugerencia_mensajes
  FOR EACH ROW EXECUTE FUNCTION public.sellar_mensaje_soporte();

-- ── 4. Una respuesta del equipo mueve el reporte ────────────────────────────
-- `ultima_respuesta_at` es lo que enciende el aviso en la app del maestro. Si
-- se calculara al vuelo habría que leer el hilo entero en cada carga de la
-- cabecera; así basta comparar dos fechas de la misma fila.
CREATE OR REPLACE FUNCTION public.tocar_sugerencia_al_responder()
RETURNS trigger LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $function$
BEGIN
  IF NEW.es_admin THEN
    UPDATE public.sugerencias
       SET ultima_respuesta_at = NEW.created_at,
           estado = CASE WHEN estado = 'nuevo' THEN 'en_curso' ELSE estado END
     WHERE id = NEW.sugerencia_id;
  ELSE
    -- El maestro contesta: vuelve a la cola aunque estuviera dado por resuelto.
    UPDATE public.sugerencias
       SET estado = CASE WHEN estado IN ('resuelto', 'cerrado') THEN 'en_curso' ELSE estado END
     WHERE id = NEW.sugerencia_id;
  END IF;
  RETURN NEW;
END; $function$;

DROP TRIGGER IF EXISTS trg_tocar_sugerencia ON public.sugerencia_mensajes;
CREATE TRIGGER trg_tocar_sugerencia
  AFTER INSERT ON public.sugerencia_mensajes
  FOR EACH ROW EXECUTE FUNCTION public.tocar_sugerencia_al_responder();

-- ── 5. Marcar leído sin abrirle la fila entera al maestro ───────────────────
-- El maestro no puede hacer UPDATE sobre `sugerencias` —podría cambiarse el
-- estado o el mensaje—, así que la única escritura que necesita va por aquí.
CREATE OR REPLACE FUNCTION public.marcar_reporte_leido(p_id bigint)
RETURNS void LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $function$
BEGIN
  UPDATE public.sugerencias
     SET leido_por_maestro_at = now()
   WHERE id = p_id AND user_id = auth.uid();
END; $function$;

-- ── 6. Cuántas respuestas sin leer tiene quien está mirando ─────────────────
-- Lo consulta la cabecera en cada carga: una función es más barata que traerse
-- los reportes con sus hilos para contar en el navegador.
CREATE OR REPLACE FUNCTION public.mis_respuestas_sin_leer()
RETURNS integer LANGUAGE sql STABLE SECURITY DEFINER SET search_path TO 'public'
AS $function$
  SELECT count(*)::integer FROM public.sugerencias
   WHERE user_id = auth.uid()
     AND ultima_respuesta_at IS NOT NULL
     AND ultima_respuesta_at > COALESCE(leido_por_maestro_at, '-infinity'::timestamptz);
$function$;

-- ── 7. El admin responde y cambia el estado ─────────────────────────────────
-- Una sola RPC para las dos cosas: responder dejando el reporte en «en curso» y
-- resolver son el mismo gesto en el panel, y hacerlas por separado abre la
-- puerta a responder sin mover el estado (que es como se llena una bandeja de
-- pendientes que ya están atendidos).
CREATE OR REPLACE FUNCTION public.admin_responder_reporte(
  p_id bigint, p_mensaje text, p_estado text DEFAULT NULL)
RETURNS void LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $function$
BEGIN
  IF NOT public.is_admin() THEN RAISE EXCEPTION 'No autorizado'; END IF;

  IF COALESCE(btrim(p_mensaje), '') <> '' THEN
    INSERT INTO public.sugerencia_mensajes (sugerencia_id, mensaje) VALUES (p_id, p_mensaje);
  END IF;

  IF p_estado IS NOT NULL THEN
    IF p_estado NOT IN ('nuevo', 'en_curso', 'resuelto', 'cerrado') THEN
      RAISE EXCEPTION 'estado_invalido';
    END IF;
    UPDATE public.sugerencias
       SET estado = p_estado,
           -- `atendida` es del panel anterior y sigue vivo mientras convivan.
           atendida = (p_estado IN ('resuelto', 'cerrado'))
     WHERE id = p_id;
  END IF;
END; $function$;
