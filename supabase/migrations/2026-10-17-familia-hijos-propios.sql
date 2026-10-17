-- Espacio familia · entrada propia para padres (pedido del usuario, 17-10-2026)
--
-- Hasta ahora una familia sólo entraba con el código que le daba el maestro.
-- Ahora el padre puede agregar a su hijo él mismo, con su colegio y su curso,
-- y practicar en casa los aprendizajes fundamentales del Anexo 1 de la
-- Estrategia Nacional de Fortalecimiento. Sirve además para saber a cuántas
-- unidades educativas llega la plataforma.
--
-- Decisiones:
--   • Datos mínimos del menor: un nombre o apodo, el grado y el paralelo. Sin
--     apellidos, sin RUDE, sin fecha de nacimiento, sin fotos.
--   • El padre acepta que se guarden (consentimiento con fecha).
--   • Si después el maestro le da un código, el padre lo une al mismo hijo
--     (columna `codigo`) y no queda registrado dos veces.
--
-- Idempotente. Orden de despliegue: primero el frontend (tolera que esto no
-- exista todavía), después esta migración.

CREATE TABLE IF NOT EXISTS public.familia_hijos (
  id               uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  padre_id         uuid NOT NULL DEFAULT auth.uid() REFERENCES public.users(id) ON DELETE CASCADE,
  apodo            text NOT NULL CHECK (char_length(btrim(apodo)) BETWEEN 1 AND 40),
  nivel            text NOT NULL CHECK (nivel IN ('Inicial', 'Primaria')),
  grado            smallint NOT NULL CHECK (grado BETWEEN 1 AND 6),
  paralelo         text NOT NULL DEFAULT '' CHECK (char_length(paralelo) <= 3),
  departamento     text NOT NULL CHECK (departamento IN (
                     'Chuquisaca', 'La Paz', 'Cochabamba', 'Oruro', 'Potosí',
                     'Tarija', 'Santa Cruz', 'Beni', 'Pando')),
  municipio        text NOT NULL CHECK (char_length(btrim(municipio)) BETWEEN 2 AND 80),
  unidad_educativa text NOT NULL CHECK (char_length(btrim(unidad_educativa)) BETWEEN 3 AND 120),
  consentimiento   timestamptz NOT NULL,
  codigo           text REFERENCES public.familia_codigos(codigo) ON DELETE SET NULL,
  creado           timestamptz NOT NULL DEFAULT now(),
  actualizado      timestamptz NOT NULL DEFAULT now(),
  -- Inicial sólo tiene 1.er y 2.° año de escolaridad.
  CHECK (nivel = 'Primaria' OR grado <= 2)
);
CREATE INDEX IF NOT EXISTS familia_hijos_padre_idx ON public.familia_hijos (padre_id);
CREATE INDEX IF NOT EXISTS familia_hijos_ue_idx ON public.familia_hijos (departamento, lower(btrim(unidad_educativa)));

ALTER TABLE public.familia_hijos ENABLE ROW LEVEL SECURITY;

-- Cada padre ve y maneja sólo a sus hijos. El código que une, sólo uno que ya
-- canjeó (no puede apropiarse de un código ajeno escribiéndolo aquí).
DROP POLICY IF EXISTS familia_hijos_padre ON public.familia_hijos;
CREATE POLICY familia_hijos_padre ON public.familia_hijos
  FOR ALL TO authenticated
  USING (padre_id = auth.uid())
  WITH CHECK (
    padre_id = auth.uid()
    AND (codigo IS NULL OR public.familia_tengo_vinculo(codigo))
  );

-- Freno a cuentas que no son una familia.
CREATE OR REPLACE FUNCTION public.familia_hijos_limite()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  IF (SELECT count(*) FROM public.familia_hijos WHERE padre_id = NEW.padre_id) >= 10 THEN
    RAISE EXCEPTION 'demasiados_hijos';
  END IF;
  RETURN NEW;
