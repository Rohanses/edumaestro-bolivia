// Corrige acentuación faltante en los textos de UN área: base viva (vía Management
// API) + seeds locales, con las MISMAS reglas para no romper la idempotencia por título.
// Uso: SUPABASE_ACCESS_TOKEN=sbp_... node fix-acentos-area.mjs "<area>" [seed1.sql ...]
// Las reglas son conservadoras: sólo palabras donde la tilde es inequívoca (usa \b
// donde una subcadena podría ser un verbo u otra palabra correcta sin tilde).
import { readFileSync, writeFileSync } from 'node:fs'

const REF = 'rxoytgfxibpdzdxgynkb'
const TOKEN = process.env.SUPABASE_ACCESS_TOKEN
const AREA = process.argv[2]
const SEEDS = process.argv.slice(3)
if (!TOKEN || !AREA) throw new Error('Uso: SUPABASE_ACCESS_TOKEN=... node fix-acentos-area.mjs "<area>" [seeds...]')

const RULES = [
  [/Filosofia/g, 'Filosofía'], [/filosofia/g, 'filosofía'],
  [/Filosofic/g, 'Filosófic'], [/filosofic/g, 'filosófic'],
  [/Logica/g, 'Lógica'], [/logica/g, 'lógica'],
  [/Logico/g, 'Lógico'], [/logico/g, 'lógico'],
  [/Lectica/g, 'Léctica'], [/lectica/g, 'léctica'], [/lectico/g, 'léctico'],
  [/ologia/g, 'ología'], [/ogonia/g, 'ogonía'], [/grafia/g, 'grafía'],
  [/\bmetodo(s?)\b/g, 'método$1'], [/\bMetodo(s?)\b/g, 'Método$1'],
  [/Socrates/g, 'Sócrates'], [/\bPlaton\b/g, 'Platón'], [/platonic/g, 'platónic'],
  [/Aristoteles/g, 'Aristóteles'], [/aristotelic/g, 'aristotélic'],
  [/\bEtica\b/g, 'Ética'], [/\betica(s?)\b/g, 'ética$1'], [/\betico(s?)\b/g, 'ético$1'],
  [/genetica/g, 'genética'], [/estetica/g, 'estética'],
  [/\bCritica\b/g, 'Crítica'], [/\bcritica(s?)\b/g, 'crítica$1'], [/\bcritico(s?)\b/g, 'crítico$1'],
  [/cientific/g, 'científic'],
  [/\bhistoric(o|a|os|as)\b/g, 'históric$1'], [/\bHistoric(o|a|os|as)\b/g, 'Históric$1'],
  [/\bJapon\b/g, 'Japón'], [/\brazon\b/g, 'razón'],
  [/(c|s|g|x)ion\b/g, '$1ión'],
  [/Simbolo/g, 'Símbolo'], [/simbolo/g, 'símbolo'], [/Simbolic/g, 'Simbólic'], [/simbolic/g, 'simbólic'],
  [/indigena/g, 'indígena'], [/autonomia/g, 'autonomía'], [/proposito/g, 'propósito'],
  [/Tecnic/g, 'Técnic'], [/tecnic/g, 'técnic'],
  [/atinoamerica/g, 'atinoamérica'], [/\bAmerica\b/g, 'América'],
  [/\bcodigo(s?)\b/g, 'código$1'],
  [/\bOrigenes\b/g, 'Orígenes'], [/\borigenes\b/g, 'orígenes'],
  [/Amazonic/g, 'Amazónic'], [/amazonic/g, 'amazónic'],
  [/\bGenero\b/g, 'Género'], [/\bgenero\b/g, 'género'],
  [/Analisis/g, 'Análisis'], [/analisis/g, 'análisis'],
  [/\bdialogo(s?)\b/g, 'diálogo$1'],
  [/\bPracticas\b/g, 'Prácticas'], [/\bpracticas\b/g, 'prácticas'],
  [/cratic/g, 'crátic'], [/centric/g, 'céntric'], [/clasic/g, 'clásic'],
  [/\bAgustin\b/g, 'Agustín'], [/\bcolibri\b/g, 'colibrí'],
  [/psiquic/g, 'psíquic'], [/\bbasic(a|o|as|os)\b/g, 'básic$1'],
  [/\bTeoria(s?)\b/g, 'Teoría$1'], [/\bteoria(s?)\b/g, 'teoría$1'],
  [/comprension/g, 'comprensión'],
  [/Filosofo/g, 'Filósofo'], [/\bfilosofo(s?)\b/g, 'filósofo$1'],
  [/mayeutica/g, 'mayéutica'], [/sabiduria/g, 'sabiduría'], [/jerarquia/g, 'jerarquía'],
  [/\butopia(s?)\b/g, 'utopía$1'], [/\bUtopia(s?)\b/g, 'Utopía$1'],
  [/\bdia(s?)\b/g, 'día$1'], [/\bjovenes\b/g, 'jóvenes'], [/\bJovenes\b/g, 'Jóvenes'],
  // Música y artes
  [/\bMusica\b/g, 'Música'], [/\bmusica\b/g, 'música'],
  [/Melodia/g, 'Melodía'], [/melodia/g, 'melodía'], [/melodic/g, 'melódic'],
  [/Armonia/g, 'Armonía'], [/armonia/g, 'armonía'], [/armonic/g, 'armónic'],
  [/\bCompas\b/g, 'Compás'], [/\bcompas\b/g, 'compás'],
  [/Folcloric/g, 'Folclóric'], [/folcloric/g, 'folclóric'],
  [/\bInterpretes\b/g, 'Intérpretes'], [/\binterpretes\b/g, 'intérpretes'],
  [/Ritmic/g, 'Rítmic'], [/ritmic/g, 'rítmic'],
  [/autoctona/g, 'autóctona'], [/autoctono/g, 'autóctono'],
  [/metronomo/g, 'metrónomo'], [/\bmusico(s?)\b/g, 'músico$1'], [/\bMusico(s?)\b/g, 'Músico$1'],
  [/sinfonia/g, 'sinfonía'], [/sinfonic/g, 'sinfónic'],
  [/escenica/g, 'escénica'], [/escenico/g, 'escénico'],
  [/tonica/g, 'tónica'], [/tonico/g, 'tónico'],
  [/\bpais\b/g, 'país'], [/\bpaises\b/g, 'países'],
  [/\btambien\b/g, 'también'], [/\bademas\b/g, 'además'],
  // Interrogativos: SÓLO tras el signo de apertura «¿» (inequívoco, no toca el «que» relativo)
  [/¿Que\b/g, '¿Qué'], [/¿que\b/g, '¿qué'],
  [/¿Como\b/g, '¿Cómo'], [/¿como\b/g, '¿cómo'],
  [/¿Cuando\b/g, '¿Cuándo'], [/¿cuando\b/g, '¿cuándo'],
  [/¿Donde\b/g, '¿Dónde'], [/¿donde\b/g, '¿dónde'],
  [/¿Cuant(o|os|a|as)\b/g, '¿Cuánt$1'], [/¿cuant(o|os|a|as)\b/g, '¿cuánt$1'],
  [/¿Para que\b/g, '¿Para qué'], [/¿Por que\b/g, '¿Por qué'], [/¿por que\b/g, '¿por qué'],
  // Verbo aprendí (1ª persona pretérito) y palabras sueltas de este lote
  [/\baprendi\b/g, 'aprendí'],
  [/\brigid(a|o|as|os)\b/g, 'rígid$1'], [/\bRigid(a|o|as|os)\b/g, 'Rígid$1'],
  // Conceptos en MAYÚSCULA (los momentos «Teoría» nombran el concepto en ALLCAPS)
  [/\bMUSICA\b/g, 'MÚSICA'], [/\bMELODIA\b/g, 'MELODÍA'], [/\bARMONIA\b/g, 'ARMONÍA'],
  [/\bORGANOLOGIA\b/g, 'ORGANOLOGÍA'], [/\bRITMIC(O|A|OS|AS)\b/g, 'RÍTMIC$1'],
  [/\bTECNIC(O|A|OS|AS)\b/g, 'TÉCNIC$1'], [/\bCLASIC(O|A|OS|AS)\b/g, 'CLÁSIC$1'],
  [/\bTEORIA\b/g, 'TEORÍA'], [/([CSGX])ION\b/g, '$1IÓN'],
]

