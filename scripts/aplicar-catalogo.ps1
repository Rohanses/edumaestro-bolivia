$token = $env:SUPABASE_ACCESS_TOKEN
$ref = "rxoytgfxibpdzdxgynkb"
$headers = @{ Authorization = "Bearer $token"; "Content-Type" = "application/json; charset=utf-8" }
$uri = "https://api.supabase.com/v1/projects/$ref/database/query"

function Invoke-Sql($descripcion, $sql) {
  $payload = (@{ query = $sql } | ConvertTo-Json -Compress)
  try {
    Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body $payload | Out-Null
    Write-Output "OK : $descripcion"
  } catch {
    Write-Output "ERR: $descripcion"
    if ($_.ErrorDetails) { Write-Output "     $($_.ErrorDetails.Message)" }
  }
}

# Tablas catálogo
Invoke-Sql "cat_objetivos_aprendizaje" @"
CREATE TABLE IF NOT EXISTS public.cat_objetivos_aprendizaje (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  nivel text NOT NULL CHECK (nivel IN ('Inicial','Primaria','Secundaria')),
  area text NOT NULL,
  grado text NOT NULL,
  trimestre smallint NOT NULL CHECK (trimestre BETWEEN 1 AND 3),
  num_pdc smallint CHECK (num_pdc BETWEEN 1 AND 3),
  texto text NOT NULL,
  variante smallint NOT NULL DEFAULT 1,
  ejes text[] DEFAULT '{}',
  notas text DEFAULT '',
  created_at timestamptz DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_objetivos_filtros ON public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre);
"@

