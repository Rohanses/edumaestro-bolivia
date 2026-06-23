-- ════════════════════════════════════════════════════════════════════
-- EduMaestro Bolivia — Schema extendido: catálogo SEP + Fase 1
-- ════════════════════════════════════════════════════════════════════
-- Ejecutar DESPUÉS de schema.sql.
-- Idempotente: usa IF NOT EXISTS y DROP/CREATE para policies y triggers.
-- ════════════════════════════════════════════════════════════════════

-- ── 1. Catálogo SEP (5 tablas) ──────────────────────────────────────
-- Estas tablas guardan las ~600 piezas pre-redactadas por el pedagogo,
-- indexadas por nivel/área/grado/trimestre para búsqueda eficiente.

-- 1.1 Objetivos de aprendizaje mensuales pre-redactados
CREATE TABLE IF NOT EXISTS public.cat_objetivos_aprendizaje (
  id           uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  nivel        text NOT NULL CHECK (nivel IN ('Inicial','Primaria','Secundaria')),
  area         text NOT NULL,
  grado        text NOT NULL,                -- "1°","2°",... o "Sala 1","Sala 2" para Inicial
  trimestre    smallint NOT NULL CHECK (trimestre BETWEEN 1 AND 3),
  num_pdc      smallint CHECK (num_pdc BETWEEN 1 AND 3),  -- NULL = aplicable a cualquier PDC del trimestre
  texto        text NOT NULL,                -- "Practica habilidades básicas del mini atletismo..."
  variante     smallint NOT NULL DEFAULT 1,  -- 1..N variantes redactadas del mismo objetivo
  ejes         text[] DEFAULT '{}',          -- ej. {'Educación intracultural','Educación productiva'}
  notas        text DEFAULT '',              -- comentarios del pedagogo
  created_at   timestamptz DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_objetivos_filtros
  ON public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre);

