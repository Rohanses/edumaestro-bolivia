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

# 1. Ampliar num_pdc de 1-3 a 1-9 (9 PDCs anuales: 3 por trimestre)
Invoke-Sql "ampliar num_pdc en pdcs" @"
ALTER TABLE public.pdcs DROP CONSTRAINT IF EXISTS pdcs_num_pdc_check;
ALTER TABLE public.pdcs ADD CONSTRAINT pdcs_num_pdc_check CHECK (num_pdc BETWEEN 1 AND 9);
"@

Invoke-Sql "ampliar num_pdc en cat_objetivos_aprendizaje" @"
ALTER TABLE public.cat_objetivos_aprendizaje DROP CONSTRAINT IF EXISTS cat_objetivos_aprendizaje_num_pdc_check;
ALTER TABLE public.cat_objetivos_aprendizaje ADD CONSTRAINT cat_objetivos_aprendizaje_num_pdc_check CHECK (num_pdc BETWEEN 1 AND 9);
"@

# 2. Tabla para recursos transversales (los 2 del MinEdu que se precargan en TODOS los PDCs)
Invoke-Sql "tabla cat_recursos_transversales" @"
CREATE TABLE IF NOT EXISTS public.cat_recursos_transversales (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  titulo text NOT NULL,
  descripcion text DEFAULT '',
  autor text DEFAULT '',
  anio smallint,
  notas text DEFAULT '',
  orden smallint DEFAULT 0,
  created_at timestamptz DEFAULT now()
);
ALTER TABLE public.cat_recursos_transversales ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS rec_transv_lectura ON public.cat_recursos_transversales;
CREATE POLICY rec_transv_lectura ON public.cat_recursos_transversales FOR SELECT TO authenticated USING (true);
"@

# 3. Cargar los 2 recursos transversales del MinEdu
Invoke-Sql "insertar recursos transversales MinEdu" @"
INSERT INTO public.cat_recursos_transversales (titulo, descripcion, autor, anio, notas, orden)
VALUES
  ('Texto de aprendizaje', 'Texto oficial del Ministerio de Educacion con contenidos alineados al curriculo SEP. Se adapta al nivel y ano de escolaridad.', 'Ministerio de Educacion', 2025, 'Precargado automaticamente en todos los PDCs.', 1),
  ('Prontuario de mis aprendizajes', 'Cuadernillo de actividades complementarias con ejercicios practicos. Se adapta al nivel y ano de escolaridad.', 'Ministerio de Educacion', 2024, 'Precargado automaticamente en todos los PDCs.', 2)
ON CONFLICT DO NOTHING;
"@

# 4. Verificar
Write-Output ''
Write-Output 'Verificacion num_pdc:'
$verif = (@{ query = "SELECT conname, pg_get_constraintdef(oid) AS def FROM pg_constraint WHERE conname LIKE '%num_pdc_check';" } | ConvertTo-Json -Compress)
$r = Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body $verif
$r | ForEach-Object { Write-Output ('  ' + $_.conname + ' -> ' + $_.def) }

Write-Output ''
Write-Output 'Verificacion recursos transversales:'
$verif2 = (@{ query = "SELECT titulo, autor, anio FROM public.cat_recursos_transversales ORDER BY orden;" } | ConvertTo-Json -Compress)
$r = Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body $verif2
$r | ForEach-Object { Write-Output ('  - ' + $_.titulo + ' (' + $_.autor + ', ' + $_.anio + ')') }