Invoke-Sql "cat_contenidos" @"
CREATE TABLE IF NOT EXISTS public.cat_contenidos (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  nivel text NOT NULL CHECK (nivel IN ('Inicial','Primaria','Secundaria')),
  area text NOT NULL,
  grado text NOT NULL,
  trimestre smallint NOT NULL CHECK (trimestre BETWEEN 1 AND 3),
  titulo text NOT NULL,
  descripcion text DEFAULT '',
  semana_sugerida smallint CHECK (semana_sugerida BETWEEN 1 AND 4),
  periodos_sugeridos smallint DEFAULT 4,
  eje_articulador text DEFAULT '',
  notas text DEFAULT '',
  created_at timestamptz DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_contenidos_filtros ON public.cat_contenidos (nivel, area, grado, trimestre);
"@

Invoke-Sql "cat_momentos_formativos" @"
CREATE TABLE IF NOT EXISTS public.cat_momentos_formativos (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  nivel text NOT NULL CHECK (nivel IN ('Inicial','Primaria','Secundaria')),
  area text NOT NULL,
  momento text NOT NULL CHECK (momento IN ('Práctica','Teoría','Producción','Valoración')),
  contenido_id uuid REFERENCES public.cat_contenidos(id) ON DELETE SET NULL,
  texto text NOT NULL,
  duracion_aprox text DEFAULT '',
  recursos_ids uuid[] DEFAULT '{}',
  notas text DEFAULT '',
  created_at timestamptz DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_momentos_filtros ON public.cat_momentos_formativos (nivel, area, momento);
CREATE INDEX IF NOT EXISTS idx_momentos_contenido ON public.cat_momentos_formativos (contenido_id);
"@

Invoke-Sql "cat_criterios_evaluacion" @"
CREATE TABLE IF NOT EXISTS public.cat_criterios_evaluacion (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  nivel text NOT NULL CHECK (nivel IN ('Inicial','Primaria','Secundaria')),
  area text NOT NULL,
  dimension text NOT NULL CHECK (dimension IN ('SER','SABER','HACER')),
  texto text NOT NULL,
  tipo_contenido text DEFAULT '',
  contenido_id uuid REFERENCES public.cat_contenidos(id) ON DELETE SET NULL,
  notas text DEFAULT '',
  created_at timestamptz DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_criterios_filtros ON public.cat_criterios_evaluacion (nivel, area, dimension);
"@

Invoke-Sql "cat_recursos_didacticos" @"
CREATE TABLE IF NOT EXISTS public.cat_recursos_didacticos (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  area text NOT NULL,
  nivel text CHECK (nivel IN ('Inicial','Primaria','Secundaria')),
  tipo text NOT NULL CHECK (tipo IN ('texto','video','material','juego','digital','recurso_natural')),
  titulo text NOT NULL,
  descripcion text DEFAULT '',
  autor text DEFAULT '',
  anio smallint,
  url text DEFAULT '',
  notas text DEFAULT '',
  created_at timestamptz DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_recursos_filtros ON public.cat_recursos_didacticos (area, nivel, tipo);
"@

# RLS y policies catálogo (lectura para autenticados)
foreach ($tabla in @('cat_objetivos_aprendizaje','cat_contenidos','cat_momentos_formativos','cat_criterios_evaluacion','cat_recursos_didacticos')) {
  $sql = "ALTER TABLE public.$tabla ENABLE ROW LEVEL SECURITY; DROP POLICY IF EXISTS catalogo_lectura_auth ON public.$tabla; CREATE POLICY catalogo_lectura_auth ON public.$tabla FOR SELECT TO authenticated USING (true);"
  Invoke-Sql "RLS+policy $tabla" $sql
}

# Borradores PDC
Invoke-Sql "borradores_pdc" @"
CREATE TABLE IF NOT EXISTS public.borradores_pdc (
  user_id uuid PRIMARY KEY REFERENCES public.users(id) ON DELETE CASCADE,
  datos jsonb NOT NULL,
  paso smallint DEFAULT 1,
  updated_at timestamptz DEFAULT now()
);
ALTER TABLE public.borradores_pdc ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS solo_propio_borrador ON public.borradores_pdc;
CREATE POLICY solo_propio_borrador ON public.borradores_pdc FOR ALL TO authenticated USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);
"@

# Trigger touch para borradores
$touchFn = "CREATE OR REPLACE FUNCTION public.touch_borrador() RETURNS trigger LANGUAGE plpgsql AS " + [char]36 + "tb" + [char]36 + " BEGIN new.updated_at = now(); RETURN new; END; " + [char]36 + "tb" + [char]36 + ";"
Invoke-Sql "funcion touch_borrador" $touchFn
Invoke-Sql "trigger touch_borrador" "DROP TRIGGER IF EXISTS trg_touch_borrador ON public.borradores_pdc; CREATE TRIGGER trg_touch_borrador BEFORE INSERT OR UPDATE ON public.borradores_pdc FOR EACH ROW EXECUTE PROCEDURE public.touch_borrador();"

# Columnas nuevas en pdcs
Invoke-Sql "pdcs: clonado_de + origen" @"
ALTER TABLE public.pdcs
  ADD COLUMN IF NOT EXISTS clonado_de uuid REFERENCES public.pdcs(id) ON DELETE SET NULL,
  ADD COLUMN IF NOT EXISTS origen text NOT NULL DEFAULT 'manual' CHECK (origen IN ('manual','catalogo','ia','clonado'));
CREATE INDEX IF NOT EXISTS idx_pdcs_user_fecha ON public.pdcs (user_id, created_at DESC);
"@

# Unidades educativas (estructura mínima para Fase 2)
Invoke-Sql "unidades_educativas" @"
CREATE TABLE IF NOT EXISTS public.unidades_educativas (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  nombre text NOT NULL,
  distrito text DEFAULT '',
  director_id uuid REFERENCES public.users(id) ON DELETE SET NULL,
  codigo_invitacion text UNIQUE,
  created_at timestamptz DEFAULT now()
);
ALTER TABLE public.unidades_educativas ENABLE ROW LEVEL SECURITY;
"@

Invoke-Sql "users: unidad_educativa_id + rol" @"
ALTER TABLE public.users
  ADD COLUMN IF NOT EXISTS unidad_educativa_id uuid REFERENCES public.unidades_educativas(id) ON DELETE SET NULL,
  ADD COLUMN IF NOT EXISTS rol text NOT NULL DEFAULT 'docente' CHECK (rol IN ('docente','director','admin'));
"@

Invoke-Sql "policy ue_lectura_propios" @"
DROP POLICY IF EXISTS ue_lectura_propios ON public.unidades_educativas;
CREATE POLICY ue_lectura_propios ON public.unidades_educativas FOR SELECT TO authenticated
  USING (director_id = auth.uid() OR id IN (SELECT unidad_educativa_id FROM public.users WHERE id = auth.uid()));
"@

# Verificación
Write-Output ""
Write-Output "Verificacion:"
$verif = (@{ query = "SELECT table_name FROM information_schema.tables WHERE table_schema='public' ORDER BY table_name;" } | ConvertTo-Json -Compress)
$r = Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body $verif
$r | ForEach-Object { Write-Output "  tabla: $($_.table_name)" }
