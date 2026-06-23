$token = $env:SUPABASE_ACCESS_TOKEN
$ref = "rxoytgfxibpdzdxgynkb"
$headers = @{ Authorization = "Bearer $token"; "Content-Type" = "application/json; charset=utf-8" }
$uri = "https://api.supabase.com/v1/projects/$ref/database/query"

function Sql($desc, $sql) {
  $obj = [PSCustomObject]@{ query = $sql }
  try {
    Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body ($obj | ConvertTo-Json) | Out-Null
    Write-Output "OK : $desc"
  } catch {
    Write-Output "ERR: $desc"
    if ($_.ErrorDetails) { Write-Output ('     ' + $_.ErrorDetails.Message.Substring(0, [Math]::Min(300, $_.ErrorDetails.Message.Length))) }
  }
}

# 1. Columnas para tracking de comunidad en cat_secuencias_didacticas
Sql "agregar columnas de comunidad" @"
ALTER TABLE public.cat_secuencias_didacticas
  ADD COLUMN IF NOT EXISTS estrellas_promedio numeric(3,2) NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS total_votos integer NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS total_reportes integer NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS fecha_evaluacion_hasta timestamptz,
  ADD COLUMN IF NOT EXISTS estado_comunidad text NOT NULL DEFAULT 'en_evaluacion'
    CHECK (estado_comunidad IN ('en_evaluacion','recomendada','archivada','oculta_por_reportes'));
"@

# 2. Tabla de valoraciones (1 voto por usuario por secuencia)
Sql "tabla valoraciones_secuencias" @"
CREATE TABLE IF NOT EXISTS public.valoraciones_secuencias (
  user_id uuid NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  secuencia_id uuid NOT NULL REFERENCES public.cat_secuencias_didacticas(id) ON DELETE CASCADE,
  estrellas smallint NOT NULL CHECK (estrellas BETWEEN 1 AND 5),
  comentario text DEFAULT '',
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now(),
  PRIMARY KEY (user_id, secuencia_id)
);
CREATE INDEX IF NOT EXISTS idx_valoraciones_secuencia ON public.valoraciones_secuencias (secuencia_id);

ALTER TABLE public.valoraciones_secuencias ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS valoraciones_lectura ON public.valoraciones_secuencias;
CREATE POLICY valoraciones_lectura ON public.valoraciones_secuencias FOR SELECT TO authenticated USING (true);
DROP POLICY IF EXISTS valoraciones_propio_insert ON public.valoraciones_secuencias;
CREATE POLICY valoraciones_propio_insert ON public.valoraciones_secuencias FOR INSERT TO authenticated WITH CHECK (auth.uid() = user_id);
DROP POLICY IF EXISTS valoraciones_propio_update ON public.valoraciones_secuencias;
CREATE POLICY valoraciones_propio_update ON public.valoraciones_secuencias FOR UPDATE TO authenticated USING (auth.uid() = user_id);
DROP POLICY IF EXISTS valoraciones_propio_delete ON public.valoraciones_secuencias;
CREATE POLICY valoraciones_propio_delete ON public.valoraciones_secuencias FOR DELETE TO authenticated USING (auth.uid() = user_id);
"@

# 3. Tabla de reportes (1 reporte por usuario por secuencia con motivo)
Sql "tabla reportes_secuencias" @"
CREATE TABLE IF NOT EXISTS public.reportes_secuencias (
  user_id uuid NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  secuencia_id uuid NOT NULL REFERENCES public.cat_secuencias_didacticas(id) ON DELETE CASCADE,
  motivo text NOT NULL CHECK (motivo IN ('inapropiado','copia','error_grave','spam','otro')),
  detalle text DEFAULT '',
  created_at timestamptz DEFAULT now(),
  PRIMARY KEY (user_id, secuencia_id)
);
ALTER TABLE public.reportes_secuencias ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS reportes_lectura ON public.reportes_secuencias;
CREATE POLICY reportes_lectura ON public.reportes_secuencias FOR SELECT TO authenticated USING (auth.uid() = user_id);
DROP POLICY IF EXISTS reportes_propio_insert ON public.reportes_secuencias;
CREATE POLICY reportes_propio_insert ON public.reportes_secuencias FOR INSERT TO authenticated WITH CHECK (auth.uid() = user_id);
"@

