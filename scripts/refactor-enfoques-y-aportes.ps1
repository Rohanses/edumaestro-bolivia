$token = $env:SUPABASE_ACCESS_TOKEN
$ref = "rxoytgfxibpdzdxgynkb"
$headers = @{ Authorization = "Bearer $token"; "Content-Type" = "application/json; charset=utf-8" }
$uri = "https://api.supabase.com/v1/projects/$ref/database/query"

function Sql($desc, $sql) {
  $obj = [PSCustomObject]@{ query = $sql }
  try {
    $r = Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body ($obj | ConvertTo-Json)
    Write-Output "OK : $desc"
    return $r
  } catch {
    Write-Output "ERR: $desc"
    if ($_.ErrorDetails) { Write-Output ('     ' + $_.ErrorDetails.Message.Substring(0, [Math]::Min(300, $_.ErrorDetails.Message.Length))) }
    return $null
  }
}

# ── 1. Quitar 'material_concreto' del CHECK + agregar 'creativa' ────
Sql "actualizar CHECK enfoque (quitar material_concreto, agregar creativa)" @"
ALTER TABLE public.cat_secuencias_didacticas DROP CONSTRAINT IF EXISTS cat_secuencias_didacticas_enfoque_check;
ALTER TABLE public.cat_secuencias_didacticas ADD CONSTRAINT cat_secuencias_didacticas_enfoque_check
  CHECK (enfoque IN ('ludica','investigativa','cultural','productiva','creativa','integrada'));
"@

# ── 2. Sistema de aportes: origen + created_by + estado ─────────────
Sql "agregar columnas de aportes a cat_secuencias_didacticas" @"
ALTER TABLE public.cat_secuencias_didacticas
  ADD COLUMN IF NOT EXISTS origen text NOT NULL DEFAULT 'oficial' CHECK (origen IN ('oficial','comunidad','personal')),
  ADD COLUMN IF NOT EXISTS created_by uuid REFERENCES public.users(id) ON DELETE SET NULL,
  ADD COLUMN IF NOT EXISTS estado_revision text DEFAULT 'aprobada' CHECK (estado_revision IN ('borrador','pendiente_revision','aprobada','rechazada')),
  ADD COLUMN IF NOT EXISTS motivo_rechazo text DEFAULT '',
  ADD COLUMN IF NOT EXISTS reviewed_by uuid REFERENCES public.users(id) ON DELETE SET NULL,
  ADD COLUMN IF NOT EXISTS reviewed_at timestamptz;
"@

# ── 3. Nueva RLS: cada usuario ve oficiales + comunitarias aprobadas + propias ──
Sql "RLS lectura inteligente" @"
DROP POLICY IF EXISTS secuencias_lectura ON public.cat_secuencias_didacticas;
CREATE POLICY secuencias_lectura ON public.cat_secuencias_didacticas FOR SELECT TO authenticated USING (
  origen = 'oficial'
  OR (origen = 'comunidad' AND estado_revision = 'aprobada')
  OR (origen = 'personal' AND created_by = auth.uid())
);
"@

Sql "RLS escritura: solo creador puede modificar sus aportes" @"
DROP POLICY IF EXISTS secuencias_propias_insert ON public.cat_secuencias_didacticas;
CREATE POLICY secuencias_propias_insert ON public.cat_secuencias_didacticas FOR INSERT TO authenticated
  WITH CHECK (origen IN ('comunidad','personal') AND created_by = auth.uid());

DROP POLICY IF EXISTS secuencias_propias_update ON public.cat_secuencias_didacticas;
CREATE POLICY secuencias_propias_update ON public.cat_secuencias_didacticas FOR UPDATE TO authenticated
  USING (created_by = auth.uid() AND estado_revision IN ('borrador','rechazada'));