const corregir = (s) => RULES.reduce((t, [re, rep]) => t.replace(re, rep), s ?? '')
const esc = (s) => s.replace(/'/g, "''")

async function q(sql) {
  const r = await fetch(`https://api.supabase.com/v1/projects/${REF}/database/query`, {
    method: 'POST',
    headers: { Authorization: `Bearer ${TOKEN}`, 'Content-Type': 'application/json' },
    body: JSON.stringify({ query: sql }),
  })
  if (!r.ok) throw new Error(`${r.status}: ${await r.text()}`)
  return r.json()
}

async function fixTabla(nombre, selectSql, updateSql, campos) {
  const filas = await q(selectSql)
  const cambios = filas.filter((f) => campos.some((c) => corregir(f[c]) !== (f[c] ?? '')))
  for (let i = 0; i < cambios.length; i += 50) {
    const lote = cambios.slice(i, i + 50)
    const values = lote
      .map((f) => `('${f.id}'::uuid,${campos.map((c) => `'${esc(corregir(f[c]))}'`).join(',')})`)
      .join(',')
    await q(updateSql.replace('$VALUES', values))
  }
  console.log(`${nombre}: ${filas.length} filas → ${cambios.length} corregidas`)
}

const A = esc(AREA)
await fixTabla(
  'cat_contenidos',
  `SELECT id, titulo, descripcion FROM public.cat_contenidos WHERE area='${A}'`,
  `UPDATE public.cat_contenidos t SET titulo=v.titulo, descripcion=v.descripcion FROM (VALUES $VALUES) AS v(id,titulo,descripcion) WHERE t.id=v.id`,
  ['titulo', 'descripcion'],
)
await fixTabla(
  'cat_secuencias_didacticas',
  `SELECT s.id, s.titulo, s.descripcion_corta FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id=s.contenido_id WHERE c.area='${A}'`,
  `UPDATE public.cat_secuencias_didacticas t SET titulo=v.titulo, descripcion_corta=v.descripcion_corta FROM (VALUES $VALUES) AS v(id,titulo,descripcion_corta) WHERE t.id=v.id`,
  ['titulo', 'descripcion_corta'],
)
await fixTabla(
  'cat_momentos_formativos',
  `SELECT id, texto FROM public.cat_momentos_formativos WHERE area='${A}'`,
  `UPDATE public.cat_momentos_formativos t SET texto=v.texto FROM (VALUES $VALUES) AS v(id,texto) WHERE t.id=v.id`,
  ['texto'],
)
await fixTabla(
  'cat_criterios_evaluacion',
  `SELECT id, texto FROM public.cat_criterios_evaluacion WHERE area='${A}'`,
  `UPDATE public.cat_criterios_evaluacion t SET texto=v.texto FROM (VALUES $VALUES) AS v(id,texto) WHERE t.id=v.id`,
  ['texto'],
)

for (const ruta of SEEDS) {
  const antes = readFileSync(ruta, 'utf8')
  const despues = corregir(antes)
  if (antes !== despues) {
    writeFileSync(ruta, despues, 'utf8')
    console.log(`seed corregido: ${ruta}`)
  } else {
    console.log(`seed sin cambios: ${ruta}`)
  }
}