# 4. Trigger: cuando se inserta/actualiza un voto, recalcular promedios y reglas
$trigSql = "CREATE OR REPLACE FUNCTION public.recalcular_secuencia_comunidad() RETURNS trigger LANGUAGE plpgsql AS " + [char]36 + "fn" + [char]36 + " DECLARE v_sec_id uuid; v_promedio numeric; v_total integer; v_reportes integer; v_origen text; v_fecha_hasta timestamptz; BEGIN v_sec_id := COALESCE(NEW.secuencia_id, OLD.secuencia_id); SELECT origen INTO v_origen FROM public.cat_secuencias_didacticas WHERE id = v_sec_id; IF v_origen <> 'comunidad' THEN RETURN COALESCE(NEW, OLD); END IF; SELECT COALESCE(ROUND(AVG(estrellas)::numeric, 2), 0), count(*) INTO v_promedio, v_total FROM public.valoraciones_secuencias WHERE secuencia_id = v_sec_id; SELECT count(*) INTO v_reportes FROM public.reportes_secuencias WHERE secuencia_id = v_sec_id; SELECT fecha_evaluacion_hasta INTO v_fecha_hasta FROM public.cat_secuencias_didacticas WHERE id = v_sec_id; UPDATE public.cat_secuencias_didacticas SET estrellas_promedio = v_promedio, total_votos = v_total, total_reportes = v_reportes, estado_comunidad = CASE WHEN v_reportes >= 3 THEN 'oculta_por_reportes' WHEN v_promedio >= 4.0 AND v_total >= 5 THEN 'recomendada' WHEN v_fecha_hasta IS NOT NULL AND now() > v_fecha_hasta AND NOT (v_promedio >= 4.0 AND v_total >= 5) THEN 'archivada' ELSE 'en_evaluacion' END WHERE id = v_sec_id; RETURN COALESCE(NEW, OLD); END; " + [char]36 + "fn" + [char]36 + ";"
Sql "funcion recalcular_secuencia_comunidad" $trigSql

Sql "trigger en valoraciones" @"
DROP TRIGGER IF EXISTS trg_recalc_secuencia_voto ON public.valoraciones_secuencias;
CREATE TRIGGER trg_recalc_secuencia_voto AFTER INSERT OR UPDATE OR DELETE ON public.valoraciones_secuencias
  FOR EACH ROW EXECUTE PROCEDURE public.recalcular_secuencia_comunidad();
"@

Sql "trigger en reportes" @"
DROP TRIGGER IF EXISTS trg_recalc_secuencia_reporte ON public.reportes_secuencias;
CREATE TRIGGER trg_recalc_secuencia_reporte AFTER INSERT OR DELETE ON public.reportes_secuencias
  FOR EACH ROW EXECUTE PROCEDURE public.recalcular_secuencia_comunidad();
"@

# 5. Función para archivar las viejas que pasaron 15 días sin alcanzar umbral (correr diaria)
$archSql = "CREATE OR REPLACE FUNCTION public.archivar_secuencias_vencidas() RETURNS integer LANGUAGE plpgsql SECURITY DEFINER AS " + [char]36 + "fn" + [char]36 + " DECLARE n_archivadas integer; BEGIN UPDATE public.cat_secuencias_didacticas SET estado_comunidad = 'archivada' WHERE origen = 'comunidad' AND estado_comunidad = 'en_evaluacion' AND fecha_evaluacion_hasta IS NOT NULL AND now() > fecha_evaluacion_hasta AND NOT (estrellas_promedio >= 4.0 AND total_votos >= 5); GET DIAGNOSTICS n_archivadas = ROW_COUNT; RETURN n_archivadas; END; " + [char]36 + "fn" + [char]36 + ";"
Sql "funcion archivar_secuencias_vencidas" $archSql

# 6. Trigger al insertar nueva secuencia 'comunidad' → setear fecha_evaluacion_hasta a +15 días
$trigSetSql = "CREATE OR REPLACE FUNCTION public.set_fecha_evaluacion_comunidad() RETURNS trigger LANGUAGE plpgsql AS " + [char]36 + "fn" + [char]36 + " BEGIN IF NEW.origen = 'comunidad' AND NEW.fecha_evaluacion_hasta IS NULL THEN NEW.fecha_evaluacion_hasta := now() + INTERVAL '15 days'; END IF; RETURN NEW; END; " + [char]36 + "fn" + [char]36 + ";"
Sql "funcion set_fecha_evaluacion_comunidad" $trigSetSql

Sql "trigger fecha evaluacion al crear secuencia" @"
DROP TRIGGER IF EXISTS trg_set_fecha_evaluacion ON public.cat_secuencias_didacticas;
CREATE TRIGGER trg_set_fecha_evaluacion BEFORE INSERT ON public.cat_secuencias_didacticas
  FOR EACH ROW EXECUTE PROCEDURE public.set_fecha_evaluacion_comunidad();
"@

# 7. Actualizar RLS lectura para incluir el filtro de estado_comunidad
Sql "actualizar RLS lectura para filtrar por estado_comunidad" @"
DROP POLICY IF EXISTS secuencias_lectura ON public.cat_secuencias_didacticas;
CREATE POLICY secuencias_lectura ON public.cat_secuencias_didacticas FOR SELECT TO authenticated USING (
  origen = 'oficial'
  OR (origen = 'comunidad' AND estado_comunidad IN ('en_evaluacion','recomendada'))
  OR (origen = 'personal' AND created_by = auth.uid())
  OR (origen = 'comunidad' AND created_by = auth.uid())
);
"@

Write-Output ''
Write-Output 'Sistema de votos + reportes + archivo automatico instalado.'
$verifObj = [PSCustomObject]@{ query = "SELECT routine_name FROM information_schema.routines WHERE routine_schema='public' AND routine_name LIKE '%secuencia%' ORDER BY routine_name;" }
$r = Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body ($verifObj | ConvertTo-Json)
Write-Output 'Funciones creadas:'
$r | ForEach-Object { Write-Output ('  - ' + $_.routine_name) }