DROP POLICY IF EXISTS secuencias_propias_delete ON public.cat_secuencias_didacticas;
CREATE POLICY secuencias_propias_delete ON public.cat_secuencias_didacticas FOR DELETE TO authenticated
  USING (created_by = auth.uid());
"@

# ── 4. Refactorizar las 9 secuencias existentes ─────────────────────

# 4.a) La "Álbum familiar" estaba como material_concreto → pasa a 'cultural' (es de identidad familiar)
Sql "secuencia 'Álbum familiar' → cultural + neutralidad" @"
UPDATE public.cat_secuencias_didacticas
   SET enfoque = 'cultural'
 WHERE titulo = 'Álbum familiar';
"@

# 4.b) Refactorizar 'Ayni en el aula' → 'El círculo de la ayuda mutua'
$idAyni = (Sql "obtener id Ayni" "SELECT id, practica_id, teoria_id, produccion_id, valoracion_id FROM public.cat_secuencias_didacticas WHERE titulo = 'Ayni en el aula';")
$idSeqAyni = $idAyni.id
$idPracAyni = $idAyni.practica_id
$idTeorAyni = $idAyni.teoria_id
$idProdAyni = $idAyni.produccion_id
$idValAyni  = $idAyni.valoracion_id

Sql "renombrar y neutralizar Ayni → El círculo de la ayuda mutua" @"
UPDATE public.cat_secuencias_didacticas SET
  titulo = 'El círculo de la ayuda mutua',
  descripcion_corta = 'Aprendemos el valor de la ayuda mutua a través de tareas comunitarias rotativas y trabajos colectivos en el aula.'
WHERE id = '$idSeqAyni';
"@

Sql "actualizar momento Práctica Ayni → neutral" @"
UPDATE public.cat_momentos_formativos SET
  texto = 'Sentados en círculo en una alfombra o manta tendida en el piso, conversamos con los niños: ¿Quién nos ayuda en casa cuando estamos enfermos? ¿Qué hacemos por nuestros padres y abuelos? ¿Qué hacemos los amigos cuando alguien necesita? Conocemos la palabra ayuda mutua y conversamos sobre cómo se practica en nuestras familias y comunidades. Practicamos: cada uno ayuda al compañero de al lado a ordenar sus cosas, atarse el zapato o colorear su dibujo. (Práctica)'
WHERE id = '$idPracAyni';
"@

Sql "actualizar momento Teoría Ayni → neutral" @"
UPDATE public.cat_momentos_formativos SET
  texto = 'Aprendemos qué es la ayuda mutua con un relato breve sobre cómo en las comunidades de Bolivia todos se ayudan en momentos importantes: en el trabajo de la chacra o el huerto, en la construcción de casas, en las fiestas, en los momentos difíciles. Identificamos los valores que se practican: ayuda mutua, respeto a los mayores, cuidado de los más pequeños, complementariedad entre hombres y mujeres. Conversamos sobre cómo podemos vivir estos valores en el aula. (Teoría)'
WHERE id = '$idTeorAyni';
"@

Sql "actualizar momento Valoración Ayni → neutral" @"
UPDATE public.cat_momentos_formativos SET
  texto = 'Reflexionamos al final de la semana sentados en círculo: ¿Qué tarea de ayuda hice esta semana? ¿Cómo me sentí ayudando a los demás? ¿Cómo me sentí cuando me ayudaron a mí? ¿Qué aprendí sobre la ayuda mutua? ¿Cómo puedo practicar la ayuda mutua en mi casa? Cantamos juntos una canción sobre la amistad y la cooperación. (Valoración)'
WHERE id = '$idValAyni';
"@

# 4.c) Refactorizar 'El cuento de Wari el quirquincho' → 'Un cuento boliviano de animales y amistad'
$idWari = (Sql "obtener id Wari" "SELECT id, practica_id, teoria_id, produccion_id, valoracion_id FROM public.cat_secuencias_didacticas WHERE titulo = 'El cuento de Wari el quirquincho';")
$idSeqWari = $idWari.id
$idPracWari = $idWari.practica_id
$idTeorWari = $idWari.teoria_id
$idProdWari = $idWari.produccion_id
$idValWari  = $idWari.valoracion_id