END;
$$;
DROP TRIGGER IF EXISTS familia_hijos_limite ON public.familia_hijos;
CREATE TRIGGER familia_hijos_limite BEFORE INSERT ON public.familia_hijos
  FOR EACH ROW EXECUTE FUNCTION public.familia_hijos_limite();

-- ── Cómo les fue en casa, también sin código ───────────────────────────────
ALTER TABLE public.familia_registros ALTER COLUMN codigo DROP NOT NULL;
ALTER TABLE public.familia_registros
  ADD COLUMN IF NOT EXISTS hijo_id uuid REFERENCES public.familia_hijos(id) ON DELETE CASCADE;
ALTER TABLE public.familia_registros DROP CONSTRAINT IF EXISTS familia_registros_de_quien;
ALTER TABLE public.familia_registros
  ADD CONSTRAINT familia_registros_de_quien CHECK (codigo IS NOT NULL OR hijo_id IS NOT NULL);
CREATE INDEX IF NOT EXISTS familia_registros_hijo_idx ON public.familia_registros (hijo_id, creado DESC);

DROP POLICY IF EXISTS familia_registros_padre_crear ON public.familia_registros;
CREATE POLICY familia_registros_padre_crear ON public.familia_registros
  FOR INSERT TO authenticated
  WITH CHECK (
    padre_id = auth.uid()
    AND (codigo IS NULL OR public.familia_tengo_vinculo(codigo))
    AND (hijo_id IS NULL OR EXISTS (
      SELECT 1 FROM public.familia_hijos h WHERE h.id = hijo_id AND h.padre_id = auth.uid()))
  );

-- ── Sugerir el nombre del colegio ──────────────────────────────────────────
-- El mismo colegio aparece escrito de muchas formas. Al escribir, el padre ve
-- los nombres que ya usan maestros y familias de su departamento, y elige uno.
-- Devuelve sólo nombres de colegios, nada de personas.
CREATE OR REPLACE FUNCTION public.sugerir_unidades(p_texto text, p_departamento text DEFAULT NULL)
RETURNS TABLE (nombre text, usos bigint)
LANGUAGE sql STABLE SECURITY DEFINER
SET search_path = public
AS $$
  WITH nombres AS (
    SELECT btrim(unidad_educativa) AS n FROM public.users
     WHERE COALESCE(btrim(unidad_educativa), '') <> ''
    UNION ALL
    SELECT btrim(unidad_educativa) FROM public.familia_hijos
     WHERE p_departamento IS NULL OR departamento = p_departamento
  )
  SELECT min(n) AS nombre, count(*) AS usos
    FROM nombres
   WHERE char_length(btrim(COALESCE(p_texto, ''))) >= 3
     AND n ILIKE '%' || btrim(p_texto) || '%'
   GROUP BY lower(n)
   ORDER BY count(*) DESC, min(n)
   LIMIT 8;
$$;
REVOKE EXECUTE ON FUNCTION public.sugerir_unidades(text, text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.sugerir_unidades(text, text) TO authenticated;

-- ── Panel de admin: a cuántos colegios llegamos con las familias ───────────
CREATE OR REPLACE FUNCTION public.admin_familia_colegios()
RETURNS TABLE (departamento text, unidad_educativa text, hijos bigint, familias bigint, ultimo timestamptz)
LANGUAGE plpgsql STABLE SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  IF NOT public.is_admin() THEN RAISE EXCEPTION 'No autorizado'; END IF;
  RETURN QUERY
    SELECT h.departamento, min(btrim(h.unidad_educativa)), count(*), count(DISTINCT h.padre_id), max(h.creado)
      FROM public.familia_hijos h
     GROUP BY h.departamento, lower(btrim(h.unidad_educativa))
     ORDER BY count(*) DESC, 1, 2;
END;
$$;
REVOKE EXECUTE ON FUNCTION public.admin_familia_colegios() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.admin_familia_colegios() TO authenticated;
