$token = $env:SUPABASE_ACCESS_TOKEN
$ref = "rxoytgfxibpdzdxgynkb"
$headers = @{ Authorization = "Bearer $token"; "Content-Type" = "application/json; charset=utf-8" }
$uri = "https://api.supabase.com/v1/projects/$ref/database/query"

function Invoke-Sql($descripcion, $sql) {
  $payload = (@{ query = $sql } | ConvertTo-Json -Compress)
  try {
    $r = Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body $payload
    Write-Output "OK : $descripcion"
  } catch {
    Write-Output "ERR: $descripcion"
    if ($_.ErrorDetails) { Write-Output "     $($_.ErrorDetails.Message)" }
  }
}

Invoke-Sql "tabla users" @"
CREATE TABLE IF NOT EXISTS public.users (
  id uuid PRIMARY KEY REFERENCES auth.users ON DELETE CASCADE,
  nombre_completo text NOT NULL DEFAULT '',
  distrito text DEFAULT '',
  unidad_educativa text DEFAULT '',
  plan text NOT NULL DEFAULT 'free' CHECK (plan IN ('free','pro','institucional')),
  pdcs_mes integer NOT NULL DEFAULT 0,
  mes_contador text DEFAULT '',
  created_at timestamptz DEFAULT now()
);
"@

Invoke-Sql "tabla pdcs" @"
CREATE TABLE IF NOT EXISTS public.pdcs (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  nivel text NOT NULL CHECK (nivel IN ('Inicial','Primaria','Secundaria')),
  area text NOT NULL,
  grado text NOT NULL,
  trimestre smallint NOT NULL CHECK (trimestre BETWEEN 1 AND 3),
  num_pdc smallint NOT NULL CHECK (num_pdc BETWEEN 1 AND 3),
  periodos_semana smallint NOT NULL DEFAULT 4,
  fecha_inicio date,
  fecha_fin date,
  distrito text DEFAULT '',
  unidad_educativa text DEFAULT '',
  director text DEFAULT '',
  maestro text DEFAULT '',
  objetivo_aprendizaje text DEFAULT '',
  semanas jsonb,
  criterios jsonb,
  texto_generado text,
  docx_url text,
  created_at timestamptz DEFAULT now()
);
"@

Invoke-Sql "RLS users" "ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;"
Invoke-Sql "RLS pdcs" "ALTER TABLE public.pdcs ENABLE ROW LEVEL SECURITY;"

Invoke-Sql "policy users" @"
DROP POLICY IF EXISTS solo_propio_users ON public.users;
CREATE POLICY solo_propio_users ON public.users FOR ALL USING (auth.uid() = id);
"@

Invoke-Sql "policy pdcs" @"
DROP POLICY IF EXISTS solo_propios_pdcs ON public.pdcs;
CREATE POLICY solo_propios_pdcs ON public.pdcs FOR ALL USING (auth.uid() = user_id);
"@

# Trigger: usar dollar-quote con etiqueta para evitar conflictos
$triggerSql = "CREATE OR REPLACE FUNCTION public.handle_new_user() RETURNS trigger LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS " + [char]36 + "fn" + [char]36 + " BEGIN INSERT INTO public.users (id, nombre_completo) VALUES (new.id, COALESCE(new.raw_user_meta_data->>'nombre_completo','')); RETURN new; END; " + [char]36 + "fn" + [char]36 + ";"
Invoke-Sql "funcion handle_new_user" $triggerSql

Invoke-Sql "trigger on_auth_user_created" @"
DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;
CREATE TRIGGER on_auth_user_created AFTER INSERT ON auth.users FOR EACH ROW EXECUTE PROCEDURE public.handle_new_user();
"@

Write-Output ""
Write-Output "Verificacion:"
$verifPayload = (@{ query = "SELECT table_name FROM information_schema.tables WHERE table_schema='public' ORDER BY table_name;" } | ConvertTo-Json -Compress)
$r = Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body $verifPayload
$r | ForEach-Object { Write-Output "  tabla: $($_.table_name)" }