Sql "renombrar Wari → Un cuento boliviano de animales" @"
UPDATE public.cat_secuencias_didacticas SET
  titulo = 'Un cuento boliviano de animales',
  descripcion_corta = 'Cuento de la tradición oral boliviana sobre convivencia y autonomía, con actividades de comprensión, dramatización y reflexión. La maestra puede elegir el cuento o animal de su región.'
WHERE id = '$idSeqWari';
"@

Sql "actualizar momento Práctica Wari → neutral" @"
UPDATE public.cat_momentos_formativos SET
  texto = 'Nos sentamos en círculo y escuchamos un cuento boliviano de animales (la maestra elige uno de su región o tradición: el cóndor y el zorro, el tigre y el conejo, la lechuza y los pollitos, u otro conocido). El cuento narra cómo un animalito aprende a tomar decisiones para cuidarse, ayudar a su familia y convivir con los demás. Mientras escuchamos, hacemos los sonidos de cada animal y los movimientos del cuento. (Práctica)'
WHERE id = '$idPracWari';
"@

Sql "actualizar momento Teoría Wari → neutral" @"
UPDATE public.cat_momentos_formativos SET
  texto = 'Conversamos sobre el cuento: ¿qué decisión buena tomó el animalito principal? ¿qué pasó cuando no respetó a los otros? ¿cómo aprendió a convivir en su mundo? Aprendemos los conceptos de autonomía (yo puedo decidir y hacer cosas por mí mismo), responsabilidad (cuidar lo que es de todos) y convivencia (vivir en armonía). Conectamos el cuento con nuestra vida en el aula y en la comunidad. (Teoría)'
WHERE id = '$idTeorWari';
"@

Sql "actualizar momento Producción Wari → neutral" @"
UPDATE public.cat_momentos_formativos SET
  texto = 'Dramatizamos el cuento por grupos: cada grupo elige un fragmento y lo representa con disfraces sencillos hechos de papel y cinta (orejas, plumas, colas, máscaras). Después, en otro grupo, elaboramos un dibujo grande del paisaje del cuento con todos los animales y agregamos a nuestro propio personaje (yo, niño o niña del aula) practicando la armonía con ellos. (Producción)'
WHERE id = '$idProdWari';
"@

Sql "actualizar momento Valoración Wari → neutral" @"
UPDATE public.cat_momentos_formativos SET
  texto = 'Reflexionamos a partir del cuento: ¿Qué aprendí del animalito del cuento? ¿Cuándo tomo yo decisiones como él o ella en mi casa o en la escuela? ¿En qué me parezco? ¿Qué quiero aprender de su historia? Cada niño elige una promesa dibujándola: yo voy a... y la pegamos en el aula. (Valoración)'
WHERE id = '$idValWari';
"@

# Verificación
Write-Output ''
Write-Output 'Verificacion final:'
$verifObj = [PSCustomObject]@{ query = "SELECT enfoque, count(*) AS cant FROM public.cat_secuencias_didacticas GROUP BY enfoque ORDER BY enfoque;" }
$r = Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body ($verifObj | ConvertTo-Json)
$r | ForEach-Object { Write-Output ('  ' + $_.enfoque + ': ' + $_.cant + ' secuencias') }

$origObj = [PSCustomObject]@{ query = "SELECT origen, estado_revision, count(*) AS cant FROM public.cat_secuencias_didacticas GROUP BY origen, estado_revision;" }
$r2 = Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body ($origObj | ConvertTo-Json)
Write-Output ''
Write-Output 'Por origen:'
$r2 | ForEach-Object { Write-Output ('  ' + $_.origen + '/' + $_.estado_revision + ': ' + $_.cant) }
