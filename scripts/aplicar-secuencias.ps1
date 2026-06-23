$token = $env:SUPABASE_ACCESS_TOKEN
$ref = "rxoytgfxibpdzdxgynkb"
$headers = @{ Authorization = "Bearer $token"; "Content-Type" = "application/json; charset=utf-8" }
$uri = "https://api.supabase.com/v1/projects/$ref/database/query"

function Invoke-Sql($descripcion, $sql) {
  $obj = [PSCustomObject]@{ query = $sql }
  $payload = $obj | ConvertTo-Json
  try {
    Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body $payload | Out-Null
    Write-Output "OK : $descripcion"
  } catch {
    Write-Output "ERR: $descripcion"
    if ($_.ErrorDetails) { Write-Output ('     ' + $_.ErrorDetails.Message.Substring(0, [Math]::Min(300, $_.ErrorDetails.Message.Length))) }
  }
}

# 1. Limpiar las 52 piezas previas de Inicial 1a (las vamos a regenerar)
Invoke-Sql "limpiar piezas previas de Inicial Trim 1" @"
DELETE FROM public.cat_recursos_didacticos WHERE area IN ('Cosmos y Pensamiento','Comunidad y Sociedad','Vida Tierra Territorio','Ciencia Tecnología y Producción') AND nivel = 'Inicial';
DELETE FROM public.cat_criterios_evaluacion WHERE area IN ('Cosmos y Pensamiento','Comunidad y Sociedad','Vida Tierra Territorio','Ciencia Tecnología y Producción') AND nivel = 'Inicial';
DELETE FROM public.cat_momentos_formativos WHERE area IN ('Cosmos y Pensamiento','Comunidad y Sociedad','Vida Tierra Territorio','Ciencia Tecnología y Producción') AND nivel = 'Inicial';
DELETE FROM public.cat_contenidos WHERE area IN ('Cosmos y Pensamiento','Comunidad y Sociedad','Vida Tierra Territorio','Ciencia Tecnología y Producción') AND nivel = 'Inicial' AND grado = '1°' AND trimestre = 1;
DELETE FROM public.cat_objetivos_aprendizaje WHERE area IN ('Cosmos y Pensamiento','Comunidad y Sociedad','Vida Tierra Territorio','Ciencia Tecnología y Producción') AND nivel = 'Inicial' AND grado = '1°' AND trimestre = 1;
"@

# 2. Crear tabla cat_secuencias_didacticas
Invoke-Sql "crear cat_secuencias_didacticas" @"
CREATE TABLE IF NOT EXISTS public.cat_secuencias_didacticas (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  contenido_id uuid NOT NULL REFERENCES public.cat_contenidos(id) ON DELETE CASCADE,
  titulo text NOT NULL,
  descripcion_corta text DEFAULT '',
  enfoque text NOT NULL CHECK (enfoque IN ('ludica','material_concreto','investigativa','cultural','productiva','integrada')),
  duracion_periodos smallint NOT NULL DEFAULT 4,
  materiales_nivel text NOT NULL DEFAULT 'basicos' CHECK (materiales_nivel IN ('basicos','naturales','tecnologicos','mixto')),
  costo_aprox text NOT NULL DEFAULT 'bs_0_10' CHECK (costo_aprox IN ('bs_0_10','bs_10_30','bs_30_mas')),
  requiere_salir_aula boolean NOT NULL DEFAULT false,
  fuera_aula_descripcion text DEFAULT '',
  estacion_mes_sugerido smallint CHECK (estacion_mes_sugerido BETWEEN 1 AND 12),
  practica_id uuid REFERENCES public.cat_momentos_formativos(id) ON DELETE SET NULL,
  teoria_id uuid REFERENCES public.cat_momentos_formativos(id) ON DELETE SET NULL,
  produccion_id uuid REFERENCES public.cat_momentos_formativos(id) ON DELETE SET NULL,
  valoracion_id uuid REFERENCES public.cat_momentos_formativos(id) ON DELETE SET NULL,
  recursos_sugeridos uuid[] DEFAULT '{}',
  criterios_sugeridos uuid[] DEFAULT '{}',
  uso_count integer NOT NULL DEFAULT 0,
  notas text DEFAULT '',
  created_at timestamptz DEFAULT now()
);
"@

Invoke-Sql "indices secuencias" @"
CREATE INDEX IF NOT EXISTS idx_secuencias_contenido ON public.cat_secuencias_didacticas (contenido_id);
CREATE INDEX IF NOT EXISTS idx_secuencias_enfoque ON public.cat_secuencias_didacticas (enfoque);
CREATE INDEX IF NOT EXISTS idx_secuencias_mes ON public.cat_secuencias_didacticas (estacion_mes_sugerido);
CREATE INDEX IF NOT EXISTS idx_secuencias_uso ON public.cat_secuencias_didacticas (uso_count DESC);
"@

Invoke-Sql "RLS secuencias" @"
ALTER TABLE public.cat_secuencias_didacticas ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS secuencias_lectura ON public.cat_secuencias_didacticas;
CREATE POLICY secuencias_lectura ON public.cat_secuencias_didacticas FOR SELECT TO authenticated USING (true);
"@

# 3. Función para incrementar uso_count
$fnSql = "CREATE OR REPLACE FUNCTION public.incrementar_uso_secuencia(secuencia_id uuid) RETURNS void LANGUAGE plpgsql SECURITY DEFINER AS " + [char]36 + "fn" + [char]36 + " BEGIN UPDATE public.cat_secuencias_didacticas SET uso_count = uso_count + 1 WHERE id = secuencia_id; END; " + [char]36 + "fn" + [char]36 + ";"
Invoke-Sql "funcion incrementar_uso_secuencia" $fnSql
Invoke-Sql "permiso execute funcion" "GRANT EXECUTE ON FUNCTION public.incrementar_uso_secuencia(uuid) TO authenticated;"

# Verificacion
Write-Output ''
Write-Output 'Verificacion:'
$verifObj = [PSCustomObject]@{ query = "SELECT table_name FROM information_schema.tables WHERE table_schema='public' AND table_name LIKE 'cat_%' ORDER BY table_name;" }
$verif = $verifObj | ConvertTo-Json
$r = Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body $verif
$r | ForEach-Object { Write-Output ('  - ' + $_.table_name) }