-- 1.2 Contenidos curriculares oficiales
CREATE TABLE IF NOT EXISTS public.cat_contenidos (
  id                 uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  nivel              text NOT NULL CHECK (nivel IN ('Inicial','Primaria','Secundaria')),
  area               text NOT NULL,
  grado              text NOT NULL,
  trimestre          smallint NOT NULL CHECK (trimestre BETWEEN 1 AND 3),
  titulo             text NOT NULL,          -- "Carreras de velocidad: técnica de salida"
  descripcion        text DEFAULT '',        -- detalle expandido del contenido
  semana_sugerida    smallint CHECK (semana_sugerida BETWEEN 1 AND 4),  -- NULL = flexible
  periodos_sugeridos smallint DEFAULT 4,
  eje_articulador    text DEFAULT '',        -- "Educación para la producción"
  notas              text DEFAULT '',
  created_at         timestamptz DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_contenidos_filtros
  ON public.cat_contenidos (nivel, area, grado, trimestre);

-- 1.3 Momentos del proceso formativo (Práctica/Teoría/Producción/Valoración)
CREATE TABLE IF NOT EXISTS public.cat_momentos_formativos (
  id              uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  nivel           text NOT NULL CHECK (nivel IN ('Inicial','Primaria','Secundaria')),
  area            text NOT NULL,
  momento         text NOT NULL CHECK (momento IN ('Práctica','Teoría','Producción','Valoración')),
  contenido_id    uuid REFERENCES public.cat_contenidos(id) ON DELETE SET NULL,
  texto           text NOT NULL,            -- en 1a persona plural inclusiva
  duracion_aprox  text DEFAULT '',          -- "20 min", "1 período"
  recursos_ids    uuid[] DEFAULT '{}',      -- recursos asociados
  notas           text DEFAULT '',
  created_at      timestamptz DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_momentos_filtros
  ON public.cat_momentos_formativos (nivel, area, momento);
CREATE INDEX IF NOT EXISTS idx_momentos_contenido
  ON public.cat_momentos_formativos (contenido_id);

-- 1.4 Criterios de evaluación SER/SABER/HACER
CREATE TABLE IF NOT EXISTS public.cat_criterios_evaluacion (
  id              uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  nivel           text NOT NULL CHECK (nivel IN ('Inicial','Primaria','Secundaria')),
  area            text NOT NULL,
  dimension       text NOT NULL CHECK (dimension IN ('SER','SABER','HACER')),
  texto           text NOT NULL,
  tipo_contenido  text DEFAULT '',          -- "actitudinal","procedimental","conceptual"
  contenido_id    uuid REFERENCES public.cat_contenidos(id) ON DELETE SET NULL,
  notas           text DEFAULT '',
  created_at      timestamptz DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_criterios_filtros
  ON public.cat_criterios_evaluacion (nivel, area, dimension);

-- 1.5 Recursos didácticos por área
CREATE TABLE IF NOT EXISTS public.cat_recursos_didacticos (
  id           uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  area         text NOT NULL,
  nivel        text CHECK (nivel IN ('Inicial','Primaria','Secundaria')),  -- NULL = todos
  tipo         text NOT NULL CHECK (tipo IN ('texto','video','material','juego','digital','recurso_natural')),
  titulo       text NOT NULL,
  descripcion  text DEFAULT '',
  autor        text DEFAULT '',
  anio         smallint,
  url          text DEFAULT '',
  notas        text DEFAULT '',
  created_at   timestamptz DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_recursos_filtros
  ON public.cat_recursos_didacticos (area, nivel, tipo);

-- ── 2. Lectura pública del catálogo a usuarios autenticados ─────────
-- El catálogo NO contiene datos personales; cualquier docente logueado
-- puede leerlo. Sólo el rol service_role puede modificarlo (desde el
-- backend/seed).

ALTER TABLE public.cat_objetivos_aprendizaje ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.cat_contenidos             ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.cat_momentos_formativos    ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.cat_criterios_evaluacion   ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.cat_recursos_didacticos    ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS catalogo_lectura_auth ON public.cat_objetivos_aprendizaje;
CREATE POLICY catalogo_lectura_auth ON public.cat_objetivos_aprendizaje
  FOR SELECT TO authenticated USING (true);

DROP POLICY IF EXISTS catalogo_lectura_auth ON public.cat_contenidos;
CREATE POLICY catalogo_lectura_auth ON public.cat_contenidos
  FOR SELECT TO authenticated USING (true);

DROP POLICY IF EXISTS catalogo_lectura_auth ON public.cat_momentos_formativos;
CREATE POLICY catalogo_lectura_auth ON public.cat_momentos_formativos
  FOR SELECT TO authenticated USING (true);

DROP POLICY IF EXISTS catalogo_lectura_auth ON public.cat_criterios_evaluacion;
CREATE POLICY catalogo_lectura_auth ON public.cat_criterios_evaluacion
  FOR SELECT TO authenticated USING (true);

DROP POLICY IF EXISTS catalogo_lectura_auth ON public.cat_recursos_didacticos;
CREATE POLICY catalogo_lectura_auth ON public.cat_recursos_didacticos
  FOR SELECT TO authenticated USING (true);

-- ── 3. Borradores auto-guardados (Fase 1: Auto-guardado) ────────────
-- Un único borrador por usuario (el actual). Si quiere otro, abre uno
-- nuevo y se reemplaza.

CREATE TABLE IF NOT EXISTS public.borradores_pdc (
  user_id     uuid PRIMARY KEY REFERENCES public.users(id) ON DELETE CASCADE,
  datos       jsonb NOT NULL,            -- el estado completo del formulario
  paso        smallint DEFAULT 1,        -- 1,2,3 — para retomar donde lo dejó
  updated_at  timestamptz DEFAULT now()
);

ALTER TABLE public.borradores_pdc ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS solo_propio_borrador ON public.borradores_pdc;
CREATE POLICY solo_propio_borrador ON public.borradores_pdc
  FOR ALL TO authenticated USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);

-- Mantener updated_at al día sin que el cliente tenga que mandarlo
CREATE OR REPLACE FUNCTION public.touch_borrador()
RETURNS trigger LANGUAGE plpgsql AS $tb$
BEGIN
  new.updated_at = now();
  RETURN new;
END;
$tb$;

DROP TRIGGER IF EXISTS trg_touch_borrador ON public.borradores_pdc;
CREATE TRIGGER trg_touch_borrador
  BEFORE INSERT OR UPDATE ON public.borradores_pdc
  FOR EACH ROW EXECUTE PROCEDURE public.touch_borrador();

-- ── 4. Extender pdcs para "Clonar PDC" + tracking ───────────────────
ALTER TABLE public.pdcs
  ADD COLUMN IF NOT EXISTS clonado_de  uuid REFERENCES public.pdcs(id) ON DELETE SET NULL,
  ADD COLUMN IF NOT EXISTS origen      text NOT NULL DEFAULT 'manual'
    CHECK (origen IN ('manual','catalogo','ia','clonado'));

CREATE INDEX IF NOT EXISTS idx_pdcs_user_fecha
  ON public.pdcs (user_id, created_at DESC);

-- ── 5. (Fase 2 preparación) tabla unidades educativas + invitaciones ─
-- Se deja la estructura mínima para no tener que migrar después.
CREATE TABLE IF NOT EXISTS public.unidades_educativas (
  id                 uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  nombre             text NOT NULL,
  distrito           text DEFAULT '',
  director_id        uuid REFERENCES public.users(id) ON DELETE SET NULL,
  codigo_invitacion  text UNIQUE,             -- generado para que docentes se sumen
  created_at         timestamptz DEFAULT now()
);

ALTER TABLE public.users
  ADD COLUMN IF NOT EXISTS unidad_educativa_id uuid REFERENCES public.unidades_educativas(id) ON DELETE SET NULL,
  ADD COLUMN IF NOT EXISTS rol text NOT NULL DEFAULT 'docente'
    CHECK (rol IN ('docente','director','admin'));

ALTER TABLE public.unidades_educativas ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS ue_lectura_propios ON public.unidades_educativas;
CREATE POLICY ue_lectura_propios ON public.unidades_educativas
  FOR SELECT TO authenticated
  USING (
    director_id = auth.uid()
    OR id IN (SELECT unidad_educativa_id FROM public.users WHERE id = auth.uid())
  );
